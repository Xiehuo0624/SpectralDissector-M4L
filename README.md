# Spectral Dissector (Max for Live)

A 10-band spectral dissector for **Max for Live** — the original M4L device behind the
[VCV Rack port](https://github.com/Xiehuo0624/SpectralDissector-VCV).

Build **26.11.08** · `.amxd` MD5 `5e1a161e7ce35aa9a4273f68f53ecb87` (1,104,550 bytes)

> 这是一个 Max for Live 的 10 段频谱分离器；本仓库是设备本体 + 可读源码（GPL-3.0-or-later）。

> **Status / 状态：** this repository is the M4L device build **26.11.08**. Its algorithm/structure is
> **older than the current VCV Rack port (2.9.0)** — the two are not algorithm-identical. A new `.amxd`
> aligned with the latest algorithm is **still in progress and not yet released**.
> 本构建（26.11.08）的算法结构落后于 VCV 插件 2.9.0；与最新算法对齐的新 `.amxd` 仍在制作中，尚未完成。

## Requirements

- **Max for Live** (tested in Live 12.3.7 with bundled Max 9.0.10; saved from Max 9.1.5 x64).
  Older Live/Max versions are untested.
- Uses **only built-in Max/MSP & Live objects** (`pfft~`, `plugin~`, `plugout~`, `live.*`,
  `gen~`, …) — no third-party externals or external assets.

## Install

1. Download `Spectral Dissector.amxd` (repo root, or from the GitHub Release).
2. Drag it onto an audio track in Live, or double-click it.
3. The device reports **4032 samples** of latency (4096 − 64) and keeps Dry and all 10 band
   outputs delay/phase-aligned.

## Repository layout

```
Spectral Dissector.amxd   # the device — canonical, directly editable in Max
patchers/                 # 11 loose .maxpat sources (readable reference copies)
code/                     # 5 jsui .js scripts
README.txt                # device distribution note (Chinese)
LICENSE.txt               # GPL-3.0-or-later + notices + full license text
NOTICE.txt                # copyright / trademark / prior-build notice
version.txt               # build metadata (version, MD5, parameter count, embedded list)
CHANGELOG_26.11.0*.md     # changes 26.11.04 → 26.11.08
```

## Editing / building

- **Recommended:** open `Spectral Dissector.amxd` in Max and edit the embedded patchers.
  The `.amxd` is the authoritative, directly editable source (GPL "preferred form for modification").
- `patchers/*.maxpat` and `code/*.js` are readable copies for review/diffing. If you edit only
  those, you must repack them into a `.amxd` manually before Live can load them — this project
  does not ship an automated repack step.
- No compile/build step is required: the `.amxd` is the deliverable.

## License

**GPL-3.0-or-later** — free software: you may use, modify and redistribute it; redistributions
and derivative works must remain under the GPL and provide source. See [LICENSE.txt](LICENSE.txt)
for the full text, source URL, trademark notice and prior-build note.

- Copyright (C) 2025–2026 曹浩轩 (Cao Haoxuan), 闫开 (Yan Kai).
- “Spectral Dissector”, “泻火”, “Xiehuo” and the project logo are names/marks of the authors;
  the GPL does not grant trademark rights. Modified builds must not impersonate the official release.
- Copies distributed **before** the open-source release (builds ≤ 26.11.08) remain under the
  terms they were distributed with; this source release and later versions are GPL-3.0-or-later.
- Music, sounds and other works you create with the device remain entirely yours.

## Links

- VCV Rack port (open source): https://github.com/Xiehuo0624/SpectralDissector-VCV
- Project page: https://caohaoxuan.com/project-template.html?project=spectral-dissector
- Feedback: caohaoxuan0624@gmail.com

## Credits

Created by **曹浩轩 (Cao Haoxuan)** — algorithm and architecture — and **闫开 (Yan Kai)** —
implementation and UI of the current version.
