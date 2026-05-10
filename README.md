# NASA 电池数值计算方法大作业

本项目使用 NASA Ames PCoE 的锂电池老化公开数据集，围绕单块电池的放电曲线重建、容量/能量积分、容量衰减拟合与寿命预测，构建一条完整的 MATLAB 数值分析流程。

## 目录结构

- `run_nasa_battery_project.m`：主脚本
- `src/`：数据读取、插值、积分、拟合、求根等函数
- `data/raw/`：保留项目实际使用的 NASA 原始 `.mat` 文件和说明文本
- `data/processed/`：整理后的中间结果
- `outputs/figures/`：图像输出
- `outputs/tables/`：误差表、参数表
- `outputs/reports/`：Markdown 报告
- 根目录下的 `NASA电池数值计算方法实验报告.md/.pdf`：课程提交版报告

## 数据来源

- NASA DASHlink Battery Data Set: <https://c3.nasa.gov/dashlink/resources/133/>

## 当前数据状态

- 为减少项目体积，重复下载目录和历史压缩包已清理。
- 当前 `data/raw/` 中仅保留项目实际使用的 `.mat` 原始数据和必要说明文件。
- 项目运行只依赖 `data/raw/` 下现有的 `.mat` 文件。

## 运行方式

在 MATLAB 中进入本目录后运行：

```matlab
run_nasa_battery_project
```

命令行方式：

```bash
/Applications/MATLAB_R2025a.app/bin/matlab -batch "cd('/Users/linzelai/数值计算方法/nasa_battery_project'); run('run_nasa_battery_project.m');"
```

## 主要输出

- 单次放电的电压/温度插值对比图
- 容量与能量积分方法误差对比图
- 容量衰减拟合图
- 求根结果表
- 自动生成的项目总结报告 `outputs/reports/project_report.md`
