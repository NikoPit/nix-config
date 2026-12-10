#!/usr/bin/env python3
"""Search Nyaa's anime RSS feed without third-party Python packages."""

import argparse
import json
import sys
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET

NYAA = "https://nyaa.si"
NS = {"nyaa": "https://nyaa.si/xmlns/nyaa"}


def parse_feed(payload):
    root = ET.fromstring(payload)
    if root.tag != "rss":
        raise ValueError("Nyaa returned a page instead of an RSS feed")
    releases = []
    for item in root.findall("./channel/item"):
        def field(name):
            return item.findtext(name, default="", namespaces=NS).strip()

        releases.append({
            "title": field("title"),
            "page": field("guid"),
            "torrent": field("link"),
            "seeders": int(field("nyaa:seeders") or 0),
            "size": field("nyaa:size"),
            "category": field("nyaa:category"),
            "trusted_uploader": field("nyaa:trusted").lower() == "yes",
            "info_hash": field("nyaa:infoHash"),
        })
    return releases


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("query")
    parser.add_argument("--category", choices=["1_0", "1_2", "1_3", "1_4"], default="1_0")
    parser.add_argument("--page", type=int, default=1)
    args = parser.parse_args()
    if args.page < 1:
        parser.error("--page must be positive")
    query = urllib.parse.urlencode({
        "page": "rss", "q": args.query, "c": args.category, "f": "0", "p": args.page,
    })
    url = f"{NYAA}/?{query}"
    request = urllib.request.Request(url, headers={"User-Agent": "download-anime/1.0"})
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            releases = parse_feed(response.read())
    except (OSError, ValueError, ET.ParseError) as error:
        print(f"Cannot search {url}: {error}", file=sys.stderr)
        return 1
    print(json.dumps({"search": url, "releases": releases}, ensure_ascii=False, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
