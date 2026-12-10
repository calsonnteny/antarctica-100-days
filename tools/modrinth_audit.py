#!/usr/bin/env python3
"""Audit Modrinth project versions for an exact Minecraft version and loader.

Uses only Python's standard library. Reports published metadata; it does not
install files or guarantee that mods work together.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

API = "https://api.modrinth.com/v2"
USER_AGENT = "calsonnteny/antarctica-100-days/1.0 (modpack research utility)"


def get_json(url: str):
    request = Request(url, headers={"User-Agent": USER_AGENT, "Accept": "application/json"})
    with urlopen(request, timeout=25) as response:
        return json.loads(response.read().decode("utf-8"))


def audit_slug(slug: str, game_version: str, loader: str):
    query = urlencode({
        "game_versions": json.dumps([game_version], separators=(",", ":")),
        "loaders": json.dumps([loader], separators=(",", ":")),
    })
    project = get_json(f"{API}/project/{slug}")
    versions = get_json(f"{API}/project/{slug}/version?{query}")
    rows = []
    for version in versions:
        rows.append({
            "name": version.get("name"),
            "version_number": version.get("version_number"),
            "version_id": version.get("id"),
            "date_published": version.get("date_published"),
            "version_type": version.get("version_type"),
            "game_versions": version.get("game_versions", []),
            "loaders": version.get("loaders", []),
            "environment": version.get("environment"),
            "dependencies": version.get("dependencies", []),
            "files": [
                {
                    "filename": f.get("filename"),
                    "primary": f.get("primary"),
                    "size": f.get("size"),
                    "url": f.get("url"),
                    "hashes": f.get("hashes", {}),
                }
                for f in version.get("files", [])
            ],
            "changelog": version.get("changelog"),
        })
    return {
        "slug": slug,
        "title": project.get("title"),
        "project_id": project.get("id"),
        "project_type": project.get("project_type"),
        "project_url": f"https://modrinth.com/{project.get('project_type', 'mod')}/{slug}",
        "requested_game_version": game_version,
        "requested_loader": loader,
        "matching_version_count": len(rows),
        "versions": rows,
        "metadata_checked_at_unix": int(time.time()),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--slugs", nargs="+", required=True, help="Modrinth project slugs")
    parser.add_argument("--game-version", default="26.3")
    parser.add_argument("--loader", default="fabric")
    parser.add_argument("--output-dir", default="reports")
    args = parser.parse_args()

    results = []
    for slug in args.slugs:
        try:
            print(f"Checking {slug} ...", file=sys.stderr)
            results.append(audit_slug(slug, args.game_version, args.loader))
        except (HTTPError, URLError, TimeoutError, json.JSONDecodeError, KeyError) as exc:
            results.append({
                "slug": slug,
                "requested_game_version": args.game_version,
                "requested_loader": args.loader,
                "error": str(exc),
                "matching_version_count": 0,
                "versions": [],
            })

    out_dir = Path(args.output_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    json_path = out_dir / "modrinth-audit.json"
    md_path = out_dir / "modrinth-audit.md"
    json_path.write_text(json.dumps(results, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    lines = [
        "# Modrinth Audit Report", "",
        f"- Requested Minecraft: **{args.game_version}**",
        f"- Requested loader: **{args.loader}**",
        "- Source: Modrinth API v2",
        "- Reminder: metadata match is not an in-game compatibility test.", "",
        "| Project | Matching versions | Latest matching version | Environment | Dependencies |",
        "|---|---:|---|---|---|",
    ]
    for item in results:
        versions = item.get("versions", [])
        latest = versions[0] if versions else {}
        deps = latest.get("dependencies", [])
        dep_text = ", ".join(
            f"{d.get('project_id') or d.get('version_id') or d.get('file_name') or 'unknown'} ({d.get('dependency_type', 'unspecified')})"
            for d in deps
        ) or "—"
        env = latest.get("environment") or "not provided"
        title = item.get("title") or item["slug"]
        lines.append(
            f"| [{title}]({item.get('project_url', 'https://modrinth.com')}) "
            f"| {item.get('matching_version_count', 0)} "
            f"| {latest.get('version_number', '—')} "
            f"| {env} | {dep_text.replace('|', '/')} |"
        )
        if item.get("error"):
            lines.extend(["", f"**{item['slug']} error:** {item['error']}"])
    lines.extend(["", "Full evidence, files, hashes, and dependency records are in modrinth-audit.json.", ""])
    md_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {json_path}")
    print(f"Wrote {md_path}")


if __name__ == "__main__":
    main()
