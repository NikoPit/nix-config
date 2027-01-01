local mp = require "mp"
local utils = require "mp.utils"

local root = assert(os.getenv("ANIME_PLAY_DIR"), "Start this player with ./play")
local directory = utils.join_path(root, ".playback")
local state_path = utils.join_path(directory, "progress.json")
local files = nil
local current = nil
local initial = nil
local started = false
local stopping = false

local function read_json(path)
    local handle = io.open(path, "r")
    if not handle then return nil end
    local contents = handle:read("*a")
    handle:close()
    return utils.parse_json(contents)
end

local function save()
    if not current then return end
    local temporary = state_path .. ".tmp"
    local handle, err = io.open(temporary, "w")
    if not handle then
        mp.msg.error("Cannot save playback progress: " .. tostring(err))
        return
    end
    local ok, write_err = handle:write(utils.format_json(current) .. "\n")
    handle:close()
    if not ok then
        mp.msg.error("Cannot write playback progress: " .. tostring(write_err))
        return
    end
    local renamed, rename_err = os.rename(temporary, state_path)
    if not renamed then
        mp.msg.error("Cannot replace playback progress: " .. tostring(rename_err))
    end
end

mp.observe_property("time-pos", "number", function(_, position)
    if current and position and not current.completed and not stopping then
        current.time = math.max(0, position)
    end
end)

mp.add_hook("on_load", 50, function()
    if stopping then return end
    local index = mp.get_property_number("playlist-pos", 0) + 1
    local file = files and files[index]
    if not file then return end
    local position = 0
    if initial and initial.file == file then
        position = initial.time
    end
    initial = nil
    current = {file = file, time = position, completed = false}
    mp.set_property("file-local-options/start", tostring(position))
    save()
end)

mp.register_event("end-file", function(event)
    if not current or stopping then return end
    if event.reason == "eof" then
        local index = mp.get_property_number("playlist-pos", 0) + 1
        if files[index + 1] then
            current = {file = files[index + 1], time = 0, completed = false}
        else
            current.completed = true
            save()
            mp.msg.info("All episodes finished. Use ./play --restart to watch again.")
            mp.commandv("quit", "0")
            return
        end
    end
    if event.reason == "error" then
        stopping = true
        save()
        mp.msg.error("Playback failed. Progress was kept for this episode.")
        mp.commandv("quit", "1")
        return
    end
    save()
end)

mp.add_periodic_timer(5, save)
mp.register_event("shutdown", save)

mp.observe_property("idle-active", "bool", function(_, idle)
    if started or not idle then return end
    started = true
    files = read_json(utils.join_path(directory, "episodes.json"))
    if type(files) ~= "table" or #files == 0 then
        mp.msg.error("No episode list. Run the skill's prepare_player.py helper again.")
        mp.commandv("quit", "1")
        return
    end
    local saved = read_json(state_path)
    local start_index = 0
    if type(saved) == "table" and type(saved.time) == "number" and saved.time >= 0 then
        for index, file in ipairs(files) do
            if saved.file == file then
                if saved.completed and index == #files then
                    mp.msg.info("All episodes finished. Use ./play --restart to watch again.")
                    mp.commandv("quit", "0")
                    return
                end
                start_index = index - 1
                initial = saved
                break
            end
        end
    end
    for _, file in ipairs(files) do
        mp.commandv("loadfile", utils.join_path(root, file), "append")
    end
    mp.set_property_number("playlist-pos", start_index)
end)
