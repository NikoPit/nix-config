{
  config,
  lib,
  pkgs,
  ...
}:

let
  yabai = lib.getExe config.services.yabai.package;
in
{
  services.yabai = {
    enable = true;

    # Includes upstream fix for scripting-addition add_space on macOS 26.6 Apple Silicon (#2799).
    package = pkgs.yabai.overrideAttrs {
      version = "7.1.25-unstable-2026-12-03";
      src = pkgs.fetchFromGitHub {
        owner = "asmvik";
        repo = "yabai";
        rev = "b96339d1f8c2bbb45387154da830e96c987a116c";
        hash = "sha256-1/mI43/LfrhZnpi4IFuZPjKvYQFOJ7fwADxEbFlqcjw=";
      };
      # Upstream still reports yabai-v7.1.25 for --version on master.
      doInstallCheck = false;
    };

    enableScriptingAddition = true;
    config = {
      layout = "bsp";
      focus_follows_mouse = "autofocus";

      window_animation_duration = 0.25;
      window_animation_easing = "ease_out_cubic";

      window_opacity = "on";
      window_opacity_duration = 0.2;
      active_window_opacity = 1.0;
      normal_window_opacity = 0.95;

      window_gap = 10;

      top_padding = 20;
      bottom_padding = 20;
      left_padding = 20;
      right_padding = 20;
    };

    extraConfig = ''
      set -eu

      # Ensure nine workspaces exist before application autostarts run.
      space_count="$(${yabai} -m query --spaces | ${lib.getExe pkgs.jq} 'length')"
      while [ "$space_count" -lt 9 ]; do
        if ! ${yabai} -m space --create; then
          echo "yabai: failed to create space $((space_count + 1))" >&2
          exit 1
        fi

        target_index=$((space_count + 1))
        attempts=0
        until ${yabai} -m query --spaces --space "$target_index" >/dev/null 2>&1; do
          attempts=$((attempts + 1))
          if [ "$attempts" -ge 100 ]; then
            echo "yabai: timed out waiting for space $target_index" >&2
            exit 1
          fi
          ${lib.getExe' pkgs.coreutils "sleep"} 0.1
        done

        space_count="$target_index"
      done
    '';
  };
}
