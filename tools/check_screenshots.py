#!/usr/bin/env python3
"""Check that each README screenshot still matches its scene inputs."""

from pathlib import Path

from forever_tools.screens import files, main

ROOT = Path(__file__).resolve().parents[1]
LEAD_SOURCES = [
    "tools/screenshots.py",
    "Chat/ClassLevels.lua",
    "Chat/FoldRepeats.lua",
    "Chat/ItemIcons.lua",
    "Chat/Mentions.lua",
    "Chat/ShortNames.lua",
    "Chat/UnreadCount.lua",
    "Chat/WebLinks.lua",
]
# The other images are real in-game captures: their own bytes are their scene, so a replaced capture is re-recorded.
CAPTURES = ["bagpicker.png", "playercard.png", "settings.png", "weblink.png", "whispers.png"]
SCENES = {"lead.png": lambda: files(ROOT, LEAD_SOURCES)}
SCENES.update({name: lambda name=name: files(ROOT, [f"docs/screenshots/{name}"]) for name in CAPTURES})

if __name__ == "__main__":
    raise SystemExit(main(ROOT / "docs" / "screenshots", SCENES))
