SPECTRAL DISSECTOR
==================

作品 / Work:      SPECTRAL DISSECTOR
设备 / Device:    Spectral Dissector.amxd
构建 / Build:     2026-11-08（26.11.08）
校验 / MD5:       5e1a161e7ce35aa9a4273f68f53ecb87

曹浩轩（算法与架构）与闫开（新版实现与 UI）共同创作的作品。
A work co-created by Cao Haoxuan (algorithm and architecture) and Yan Kai
(implementation and UI of the current version).

说明
----
· 包内设备名为 Spectral Dissector.amxd，作品名为 SPECTRAL DISSECTOR——两者指同一件作品。
· 运行需要 Max for Live。设备在 Max 9.1.5 (x64) 中保存；目标测试环境为 Live 12.3.7
  （内置 Max 9.0.10）。更早的 Live / Max 版本未做验证。
· 只使用 Max/MSP 与 Live 自带对象（pfft~、plugin~、plugout~、live.*、gen~ 等），
  不含第三方外部对象。
· 设备为单文件：Live 实际加载的是 .amxd 内嵌的全部 patcher 与脚本；本包不附带单独的源码副本。

状态 / Status
------------
· 本构建（26.11.08）的算法结构落后于 VCV Rack 插件 2.9.0（两者并非算法/功能完全同步）。
· 与最新算法对齐的新 .amxd 仍在制作中，尚未完成/发布。
The algorithm/structure of this build (26.11.08) lags behind the current VCV Rack port (2.9.0);
a new .amxd aligned with the latest algorithm is still in progress and not yet released.

许可
----
本设备为自由软件，采用 GNU General Public License 第 3 版或更新版本
（GPL-3.0-or-later）：可自由使用、修改、再分发；再分发或衍生作品须同样采用
GPL 并提供源码。完整条款、源码地址与商标说明见 LICENSE.txt。
This device is free software under the GNU GPL v3.0-or-later: you may use,
modify and redistribute it; redistributions and derivative works must remain
under the GPL with source available. Full terms, source URL and trademark
notice are in LICENSE.txt.

反馈 / Feedback: caohaoxuan0624@gmail.com
