# CHANGELOG — 26.11.04 候选

> 基线：26.11.03（已由用户在 Live 实测“符合预期”）
> 本候选：`releases/26.11.04/`，设备 md5 **`c02cf2216e67746b81d42706b86d46ed`**，1,104,550 B
> 未发布；A 侧改动；VCV/Tiliqua 未动。

## 1. 改动

| # | 改动 | 位置 | 行为 |
|---|---|---|---|
| 1 | 设备/文件名改名 | 文件名 `Spectral Separator.amxd` → `Spectral Dissector.amxd`；同步主 patcher 标题与容器内 `fnam` | 包内设备名与作品名一致；容器偏移/长度不变 |
| 2 | 悬空参数改名 | 主 patcher `obj-37`：`parameter_longname/shortname` `live.toggle` → **`Unused (legacy)`** | 参数索引不变；不再以 `live.toggle` 出现在 Live；死参数仍在，但不误导 |
| 3 | Cepstrum 关断加 10 ms ramp | `gen~ obj-40`：`History switch_mix(0)` + 线性步进 | 开→关时 `denoise_gate` 从当前值用 10 ms 收到 1；稳态仍**精确为 1**，band9=0 |
| 4 | 保留 26.11.03 全部修复 | — | lifter 低通、`deno_th==0` 短路移除、死 `fftchange` 清理、主 patcher 松散源 |

**未改**：开关默认关、detail 公式、NORM、`abs~` 移除、延迟、UI、路由、B/C。

## 2. ramp 细节

旧：

```text
denoise_gate = cepstrum_on == 0 ? 1.0 : denoise_gate_smooth;
```

新：

```text
History switch_mix(0);

switch_step = 1.0 / max(1.0, samplerate * 0.01);
switch_mix = clamp(switch_mix + clamp(cepstrum_on - switch_mix, -switch_step, switch_step), 0, 1);
denoise_gate = 1.0 + switch_mix * (denoise_gate_smooth - 1.0);
```

- 10 ms 线性步进；`switch_mix` 到 0/1 后被 clamp 精确停住。
- 关→开：0→1，gate 从 1 平滑到 `denoise_gate_smooth`。
- 开→关：1→0，gate 从当前值平滑到 1；稳态 `denoise_gate=1`，`out9=(1-1)*harm_mask=0`。
- 采样率变化时 ramp 时长仍是 10 ms（按 `samplerate` 换算）。

## 3. 校验

| 项 | 结果 |
|---|---|
| `audit_release.py --expect-lifter lowpass --expect-deno-shortcut no --expect-switch-ramp yes` | **46/46** |
| `verify_device.py --proj <candidate>` | **13/13** |
| `verify_layout.py --proj <candidate> --require-cepstrum` | **通过** |
| `testbed/cep_switch/run_regression.py --fft2 releases/26.11.04/patchers/fft2.maxpat` | **PASS**（off=0.000、on≈0.15、deno0≈0.04） |
| 内嵌 fft2/main == 松散源 | ✅ |
| 设备总长/容器偏移 | ✅ 1,104,550 B |

原始输出：
[`audit/out/261104_static_checks.txt`](../../audit/out/261104_static_checks.txt)、
[`testbed/cep_switch/reports/regression_26.11.04.txt`](../../testbed/cep_switch/reports/regression_26.11.04.txt)。

## 4. CPU 占比测试状态

**按最终决定：不做 CPU 对照，也不做 CPU bypass。** 以下仅为历史尝试记录。

- 尝试在独立 Max 里用 `adstatus cpu` + `metro` 采集；该环境返回 `0`，不可用。
- 尝试用 OS 级 `ps/top`/`libproc` 采样 Max 进程 CPU；被当前沙箱拒绝（Operation not permitted）。
- 因此没有“Cepstrum 占设备 CPU x%”的可信数据。

**历史建议（未执行，现已不要求）**：

1. 用 26.11.04 正常设备，Cepstrum 关，播放同一段 10 秒素材，记 Live CPU 表读数/峰值；
2. 用一个“无 p cepstrum”的对照设备（我可以生成）重复，其他参数完全相同；
3. 两者差值就是 Cepstrum 的 CPU 占比。
4. 若差值 < 3–5%：不值得为 bypass 改音频架构；若 > 10–15%：再立项。

> 目前结构上是“关也计算”；在数据出来前，保持现状最稳。

## 5. 限制

- 没有在 Live 12.3.7 里加载 26.11.04 完整 `.amxd`；ramp 只做了 Max 9.0.9 的 fft2 回归，未做专门“tone+突然关”的听感测试。
- `Unused (legacy)` 仍是死参数；改名只解决误导，不解决“多一个参数”。
- `noise~` 非确定；回归判据是 0/非 0。
- 版本号/构建日期 26.11.04 暂定。

## 6. 回退

```bash
cp -Rp releases/26.11.03/. releases/26.11.04/
```

或直接用 `releases/26.11.03/Spectral Separator.amxd`（你已实测的版本，旧名）。
