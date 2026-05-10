# NASA 电池数值计算方法大作业报告

## 1. 项目概述

- 研究对象：`B0005`
- 原始数据文件：`/Users/linzelai/数值计算方法/nasa_battery_project/data/raw/5. Battery Data Set/1. BatteryAgingARC-FY08Q4/B0005.mat`
- 数据准备状态：`已找到 38 个 .mat 文件`
- 放电循环数：`168`
- 容量记录数：`168`

## 2. 单次放电曲线插值重建

选取代表性放电循环后，先依据电流阈值自动截取主放电区间，再对该区间的电压-时间与温度-时间曲线进行重建。使用的方法包括 Lagrange、Newton、分段线性与三次样条。

- 原始 discharge 记录长度：`329`
- 主放电区间长度：`297`
- 主放电时间范围：`[19.547, 2795.047]`

本部分新增图像包括：原始曲线与抽样节点图、四种方法总对比图、四宫格分方法图，以及每种方法与原始数据的单独对比图。

| method | target | mae | rmse | max_abs |
|---|---|---|---|---|
| Lagrange | Voltage | 0.002956 | 0.007761 | 0.042885 |
| Lagrange | Temperature | 0.129045 | 0.318263 | 1.424733 |
| Newton | Voltage | 0.002956 | 0.007761 | 0.042885 |
| Newton | Temperature | 0.129045 | 0.318263 | 1.424733 |
| PiecewiseLinear | Voltage | 0.014966 | 0.037512 | 0.153711 |
| PiecewiseLinear | Temperature | 0.052153 | 0.093509 | 0.340561 |
| CubicSpline | Voltage | 0.011963 | 0.027275 | 0.115433 |
| CubicSpline | Temperature | 0.029239 | 0.056551 | 0.251437 |

![Voltage Raw](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_original_with_nodes.png)


![Voltage](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_interpolation_comparison.png)

![Voltage Panels](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_interpolation_panels.png)

![Temperature Raw](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_original_with_nodes.png)

![Temperature](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_interpolation_comparison.png)

![Temperature Panels](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_interpolation_panels.png)

## 3. 数值积分计算容量与能量

本节积分对象同样采用主放电区间，而不直接使用包含静置或恢复尾段的完整 discharge 记录。

- 参考容量：`1.551846 Ah`
- 记录容量：`1.554689 Ah`
- 参考能量：`5.467209 Wh`

| n_intervals | quantity | method | value | abs_error |
|---|---|---|---|---|
| 16.000000 | Capacity | Trapezoid | 1.551732 | 0.000113 |
| 16.000000 | Capacity | Simpson | 1.551765 | 0.000081 |
| 16.000000 | Capacity | Romberg | 1.551773 | 0.000073 |
| 16.000000 | Energy | Trapezoid | 5.460789 | 0.006420 |
| 16.000000 | Energy | Simpson | 5.465281 | 0.001929 |
| 16.000000 | Energy | Romberg | 5.465538 | 0.001671 |
| 32.000000 | Capacity | Trapezoid | 1.551730 | 0.000116 |
| 32.000000 | Capacity | Simpson | 1.551729 | 0.000117 |
| 32.000000 | Capacity | Romberg | 1.551726 | 0.000120 |
| 32.000000 | Energy | Trapezoid | 5.464935 | 0.002275 |
| 32.000000 | Energy | Simpson | 5.466316 | 0.000893 |
| 32.000000 | Energy | Romberg | 5.466404 | 0.000806 |
| 64.000000 | Capacity | Trapezoid | 1.551686 | 0.000160 |
| 64.000000 | Capacity | Simpson | 1.551672 | 0.000174 |
| 64.000000 | Capacity | Romberg | 1.551667 | 0.000179 |
| 64.000000 | Energy | Trapezoid | 5.466137 | 0.001072 |
| 64.000000 | Energy | Simpson | 5.466538 | 0.000672 |
| 64.000000 | Energy | Romberg | 5.466556 | 0.000653 |
| 128.000000 | Capacity | Trapezoid | 1.551893 | 0.000047 |
| 128.000000 | Capacity | Simpson | 1.551961 | 0.000116 |
| 128.000000 | Capacity | Romberg | 1.551987 | 0.000142 |
| 128.000000 | Energy | Trapezoid | 5.467243 | 0.000034 |
| 128.000000 | Energy | Simpson | 5.467612 | 0.000403 |
| 128.000000 | Energy | Romberg | 5.467708 | 0.000498 |
| 256.000000 | Capacity | Trapezoid | 1.551841 | 0.000005 |
| 256.000000 | Capacity | Simpson | 1.551824 | 0.000022 |
| 256.000000 | Capacity | Romberg | 1.551811 | 0.000035 |
| 256.000000 | Energy | Trapezoid | 5.467184 | 0.000026 |
| 256.000000 | Energy | Simpson | 5.467164 | 0.000046 |
| 256.000000 | Energy | Romberg | 5.467122 | 0.000087 |


![Integration Error](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/integration_error_comparison.png)

## 4. 容量衰减拟合

- 初始容量均值：`1.841614 Ah`
- EOL 阈值（80%）：`1.473292 Ah`
- 实际 EOL 循环：`106.000000`

本部分新增图像包括：原始容量数据图、多模型总对比图、分模型面板图，以及每个模型与原始数据的单独对比图和残差图。

| model | train_rmse | test_rmse | max_abs | relative_rmse |
|---|---|---|---|---|
| poly1 | 0.029668 | 0.038825 | 0.079104 | 0.018142 |
| poly2 | 0.025456 | 0.103758 | 0.066397 | 0.015567 |
| poly3 | 0.016956 | 0.078248 | 0.071183 | 0.010369 |
| exponential | 0.033886 | 0.018790 | 0.084472 | 0.020721 |
| logarithmic | 0.091185 | 0.157505 | 0.328748 | 0.055760 |
| reciprocal | 0.148706 | 0.291581 | 0.327664 | 0.090934 |
| powerlaw | 0.099064 | 0.157225 | 0.422021 | 0.060578 |

![Capacity Raw](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_raw_data.png)


![Fits](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_degradation_fits.png)

![Fit Panels](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_panels.png)

![Fit Residuals](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_residuals.png)

## 5. 求根预测结果

- 电压截止阈值：`2.800000 V`
- 用于寿命预测的最佳模型：`exponential`

| target | method | root | iterations | function_value |
|---|---|---|---|---|
| VoltageCutoff | Bisection | 2740.820026 | 18.000000 | 0.000001 |
| VoltageCutoff | Newton | 2740.820326 | 3.000000 | -0.000000 |
| VoltageCutoff | Secant | 2740.820325 | 4.000000 | 0.000000 |
| CapacityEOL | Bisection | 107.052767 | 8.000000 | 0.000001 |
| CapacityEOL | Newton | 107.052885 | 1.000000 | 0.000000 |
| CapacityEOL | Secant | 107.052983 | 1.000000 | -0.000000 |


## 6. 结论

- 三次样条通常在放电曲线重建中兼顾平滑性与误差控制。
- Simpson 与 Romberg 在容量/能量积分上通常具有更高精度，但也更依赖节点规则性。
- 容量退化拟合中，训练误差较小的模型不一定具有最佳外推能力，应结合测试误差与阈值求解稳定性综合判断。
