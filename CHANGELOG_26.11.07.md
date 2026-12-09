# CHANGELOG — 26.11.07 候选「Stability 旋钮」

> 基线：**26.11.06**（候选）
> 本候选：`releases/26.11.07/`，设备 md5 `2da18581a1b058a1309903e21b752262`，1,104,550 B
> 生成方式：`python3 audit/prepare_26_11_07.py`（可复现）；校验：`--check`
> **Live 参数：仍 41 个，索引不变**（只改名/改功能/改默认值，不删对象）。

## 1. 为什么改

26.11.06 用「Rise/Fall = 3/3」+「分带输入 40/300 ms 平滑」把 band 的闪烁压了 ~30%。
随后实测发现：**Rise/Fall 在 1–4 之间完全等价**（0 才明显差），留着两个旋钮没有意义；
而真正决定「稳 ↔ 跟手」的是那个 40/300 ms 平滑的释放时间，它却被写死在代码里。
所以：Rise/Fall 旋钮去掉、机制固定 1/1；腾出的 Rise 槽位改成 **Stability**。

## 2. 改了什么

| # | 改动 | 位置 |
|---|---|---|
| 1 | **Rise / Fall 旋钮从面板删除**；分带输入的频域膨胀固定 **1/1**；同时把 `prepend rise_samp / fall_samp → gen~` 两条参数线断开（旧 Live Set 的 Rise/Fall 自动化不会再改到 DSP） | `prams` + `fft2` |
| 2 | **Rise 槽位 → Stability**：分带输入一阶平滑的**释放时间 100–600 ms**（默认 **300**，即 26.11.06 的写死值）；起音保持 40 ms 不变 | `prams`（obj-333）+ `fft2`（`r sm_rel → prepend sm_rel → obj-40`）+ `obj-40`（`Param sm_rel`） |
| 3 | **Threshold 默认 0 → −3** | `prams`（obj-64，参数名仍是 legacy 的 `live.slider[6]`） |
| 4 | Fall 槽位标记为 **Unused Fall (legacy)** 并从面板隐藏（参数对象保留 ⇒ 索引不变） | `prams`（obj-31 / obj-44 / obj-47） |

**没有**动：Spacing 6.0、内部 `band_sharp` 6.0、Blur 0.05、Detail 0.95、Noise Gate 1.75、
Cepstrum 默认开、Relative 默认开、22 通道路由、延迟（PDC 4032）。

## 3. Stability 旋钮实测（真实乐器语料，阈值已按 −3、Rise/Fall 1/1 计）

| Stability（释放 ms） | 持续音 切换/秒 | 持续音 电平抖动 | 验证集 切换/秒 | 纯净度 |
|---|---|---|---|---|
| 100 | 6.46 | 0.69 dB | 7.30 | 0.851 |
| 200 | 6.27 | 0.68 dB | 6.88 | 0.865 |
| **300（默认）** | **6.03** | **0.67 dB** | **6.85** | **0.866** |
| 450 | 6.02 | 0.67 dB | 6.68 | 0.868 |
| 600 | 5.83 | 0.67 dB | 6.42 | 0.870 |

→ 越大越稳、带音头/换音的「重新分配」越慢；越小越跟手、越容易闪。100–600 的跨度够用。

## 4. Threshold 默认 −3 的代价（如实记录）

Relative 开时 Threshold 是梯子 trim。−3 让门槛整体下移：更多谐波够得着上面几道门。

| 数据集 | band1 占比 | band8 占比 | 主带切换/秒 | 纯净度 |
|---|---|---|---|---|
| 持续音（Threshold 0） | 72.4% | 1.9% | 4.59 | 0.892 |
| 持续音（Threshold −3） | 85.7% | 1.1% | 6.03 | 0.867 |

用户实测听感 −3 更好（分带更饱满、band8 更薄），故采纳；客观指标的这点下降被记录在此。

## 5. 兼容性

- Live 参数总数仍 **41**，深度优先遍历的索引顺序不变（只改 longname / 范围 / 默认值）。
- 旧 Live Set 里对 Rise / Fall 的自动化会被忽略（两条参数线已断开）；对其它参数无影响。
- `Stability` 是原 Rise 槽位（第 38 个参数附近），旧 Set 里该槽位的旧值 0–4 载入后会被夹到 100–600；
  载入后请检查一次该旋钮的值（正常应为 300）。
- 内部 `rise_samp / fall_samp` 仍是 gen~ 的 Param，但不再有人写它们，恒为 1。

## 6. 复现

```bash
python3 audit/prepare_26_11_07.py --check
python3 testbed/cep_switch/run_regression.py --fft2 releases/26.11.07/patchers/fft2.maxpat
python3 testbed/stability/search.py --dir testbed/stability/sets/steady
```
