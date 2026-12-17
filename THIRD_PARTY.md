# Third-party inputs

Everything Natter Forever is built from that it did not write itself: where each comes from, where its pin lives, its
licence, and whether any of it reaches the zip players install. The addon itself is GPL-3.0-or-later ([LICENSE](LICENSE)).

## Ships in the zip

| Input | Used for | Pin | Licence |
|---|---|---|---|
| [ForeverCore](https://github.com/cjber/forever-core) | The settings page chrome, the report and issue windows, the error journal and the shared startup warning; embedded under `Libs/ForeverCore/` at package time with its own licence | `tools/forever-core.txt` | GPL-3.0-or-later |

The addon's own Lua and locale files are its own work, as is its icon (`media/icon.svg`, drawn for the addon and
rendered to `media/icon-400.png` and `media/Icon.tga` by the family's `render_icon.py`). The in-game identity icon
(`Interface\Icons\INV_Letter_15`) is the client's own file.

## Read in game, never bundled

Nothing.

## Build and test only

| Input | Used for | Pin | Licence |
|---|---|---|---|
| [Ketho's WoW API annotations](https://github.com/Ketho/vscode-wow-api) | lua-language-server types in `tools/typecheck.sh` | `revision` in `tools/typecheck.sh` | MIT |
| [FrameXML annotations](https://github.com/NumyAddon/FramexmlAnnotations) | FrameXML types, the Ketho checkout's `Annotations/FrameXML` submodule | The gitlink in that Ketho revision | MIT |
| [forever_tools](https://github.com/cjber/forever-core/tree/main/.agents/skills/wow-forever-addon/tooling/forever_tools) | Shared lints, release checks and the generated-data gate, vendored in `tools/forever_tools/` | `revision` in `tools/forever_tools/MANIFEST.json` | MIT |
| [forever_sim](https://github.com/cjber/forever-core/tree/main/.agents/skills/wow-forever-addon/tooling/forever_sim) | The offline client simulator, vendored in `tools/forever_sim/` | `revision` in `tools/forever_sim/MANIFEST.json` | MIT; the Blizzard UI source and client data it fetches stay Blizzard Entertainment's |

CI tools (StyLua, ruff, ty, luacheck, lua-language-server, actionlint, zizmor, gitleaks, the BigWigs packager) are
pinned in `.github/workflows/` and `tools/typecheck.sh`; they build and check the addon and are never part of it.

## Players

Credit for the reports and requests behind the addon.

| Who | What | Notes |
|---|---|---|
| [Mouchoir](https://github.com/Mouchoir) | Fixed the chat options' login errors | GitHub; code, tweaks-forever PR #552, before the chat options moved here |

## Inspired by

Credit for the addons and projects an idea came from.

| Who | What | Notes |
|---|---|---|
| [Prat 3.0](https://www.curseforge.com/wow/addons/prat-3-0) | Short channel names | Idea only, no code copied |
| [Prat 3.0](https://www.curseforge.com/wow/addons/prat-3-0) | Class colours and levels on names | Idea only, no code copied |
| [Prat 3.0](https://www.curseforge.com/wow/addons/prat-3-0) | Web links you can copy | Idea only, no code copied |
