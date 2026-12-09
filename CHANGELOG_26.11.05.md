# CHANGELOG — 26.11.05 候选「谐波梯子」

> 基线：**26.11.04**（已由用户在 Live 实测通过）
> 本候选：`releases/26.11.05/`，设备 md5 **`86fb3bc5a5747b4f9ce2d80ebe214888`**，1,104,550 B
> 松散源：`patchers/fft2.maxpat` md5 `253cd93710a269c4d37f21a13470dfb4`
> 生成方式：`python3 audit/prepare_26_11_05.py`（可复现）；校验：`--check`
> **未动**：`p cepstrum`、HPSS `obj-19`、门的判据、22 通道路由、Dry、延迟（PDC 4032）。

## 1. 为什么改

26.11.04 的 8 个 band 是**等距 dB 台阶**（`t_b = mast_th − (b−1)·spacing`）。
设计意图是「band b ≈ 第 b 次谐波」，但实测（`testbed/auto`）：

| 指标 | 26.11.04 默认档 | 说明 |
|---|---|---|
| 谐波能量落在「对的那一带」 | **54–58%**（h5–h8 仅 19%） | 锯齿波，能量加权 |
| 同一素材 ±12 dB | 带号整体平移 2 带以上 | 无电平归一 |
| 一个分音跨带（串带） | **13.9%** | 峰两侧裙边被分到邻带 |

## 2. 改了什么

| # | 改动 | 位置 |
|---|---|---|
| 1 | **对数梯子**：`t_b = base − spacing·log2(b+0.5) + 6.0206 + off_b`。`spacing` 物理含义变为「每倍谐波多少 dB」，默认 **6.0**（≈ 1/n 谱的 6.02） | `fft2 / obj-40` 阈值 7 行 |
| 2 | **锚定包络跟随**：逐帧跟踪最响分音，梯子顶端 = `mast_th`(trim) + 锚定值。快起 20 ms / **动态慢落 0.2–5 s**（趋势 = 峰值 400 ms 低通的导数，dB/s）。`anchor_on=0` 时退回旧的绝对 `mast_th`。开/关 200 ms 交叉淡化 | `obj-40` |
| 3 | **分带陡度独立**：新增内部 `Param band_sharp(6.0)`，分带不再用 `focus`；`focus` 从此**只管门** | `obj-40` |
| 4 | **频域平滑换成膨胀**：`slide()`（因果一阶、按 bin）→ `max(上一帧 k−rise … k+fall)`。`rise/fall` 变成**左右 bin 数**，默认 1/1、范围 0–4。门的 `slide` 保留（同一组 rise/fall，默认 1 = 恒等） | `obj-40` |
| 5 | 主 patcher 的 `expr $f1 * $f2 / 1000`（ms→samples）改成直通 `expr $f1`（rise/fall 现在是 bin 数） | 主 patcher ×2 |
| 6 | 默认值：`Detail 1.0→0.95`、`Noise Gate 1.0→1.75`、`Spacing 5.0→6.0`、`Rise/Fall 0→1`（范围 0..4）、**`Cepstrum` 默认 关→开** | `prams` + `fft2` |
| 7 | **新增 `Relative` 开关**（默认开）：放在面板 **Tilt 上方**；对象加在**主 patcher 末尾**，成为第 41 个 Live 参数 ⇒ **原 40 个参数索引逐个不变**（已用遍历核对） | 主 patcher + `fft2` |

### 2.1 锚定的行为

- `x`（锚定开，默认）：梯子跟着「这一刻最响的分音」走。同一音符弹轻/弹响，**带号不跟着电平漂**。
- 静音/极弱（峰值 < −75 dB）时**冻结**锚定，避免掉到 −120 再冲回来。
- 不是 PLL、不跟频：它只是把梯子顶端对齐到峰值，**没有任何「锁」可脱**；实测主带跳变率 ≤0.1%。

### 2.2 膨胀的行为

把每个谐波峰**连同两侧裙边**抬到峰的电平再分带，于是整个分音落在同一带。
实测串带率：**13.9% → 0.1%（±1 bin）/ 0%（±2 bin）**，峰值零损失。
（旧的因果一阶 `slide` 的「0%」是假的：它把峰值压低 33–48 dB，所有 bin 都掉进最低带。）

## 3. 实测（`testbed/auto`，掩膜域）

| 指标 | 26.11.04 | 26.11.05 |
|---|---|---|
| 谐波→带 命中（锯齿 f0=110，能量加权） | 58.3%（h1–h4 61.2 / h5–h8 18.8） | **≈84%**（h5–h8 上限 37–46%，对数梯子 + band_sharp=6） |
| 串带率（同一分音被拆到邻带） | 13.9% | **≈0.1%** |
| 电平 ±10/−20 dB 下 J 的极差（门控） | 0.106 | 0.025（固定档） |
| 门控 Youden J（6 个 H+N 素材均值） | 0.427 | **0.73 量级**（Detail 0.95 / Gate 1.75） |

> h5–h8 的提高有硬上限：1/n 谱的相邻谐波间距到 h7–h8 只有 1.16 dB，和「能听的膝宽」同量级。
> 要更高只能上谐波筛（引入 f0 跟踪），本轮不做。

## 4. 校验

| 项 | 结果 |
|---|---|
| `audit/prepare_26_11_05.py --check` | 11 个内嵌 JSON 与松散源**逐字节一致**；总长 1,104,550 不变 |
| `verify_device.py --proj <tmp>` | **13/13**（延迟 4032、22 出口、干路接线） |
| `verify_layout.py --require-cepstrum` | **通过**（新开关不与 Perc/Blur 重叠） |
| `audit_release.py --expect-ladder log --expect-gate 1.75 --expect-detail 0.95 --expect-params 41` | **51/51** |
| `testbed/cep_switch/run_regression.py`（真 Max 渲染） | **PASS**：off b9=0.000 / on b9=0.144 / deno0 b9=0.047 ⇒ **新 gen~ 编译通过、门路正常** |

## 5. 兼容性

- **参数索引**：原 40 个**逐个不变**（已用和 Live 同序的遍历核对：前 40 个名字完全一致），
  `Relative` 是第 41 个；`version.txt` 已更新。
- **`Relative` 开关的位置**：**Tilt 上方**（prams 坐标 `[87,0,15,13]`），右边是 **`Relative`** 小字；
  Tilt 滑块因此下移了 10 px（`y 4.3 → 14`），Rise/Fall 未动。
  默认**开**；点一下即关（关掉后 `Threshold` 回到绝对刻度）。
  面板控件是**标准 Max toggle**（不是 live.toggle，保证在 Max 编辑器里也能点），只负责发 `anchor_ui`；
  真正的 Live 参数是主 patcher 里那个**隐藏**的 `obj-anc1`（第 41 个）。
  参数 → `s anchor_state` → prams 的 `r anchor_state` → 开关，所以**载入时开关的显示跟参数一致**；
  点开关 → 参数跟着变，保存/自动化不会丢。
  它同时是**正式 Live 参数（第 41 个）**，可在参数列表里映射/自动化。
- **旧工程**：`Cepstrum` 关的工程不受影响（门恒开、band9=0）；`Cepstrum` 开的工程声音会变
  （Detail/Gate 默认值 + 梯子换律 + 膨胀），方向是「更干净、分带更贴谐波」。
- **`Threshold`**：锚定开时变成 trim（默认 0 = 完全跟随）。想回到旧的绝对刻度：关掉 `Auto Anchor`。
- **`Spacing`**：数值仍是 1–24，但含义从「等距 dB」变成「每倍谐波 dB」，默认 6.0。
- **`Rise/Fall`**：从「ms（实际被当 48× bin 用）」变成「膨胀 bin 数」，默认 1，范围 0–4。

## 6. 限制

- **听感未做**（本环境无法试听）。数值上更贴谐波，但音色变化需要你在 Live 里听。
- `Relative` 标签是 8pt 小字，只起指示作用；完整名字在 Live 参数列表里。
- **Cepstrum 默认开**之后，band 9（Residual）默认是 `No Output` —— 被门拦下的内容不会自动送去任何输出。
  要听残余，需要在右侧路由面板把 `Residual` 指到某个输出对。
- 锚定有 **1 帧（21 ms）控制延迟**（先用本帧算峰值、下一帧用），音频路径不变、PDC 仍 4032。
- 膨胀用「上一帧的谱」取两侧样本，同样只有 1 帧控制延迟。
- h5–h8 仍不能精确分离（见 §3 注）。

## 7. 回退

26.11.04 原样保留在 `releases/26.11.04/`。回退 = 用它的 `.amxd`。

## 8. 复现

```bash
python3 audit/prepare_26_11_05.py          # 重新生成
python3 audit/prepare_26_11_05.py --check  # 校验内嵌一致
python3 audit/audit_release.py --release releases/26.11.05 \
    --expect-lifter lowpass --expect-deno-shortcut no --expect-switch-ramp yes \
    --expect-gate 1.75 --expect-detail 0.95 --expect-ladder log
```
