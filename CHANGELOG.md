# Changelog

What changed in each release, in the terms a player would notice. Dates are UTC.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the versions follow
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Pending changes live in `changes/`; the first release writes them into a version section.

## [0.1.4] - 2026-12-17

### Changed

- **Chat Forever is now Natter Forever.** Another addon already used the name, the folder and the saved settings name, so the two could not be installed together. Everything else is the same. Delete the old `ChatForever` folder when you install this one. Settings carry over when the old addon's saved variables are still loaded; otherwise the chat options from Tweaks Forever are copied as before. The slash command is now `/natterforever`.

### Fixed

- **Clicking a web link in chat opens its copy box.** The box was shown with no place on screen, so it never appeared.

## [0.1.3] - 2026-12-16

<!-- forever-core-sync -->

- Ships with the same shared code as your other Forever addons, so they keep working together.

## [0.1.2] - 2026-12-15

<!-- forever-core-sync -->

- Ships with the same shared code as your other Forever addons, so they keep working together.

## [0.1.1] - 2026-12-13

<!-- forever-core-sync -->

- Ships with the same shared code as your other Forever addons, so they keep working together.

## [0.1.0] - 2026-12-11

<!-- discord-image: docs/screenshots/chat.png -->

### Added

- **Chat Forever arrives with every option off.** The chat fixes that lived in Tweaks Forever now have their own addon, with the same options, defaults and tooltips. On first load it copies the player's current chat settings, and each character's record of players grouped or whispered with, from Tweaks Forever once, so nothing is lost.
- **Short channel names.** Numbered channels and fixed headers show their short form, and a channel name stays clickable.
- **Class colours and levels.** Names take their class colour, with the level after the name when the game knows it exactly.
- **Item icons in chat.** Item links get a small picture of the item; other links are left alone.
- **Fold repeated messages.** The same sender and text within two minutes fold into one line with a grey count.
- **Mention marker.** A line that names your character as a whole word gets a chat icon and your name in the game's normal colour.
- **Clickable web links.** A web address opens a copy box with the address selected.
- **Whisper tabs, unread counts and last grouped.** Each whisper partner gets a tab, an unread count shows on a tab you are not reading, and a whisper window says when you last grouped with that player.
- **Player card on hover.** Hovering a player's name shows what the game and your own history know about them.
- **Link items from your bags.** Typing `[` and a few letters lists matching bag items to put in the chat box.
- **Chat history after a reload.** The last 200 lines of each window come back after a reload, above a Before your `/reload` line.
- **Chat timestamps.** A row opens the game's own Chat Timestamps setting.
- **One settings page and a slash command.** The options sit under Options > AddOns > Chat Forever, and `/chatforever` opens them, with `/chatforever report` and `/chatforever issue` for bug reports.
- **Ten client languages.** Every phrase ships in English, German, Spanish (esES and esMX), French, Korean, Brazilian Portuguese, Russian, Simplified Chinese and Traditional Chinese.
