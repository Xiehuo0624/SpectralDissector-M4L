# CHANGELOG — 26.11.08 候选「Focus → Band Sharp」

> 基线：**26.11.07**（候选）
> 本候选：`releases/26.11.08/`，设备 md5 `5e1a161e7ce35aa9a4273f68f53ecb87`，1,104,550 B
> 生成方式：`python3 audit/prepare_26_11_08.py`（可复现）；校验：`--check`
> **Live 参数：仍 41 个，索引不变**（只改名字/范围/功能）。

## 1. 为什么改

26.11.05 起 `Focus` 不再参与分带（分带陡度改成了内部常数 `band_sharp = 6`），
只剩"门的过渡带陡度"这一个作用。实测它几乎无可听效果：

| Focus | 门的平均开度 | band9 能量占比 |
|---|---|---|
| 1.0（默认） | 6.8% | 0.21% |
| 10.0 | 8.7% | 0.18% |

也就是说这个旋钮基本是死的。而 `band_sharp`（分带边界的软/硬）一直有听感，
却没有 UI——正好把这个槽位给它：

## 2. 改了什么

| # | 改动 | 位置 |
|---|---|---|
| 1 | **`Focus` → `Band Sharp`**：范围 1–10、默认 **6**（= 原来的内部值，行为不变）；面板上补了一个 `Sharp` 小标签 | `prams`（obj-49 / obj-25）+ `fft2`（obj-74 / obj-15） |
| 2 | **门的斜率固定 1.0**（= 原 Focus 默认值），门的判据、阈值、开关行为都不变 | `obj-40`（`clean_conf = norm_mag - deno_th;`） |
| 3 | 内部 `band_sharp` 参数改由 UI 驱动（`r band_sharp → prepend band_sharp → gen~`） | `fft2` + `obj-40` |

**没有**动：Spacing 6.0、Blur 0.05、Detail 0.95、Noise Gate 1.75、Cepstrum 默认开、
Relative 默认开、Threshold 默认 −3、Stability 300、Rise/Fall 固定 1/1、
Offset 7 个（用户要求保留）、22 通道路由、延迟（PDC 4032）。

## 3. Band Sharp 实测（26.11.08 默认参数，真实乐器语料）

| Band Sharp | 过渡带宽度 | 电平抖动 | 谱心抖动 | 纯净度 | 听感 |
|---|---|---|---|---|---|
| 2 | 9.5 dB | 0.36 dB | 0.0191 | 0.766 | 最稳，但带与带互渗、solo 时听到邻居 |
| 3 | 6.0 dB | 0.47 dB | 0.0214 | 0.814 | |
| 4 | 4.4 dB | 0.55 dB | 0.0252 | 0.840 | |
| **6（默认）** | 2.9 dB | 0.67 dB | 0.0267 | 0.866 | 与 26.11.06/07 完全一致 |
| 8 | 2.2 dB | 0.81 dB | 0.0300 | 0.877 | |
| 10 | 1.7 dB | 0.90 dB | 0.0307 | 0.881 | 最干净，但踩线时整根带宽跳 |

用法：solo 一条带——听到闪就把 Band Sharp 往低拧，听到隔壁谐波渗进来就往高拧。

## 4. 兼容性

- 参数总数仍 41、深度优先遍历索引不变；原 `Focus` 槽位现在叫 `Band Sharp`。
- 旧 Live Set 里该槽位的旧值 1–10 直接沿用（6 左右即当前默认行为；
  旧值 1.0 会变成"最软"，载入后请检查一次）。
- Offset（7 个逐带门槛微调）按要求保留，未做任何改动。

## 5. 复现

```bash
python3 audit/prepare_26_11_08.py --check
python3 testbed/cep_switch/run_regression.py --fft2 releases/26.11.08/patchers/fft2.maxpat
```
