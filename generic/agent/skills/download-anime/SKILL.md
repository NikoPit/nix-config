---
name: download-anime
description: Download anime from nyaa.si with Simplified Chinese subtitles, English directory names, and a resumable ./play script.
---

1. Search `nyaa.si` with [scripts/search_nyaa.py](scripts/search_nyaa.py). Prefer the most seeded releases from reputable, credited providers. Prefer complete batches when seed counts are comparable, but prefer individual episode releases if they have more seeders. Require Simplified Chinese subtitles. Do not allow Traditional Chinese or English subtitles.
2. Download the requested episodes into `~/anime/<English title>/` using `aria2c` with resumable downloads and `--seed-time=0`. Get missing tools through `nix shell`.
3. After all episodes finish downloading, write `episodes.json` in the anime directory. Use a JSON array of strings, each a video path relative to that directory, in episode order:

   ```json
   [
     "Release/Show - 01.mkv",
     "Release/Show - 02.mkv"
   ]
   ```

   Include videos only. Set `anime_dir` to the anime directory and `episode_count` to the number of entries, `2` in this example. Run the bundled helper from the skill directory:

   ```sh
   python3 scripts/prepare_player.py "$anime_dir" --episodes "$anime_dir/episodes.json" --expected-count "$episode_count"
   ```
