#!/usr/bin/env python3
"""Install a resumable mpv player for an explicitly ordered episode list."""

import argparse
import json
import os
from pathlib import Path
import shutil
import sys

VIDEO_EXTENSIONS = {".mkv", ".mp4", ".webm", ".avi", ".m4v", ".mov", ".ts"}
ASSETS = Path(__file__).resolve().parent.parent / "assets"


def validate_episodes(directory, episodes, expected_count):
    if expected_count < 1:
        raise ValueError("The expected episode count must be positive")
    if not isinstance(episodes, list) or len(episodes) != expected_count:
        raise ValueError(f"Expected an ordered JSON array of {expected_count} episodes")
    files = []
    seen = set()
    for entry in episodes:
        if not isinstance(entry, str) or not entry or any(ord(c) < 32 for c in entry):
            raise ValueError("Episode paths must be nonempty strings without control characters")
        if Path(entry).is_absolute():
            raise ValueError(f"Use a relative episode path: {entry}")
        video = (directory / entry).resolve(strict=True)
        if not video.is_relative_to(directory):
            raise ValueError(f"Episode is outside the anime directory: {entry}")
        if video in seen:
            raise ValueError(f"Duplicate episode: {entry}")
        if not video.is_file() or video.suffix.lower() not in VIDEO_EXTENSIONS:
            raise ValueError(f"Not a supported video: {entry}")
        if video.stat().st_size == 0:
            raise ValueError(f"Empty episode: {entry}")
        payload = video
        while payload != directory:
            if payload.with_name(payload.name + ".aria2").exists():
                raise ValueError(f"Episode download is unfinished: {entry}")
            payload = payload.parent
        seen.add(video)
        files.append(video.relative_to(directory).as_posix())
    return files


def atomic_text(path, content):
    temporary = path.with_name(path.name + ".tmp")
    temporary.write_text(content, encoding="utf-8")
    os.replace(temporary, path)


def prepare(directory, episodes, expected_count):
    directory = Path(directory).expanduser().resolve(strict=True)
    files = validate_episodes(directory, episodes, expected_count)
    playback = directory / ".playback"
    if playback.is_symlink():
        raise ValueError(".playback must be a local directory")
    playback.mkdir(exist_ok=True)
    atomic_text(playback / "episodes.json", json.dumps(files, ensure_ascii=False, indent=2) + "\n")
    shutil.copyfile(ASSETS / "progress.lua", playback / "progress.lua")
    # Install the launcher last, after its files are ready. Keep progress.json intact.
    launcher = (ASSETS / "play").read_text(encoding="utf-8")
    if not Path("/bin/sh").is_file():
        shell = shutil.which("sh")
        if not shell:
            raise ValueError("A POSIX shell is required to create ./play")
        launcher = launcher.replace("#!/bin/sh\n", f"#!{shell}\n", 1)
    atomic_text(directory / "play", launcher)
    (directory / "play").chmod(0o755)
    return directory / "play"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--episodes", required=True, type=Path)
    parser.add_argument("--expected-count", required=True, type=int)
    args = parser.parse_args()
    try:
        episodes = json.loads(args.episodes.read_text(encoding="utf-8"))
        player = prepare(args.directory, episodes, args.expected_count)
    except (OSError, ValueError) as error:
        print(f"Cannot create player: {error}", file=sys.stderr)
        return 1
    print(f"Created {player} for {len(episodes)} episodes")
    return 0


if __name__ == "__main__":
    sys.exit(main())
