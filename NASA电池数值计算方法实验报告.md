<div class="cover" style="break-after:page;font-family:方正公文仿宋;width:100%;height:100%;border:none;margin: 0 auto;text-align:center;">
    <div style="width:60%;margin: 0 auto;height:0;padding-bottom:10%;">
        </br>
        <img src="https://raw.githubusercontent.com/Keldos-Li/pictures/main/typora-latex-theme/ZJU-name.svg" alt="校名" style="width:100%;"/>
    </div>
    </br></br></br></br></br>
    <div style="width:60%;margin: 0 auto;height:0;padding-bottom:40%;">
        <img src="https://raw.githubusercontent.com/Keldos-Li/pictures/main/typora-latex-theme/ZJU-logo.svg" alt="校徽" style="width:100%;"/>
	</div>
    </br></br></br></br></br></br></br></br>
    <span style="font-family:华文黑体Bold;text-align:center;font-size:17pt;margin: 10pt auto;line-height:30pt;">《基于 NASA 电池老化数据的曲线重建、参数估计与寿命预测》</span>
    <p style="text-align:center;font-size:14pt;margin: 0 auto">数值计算方法课程大作业实验报告</p>
    </br>
    </br>
    <table style="border:none;text-align:center;width:72%;font-family:仿宋;font-size:14px; margin: 0 auto;">
    <tbody style="font-family:方正公文仿宋;font-size:12pt;">
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">题　　目</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 基于 NASA 电池老化数据的曲线重建、参数估计与寿命预测</td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">上课时间</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 周二678</td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">授课教师</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 徐祖华</td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">姓　　名</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 林泽来</td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">学　　号</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 3240103714</td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">组　　别</td>
    		<td style="width:%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> </td>     </tr>
    	<tr style="font-weight:normal;"> 
    		<td style="width:20%;text-align:right;">日　　期</td>
    		<td style="width:2%">：</td> 
    		<td style="width:40%;font-weight:normal;border-bottom: 1px solid;text-align:center;font-family:华文仿宋"> 2026.5.5</td>     </tr>
    </tbody>              
    </table>
</div>

<!-- 注释语句：导出PDF时会在这里分页 -->


# 基于 NASA 电池老化数据的曲线重建、参数估计与寿命预测

<center><div style='height:2mm;'></div><div style="font-family:华文楷体;font-size:14pt;">林泽来，自动化（控制），3240103714</div></center>
<center><span style="font-family:华文楷体;font-size:9pt;line-height:9mm">浙江大学</span>
</center>
<div>
<div style="width:52px;float:left; font-family:方正公文黑体;">摘　要：</div> 
<div style="overflow:hidden; font-family:华文楷体;">本实验基于 NASA Ames Prognostics Center of Excellence 公布的锂离子电池老化数据集，选取 B0005 电池作为研究对象，围绕主放电区间曲线重建、容量与能量数值积分、容量衰减拟合建模以及寿命阈值预测四个任务展开。考虑到原始 discharge 记录内部包含静置点与恢复尾段，本文首先通过分段方式提取持续负电流的主放电区间，再在该区间上开展插值、积分和截止时刻求解。插值部分比较了 Lagrange、Newton、分段线性和三次样条方法；积分部分比较了复合梯形、复合 Simpson 与 Romberg 积分；拟合部分在原有一次、二次、三次多项式和指数拟合基础上，进一步加入对数、倒数和幂律模型；求根部分比较了二分法、牛顿法和割线法在截止电压时刻与寿命终止循环数求解中的表现。实验结果表明：分段预处理是保证分析合理性的关键；对于主放电区间的电压曲线，全局插值可取得较高精度，而温度曲线更适合样条与局部方法；容量衰减问题中，指数模型虽然训练误差略高，但测试误差最低，最终给出的 EOL 预测循环数约为 107.05，与真实值 106 接近。本文较完整地展示了数值计算方法在真实工程数据分析中的综合应用过程。</div>
</div>
<div>
<div style="width:52px;float:left; font-family:方正公文黑体;">关键词：</div> 
<div style="overflow:hidden; font-family:华文楷体;">NASA电池数据；数值插值；数值积分；最小二乘拟合；寿命预测</div>
</div>

## 目录

[TOC]

<center>说明：正文中的代码均为核心算法节选，完整 MATLAB 实现见附录 B 所列项目源码目录。</center>

## 引言

　　锂离子电池被广泛应用于消费电子、储能系统和新能源汽车，其容量衰减、工作电压变化与剩余寿命评估是典型的工程问题。对于此类问题，通常既存在离散测量数据，又需要进行曲线重建、积分计算、参数拟合与阈值求解，因此十分适合作为数值计算方法课程的大作业选题。与课堂中使用理想解析函数的例题相比，真实工程数据更能体现不同数值算法在稳定性、精度和适用范围上的差异。

　　本文选取 NASA 公开锂电池老化数据集中的 B0005 电池作为研究对象。该数据集同时包含单次放电过程的时间、电压、电流和温度数据，以及多循环下的容量衰减信息，因此可以自然构造出“插值重建—数值积分—拟合建模—非线性求根”这一条完整的数值分析链条。

　　需要特别说明的是，NASA 数据中的 `discharge` 记录并不一定等同于理想意义上的“从头到尾持续纯放电”。对代表性循环检查后可以发现，记录起始和末尾往往带有电流接近零的静置段或恢复尾段。如果直接将整条记录视为纯放电曲线，会给插值、积分和截止时刻求解带来额外偏差。因此，本文先对单条 `discharge` 数据进行分段，仅保留持续负电流的主放电区间，再开展后续实验。

　　本文主要研究内容包括：

1. 对主放电区间中的电压曲线与温度曲线进行插值重建；
2. 采用多种数值积分方法计算主放电区间的有效容量与输出能量；
3. 对容量衰减曲线建立多种退化模型，并比较模型的拟合能力与外推能力；
4. 利用求根方法预测截止电压时刻和 EOL 寿命阈值对应循环数。

## 数据来源与预处理

### 数据来源

　　本实验所用数据来自 NASA Ames Prognostics Center of Excellence 发布的锂离子电池老化数据集。当前项目的 `data/raw/` 目录中共保留 `38` 个 `.mat` 数据文件。本文选取其中的 `B0005` 电池作为主研究对象，其原始数据文件位于：

`nasa_battery_project/data/raw/5. Battery Data Set/1. BatteryAgingARC-FY08Q4/B0005.mat`

　　对 B0005 数据整理后，共得到 `168` 个放电循环和对应的 `168` 条容量记录。每条放电记录中可提取时间、电压、电流和温度序列；在生命周期层面，可整理出 `cycle-capacity` 衰减曲线。

### 数据预处理策略

　　为了使实验结构清晰，本文将数据划分为两类：

1. 单次放电时序数据 `t, U(t), I(t), T(t)`，用于插值、积分和截止电压时刻求解；
2. 多循环容量退化数据 `cycle, capacity`，用于拟合建模和寿命预测。

　　对于单次放电时序数据，本文不直接使用完整 `discharge` 记录，而是进一步提取主放电区间。以所选代表性循环为例，原始记录长度约为 `329` 个采样点，而截取后的主放电区间长度约为 `297` 个采样点，对应时间范围约为 `[19.547, 2795.047] s`。在主放电区间内，电流稳定在负值附近，电压总体呈下降趋势，物理意义更加明确。这样的分段处理能够避免将放电前后的静置点和恢复尾段误当成有效放电过程，从而为后续插值、积分和截止电压时刻求解提供更合理的数据基础。

![完整 discharge 记录与主放电区间示意](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/discharge_segmentation_overview.png)

<center>图 2-1 完整 discharge 记录与主放电区间示意</center>

　　如图 2-1 所示，完整 `discharge` 记录中的电压和电流并不是从起点到终点都对应有效放电过程。灰色曲线表示原始记录，彩色高亮部分表示依据负电流阈值提取出的主放电区间。可以看到，记录起始和结束附近存在若干电流接近零的区段，而主放电区间则集中表现为持续负电流和明显的电压下降过程。因此，在后续实验中只保留这一区间进行分析，更符合实际物理意义。

　　对于多循环寿命退化数据，本文将每个放电循环对应的容量记录整理为 `cycle-capacity` 曲线，用于分析电池寿命随循环次数增加而衰减的规律。这部分数据与单次放电曲线的研究对象不同，它反映的是宏观生命周期层面的性能退化，而不是某一次放电内部的瞬态变化，因此更适合用于拟合建模和 EOL 寿命预测。

![原始容量衰减数据](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_raw_data.png)

<center>图 2-2 B0005 电池原始容量衰减数据</center>

　　从图 2-2 可以看出，电池容量随循环数整体下降，但局部存在轻微波动。这说明寿命退化数据更符合真实测量场景，而不是一个理想平滑解析函数，因此在后续拟合建模中既要关注整体下降趋势，也要考虑模型的抗波动能力和外推稳定性。

## 问题一：单次放电曲线的插值重建

### 问题描述与实验结果

　　本文选取一个容量接近中位水平的代表性放电循环，在其主放电区间的高密度原始数据上抽取少量节点，然后分别采用 Lagrange 插值、Newton 插值、分段线性插值和三次样条插值恢复完整曲线。实验分别对电压曲线和温度曲线进行重建，并用平均绝对误差 MAE、均方根误差 RMSE 与最大绝对误差进行评价。插值误差汇总见表 3-1。

<center>表 3-1 主放电区间插值误差比较</center>

| 方法 | 目标曲线 | MAE | RMSE | 最大绝对误差 |
|---|---|---:|---:|---:|
| Lagrange | 电压 | 0.002956 | 0.007761 | 0.042885 |
| Newton | 电压 | 0.002956 | 0.007761 | 0.042885 |
| 分段线性 | 电压 | 0.014966 | 0.037512 | 0.153711 |
| 三次样条 | 电压 | 0.011963 | 0.027275 | 0.115433 |
| Lagrange | 温度 | 0.129045 | 0.318263 | 1.424733 |
| Newton | 温度 | 0.129045 | 0.318263 | 1.424733 |
| 分段线性 | 温度 | 0.052153 | 0.093509 | 0.340561 |
| 三次样条 | 温度 | 0.029239 | 0.056551 | 0.251437 |

![原始电压曲线与抽样节点](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_original_with_nodes.png)

<center>图 3-1 主放电区间原始电压曲线与抽样节点</center>

![电压插值总对比图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_interpolation_comparison.png)

<center>图 3-2 主放电区间电压插值总对比图</center>

![温度插值总对比图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_interpolation_comparison.png)

<center>图 3-3 主放电区间温度插值总对比图</center>

![插值方法面板图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_interpolation_panels.png)

<center>图 3-4 主放电区间电压插值方法面板图</center>

　　由表 3-1 和图 3-2 至图 3-4 可见，Lagrange 与 Newton 插值在电压曲线上的误差最小，这是因为两者本质上对应同一个全局插值多项式，而当前主放电电压曲线较平滑。对于温度曲线，三次样条与分段线性方法表现更优，说明温度曲线更适合由局部方法进行稳定重建。

### Lagrange 插值算法解析

　　Lagrange 插值在给定节点 $(x_i,y_i)$ 上构造基函数

$$
L_i(x)=\prod_{j\neq i}\frac{x-x_j}{x_i-x_j},
$$

从而得到全局插值多项式

$$
P_n(x)=\sum_{i=0}^{n} y_iL_i(x).
$$

　　其优点是公式直接、理论清晰；缺点是当节点数较多时，容易出现高次多项式振荡。本文 MATLAB 核心实现如下：

```matlab
function yq = lagrange_eval(x, y, xq)
x = x(:)';
y = y(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));

n = length(x);
for k = 1:length(xq)
    xx = xq(k);
    p = 0;
    for i = 1:n
        Li = 1;
        for j = 1:n
            if j ~= i
                Li = Li * (xx - x(j)) / (x(i) - x(j));
            end
        end
        p = p + y(i) * Li;
    end
    yq(k) = p;
end
yq = reshape(yq, shape_q);
end
```

### Newton 插值算法解析

　　Newton 插值采用差商形式表示插值多项式：

$$
P_n(x)=f[x_0]+f[x_0,x_1](x-x_0)+\cdots+f[x_0,\ldots,x_n]\prod_{k=0}^{n-1}(x-x_k).
$$

　　Newton 形式的优势在于增量构造方便，当加入新节点时不必重写全部多项式。本文先通过差商表求系数，再采用嵌套乘法计算插值值：

```matlab
function dd = newton_divided_diff(x, y)
x = x(:)';
y = y(:)';
n = length(x);
D = zeros(n, n);
D(:, 1) = y(:);
for j = 2:n
    for i = j:n
        D(i, j) = (D(i, j - 1) - D(i - 1, j - 1)) / ...
                  (x(i) - x(i - j + 1));
    end
end
dd = diag(D)';
end
```

```matlab
function yq = newton_eval(x, dd, xq)
x = x(:)';
dd = dd(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));

n = length(dd);
for k = 1:length(xq)
    p = dd(n);
    for i = n - 1:-1:1
        p = p * (xq(k) - x(i)) + dd(i);
    end
    yq(k) = p;
end
yq = reshape(yq, shape_q);
end
```

### 分段线性插值算法解析

　　分段线性插值在每个局部区间 $[x_i,x_{i+1}]$ 上用一次函数连接，即

$$
S(x)=\frac{x_{i+1}-x}{x_{i+1}-x_i}y_i+\frac{x-x_i}{x_{i+1}-x_i}y_{i+1}.
$$

　　该方法实现简单、稳定性高，但在节点处只有函数值连续，不保证导数连续。本文的核心实现如下：

```matlab
function yq = pw_linear_eval(x, y, xq)
x = x(:)';
y = y(:)';
shape_q = size(xq);
xq = xq(:)';
yq = zeros(size(xq));
n = length(x);

for k = 1:length(xq)
    xx = xq(k);
    if xx <= x(1)
        i = 1;
    elseif xx >= x(n)
        i = n - 1;
    else
        i = find(x <= xx, 1, 'last');
        if i == n
            i = n - 1;
        end
    end
    t = (xx - x(i)) / (x(i + 1) - x(i));
    yq(k) = (1 - t) * y(i) + t * y(i + 1);
end
yq = reshape(yq, shape_q);
end
```

### 三次样条插值算法解析

　　三次样条插值在每个小区间上构造三次多项式，并要求在节点处函数值、一阶导数和二阶导数连续。对于自然边界条件，有

$$
M_0=M_n=0,
$$

其中 $M_i=S''(x_i)$。内部节点满足三对角线性方程组：

$$
h_{i-1}M_{i-1}+2(h_{i-1}+h_i)M_i+h_iM_{i+1}
=6\left[\frac{y_{i+1}-y_i}{h_i}-\frac{y_i-y_{i-1}}{h_{i-1}}\right].
$$

　　该方法兼具较好的平滑性和较高稳定性。本文中三次样条二阶导数的求解实现如下：

```matlab
function M = cubic_spline_second_derivatives(x, y)
x = x(:);
y = y(:);
n = length(x);
h = diff(x);

if n < 3
    M = zeros(size(x));
    return;
end

diag_main = 2 * (h(1:end - 1) + h(2:end));
upper = h(2:end - 1);
lower = h(2:end - 1);
rhs = 6 * ((y(3:end) - y(2:end - 1)) ./ h(2:end) - ...
           (y(2:end - 1) - y(1:end - 2)) ./ h(1:end - 1));

A = diag(diag_main) + diag(upper, 1) + diag(lower, -1);
M_inner = A \ rhs;
M = [0; M_inner; 0];
end
```

## 问题二：单次放电过程的数值积分

### 问题描述与实验结果

　　设主放电区间内电流为 $I(t)$，电压为 $U(t)$，则电池放电容量与输出能量分别为

$$
Q=\int I(t)\,\mathrm{d}t,\qquad E=\int U(t)I(t)\,\mathrm{d}t.
$$

　　本文采用复合梯形公式、复合 Simpson 公式和 Romberg 积分进行计算。为了比较误差，程序先对原始时序数据构造高密度参考曲线，再将不同区间划分下的积分结果与参考值对照。实验得到参考容量 `1.551846 Ah`，记录容量 `1.554689 Ah`，参考能量 `5.467209 Wh`。代表性积分结果见表 4-1。

<center>表 4-1 主放电区间数值积分代表性结果</center>

| 区间数 | 物理量 | 方法 | 数值结果 | 绝对误差 |
|---|---|---|---:|---:|
| 32 | 容量 | 梯形 | 1.551730 | 0.000116 |
| 32 | 容量 | Simpson | 1.551729 | 0.000117 |
| 32 | 容量 | Romberg | 1.551726 | 0.000120 |
| 64 | 能量 | 梯形 | 5.466137 | 0.001072 |
| 64 | 能量 | Simpson | 5.466538 | 0.000672 |
| 64 | 能量 | Romberg | 5.466556 | 0.000653 |
| 256 | 容量 | 梯形 | 1.551841 | 0.000005 |
| 256 | 容量 | Simpson | 1.551824 | 0.000022 |
| 256 | 容量 | Romberg | 1.551811 | 0.000035 |

![积分误差比较图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/integration_error_comparison.png)

<center>图 4-1 主放电区间积分误差比较图</center>

　　由表 4-1 和图 4-1 可见，在主放电区间这一较规则、较平滑的数据段上，三种积分方法都取得了很高精度。理论上 Simpson 和 Romberg 具有更高阶精度，但在离散真实数据上，梯形公式在部分区间数下同样表现优秀。

### 复合梯形公式算法解析

　　复合梯形公式将积分区间划分为若干小区间，在每个小区间内以梯形面积近似积分：

$$
\int_a^b f(x)\,\mathrm{d}x\approx
\sum_{i=0}^{n-1}\frac{h_i}{2}\bigl[f(x_i)+f(x_{i+1})\bigr].
$$

　　核心代码如下：

```matlab
function result = composite_trapezoid(x, y)
x = x(:);
y = y(:);
result = sum((x(2:end) - x(1:end - 1)) .* ...
    (y(1:end - 1) + y(2:end)) / 2);
end
```

### 复合 Simpson 公式算法解析

　　Simpson 公式在相邻两个小区间上以二次插值多项式逼近被积函数，等距节点下有

$$
\int_a^b f(x)\,\mathrm{d}x\approx
\frac{h}{3}\left[f(x_0)+f(x_n)+4\sum f(x_{2i-1})+2\sum f(x_{2i})\right].
$$

　　由于 Simpson 公式要求等距节点，程序先检查网格间距，再分别处理偶数和奇数区间数：

```matlab
function result = composite_simpson(x, y)
x = x(:);
y = y(:);
n = length(x) - 1;

h = diff(x);
if max(abs(h - h(1))) > 1e-10
    error('Simpson 公式要求等距节点。');
end
h = h(1);

if mod(n, 2) == 0
    result = h / 3 * (y(1) + y(end) + ...
        4 * sum(y(2:2:end - 1)) + 2 * sum(y(3:2:end - 2)));
else
    result = h / 3 * (y(1) + y(end - 3) + ...
        4 * sum(y(2:2:end - 4)) + 2 * sum(y(3:2:end - 5)));
    result = result + 3 * h / 8 * ...
        (y(end - 3) + 3 * y(end - 2) + 3 * y(end - 1) + y(end));
end
end
```

### Romberg 积分算法解析

　　Romberg 积分以复合梯形公式为基础，利用 Richardson 外推逐步消去低阶误差项，递推公式为

$$
R_{k,j}=R_{k,j-1}+\frac{R_{k,j-1}-R_{k-1,j-1}}{4^{j-1}-1}.
$$

　　其实现方式如下：

```matlab
function result = romberg_integral(fun, a, b, max_level)
R = zeros(max_level, max_level);
for k = 1:max_level
    n = 2^(k - 1);
    x = linspace(a, b, n + 1);
    y = fun(x);
    R(k, 1) = composite_trapezoid(x, y);
    for j = 2:k
        R(k, j) = R(k, j - 1) + ...
            (R(k, j - 1) - R(k - 1, j - 1)) / (4^(j - 1) - 1);
    end
end
result = R(max_level, max_level);
end
```

## 问题三：容量衰减拟合建模

### 问题描述与模型设计

　　设循环次数为 $k$，容量为 $C(k)$。为了刻画电池寿命退化过程，本文在原有多项式拟合和指数拟合基础上，进一步补充对数拟合、倒数拟合和幂律拟合，使拟合部分的模型类型更加完整。模型形式见表 5-1。

<center>表 5-1 容量衰减拟合模型形式</center>

| 模型名称 | 数学形式 |
|---|---|
| 一次多项式 | $C(k)=a_1k+a_0$ |
| 二次多项式 | $C(k)=a_2k^2+a_1k+a_0$ |
| 三次多项式 | $C(k)=a_3k^3+a_2k^2+a_1k+a_0$ |
| 指数拟合 | $C(k)=ae^{bk}$ |
| 对数拟合 | $C(k)=a+b\ln k$ |
| 倒数拟合 | $C(k)=a+\dfrac{b}{k}$ |
| 幂律拟合 | $C(k)=ak^b$ |

　　实验按 `80%` 训练集和 `20%` 测试集划分数据，以训练 RMSE、测试 RMSE、最大绝对误差和相对 RMSE 作为评价指标。初始容量均值取前 `5` 个循环容量的平均值，得到

$$
C_0\approx 1.841614\ \text{Ah},
\qquad
C_{\text{EOL}}=0.8C_0\approx 1.473292\ \text{Ah}.
$$

　　原始数据中，容量首次低于该阈值的循环数约为 `106`。

### 拟合结果与比较

　　各模型在训练集和测试集上的误差比较见表 5-2。

<center>表 5-2 容量衰减拟合误差比较</center>

| 模型 | 训练 RMSE | 测试 RMSE | 最大绝对误差 | 相对 RMSE |
|---|---:|---:|---:|---:|
| 一次多项式 | 0.029668 | 0.038825 | 0.079104 | 0.018142 |
| 二次多项式 | 0.025456 | 0.103758 | 0.066397 | 0.015567 |
| 三次多项式 | 0.016956 | 0.078248 | 0.071183 | 0.010369 |
| 指数拟合 | 0.033886 | 0.018790 | 0.084472 | 0.020721 |
| 对数拟合 | 0.091185 | 0.157505 | 0.328748 | 0.055760 |
| 倒数拟合 | 0.148706 | 0.291581 | 0.327664 | 0.090934 |
| 幂律拟合 | 0.099064 | 0.157225 | 0.422021 | 0.060578 |

![容量衰减总拟合图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_degradation_fits.png)

<center>图 5-1 容量衰减多模型总拟合图</center>

![拟合模型面板图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_panels.png)

<center>图 5-2 容量衰减分模型拟合面板图</center>

![拟合残差图](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_residuals.png)

<center>图 5-3 容量衰减拟合残差比较图</center>

　　由表 5-2 以及图 5-1 至图 5-3 可见，三次多项式在训练集上误差最小，说明其样本内拟合能力最强；但若考虑测试集表现，指数拟合的 `test RMSE = 0.018790` 最低，明显优于其余模型，因此更适合用作寿命阈值预测模型。新增的对数、倒数和幂律模型在这组数据上的表现不如指数拟合，但它们作为经验模型仍然具有比较价值，可以用来说明“训练误差小并不等于外推效果好”这一点。

### 最小二乘多项式拟合算法解析

　　多项式拟合通过最小二乘法最小化误差平方和

$$
\min \sum_{i=1}^{m}\bigl(P_n(x_i)-y_i\bigr)^2,
$$

构造 Vandermonde 矩阵 $V$ 后，可得到法方程

$$
V^\mathrm{T}V\boldsymbol{a}=V^\mathrm{T}\boldsymbol{y}.
$$

　　本文用高斯消元法求解该线性方程组，核心代码如下：

```matlab
function fit = polyfit_via_normal_eq(x, y, degree)
x = x(:);
y = y(:);
n = numel(x);
V = zeros(n, degree + 1);
for j = 0:degree
    V(:, degree + 1 - j) = x.^j;
end

A = V' * V;
b = V' * y;
coef = gaussian_elimination_pp(A, b);
yhat = V * coef;
fit.coef = coef.';
fit.yhat = yhat;
end
```

### 指数拟合算法解析

　　指数模型

$$
C(k)=ae^{bk}
$$

可通过取对数转化为线性模型

$$
\ln C(k)=\ln a + bk.
$$

　　于是只需对 $(k,\ln C)$ 做一次线性最小二乘拟合。核心实现如下：

```matlab
function fit = exponential_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = y > 0 & isfinite(y) & isfinite(x);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([x, ones(size(x))], log(y));
b = linear_fit.coef(1);
loga = linear_fit.coef(2);
a = exp(loga);
yhat = a * exp(b * x);
fit.a = a;
fit.b = b;
fit.yhat = yhat;
end
```

### 对数拟合算法解析

　　对数模型形式为

$$
C(k)=a+b\ln k.
$$

　　由于对参数 $(a,b)$ 是线性的，因此可以直接使用正规方程求解。程序的核心部分如下：

```matlab
function fit = logarithmic_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = x > 0 & isfinite(x) & isfinite(y);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([log(x), ones(size(x))], y);
b = linear_fit.coef(1);
a = linear_fit.coef(2);
yhat = a + b * log(x);
fit.a = a;
fit.b = b;
fit.yhat = yhat;
end
```

### 倒数拟合算法解析

　　倒数模型形式为

$$
C(k)=a+\frac{b}{k}.
$$

　　将 $1/k$ 看作新的自变量，同样可以转化为线性最小二乘问题。核心实现如下：

```matlab
function fit = reciprocal_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = x ~= 0 & isfinite(x) & isfinite(y);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([1 ./ x, ones(size(x))], y);
b = linear_fit.coef(1);
a = linear_fit.coef(2);
yhat = a + b ./ x;
fit.a = a;
fit.b = b;
fit.yhat = yhat;
end
```

### 幂律拟合算法解析

　　幂律模型

$$
C(k)=ak^b
$$

取对数后变为

$$
\ln C(k)=\ln a + b\ln k,
$$

也可以采用线性化后的最小二乘方法求解。实现如下：

```matlab
function fit = power_law_fit_linearized(x, y)
x = x(:);
y = y(:);
mask = x > 0 & y > 0 & isfinite(x) & isfinite(y);
x = x(mask);
y = y(mask);

linear_fit = fit_linear_basis_normal_eq([log(x), ones(size(x))], log(y));
b = linear_fit.coef(1);
loga = linear_fit.coef(2);
a = exp(loga);
yhat = a * (x .^ b);
fit.a = a;
fit.b = b;
fit.yhat = yhat;
end
```

### 高斯消元法算法解析

　　由于最小二乘法方程最终需要解线性方程组，本文实现了带部分主元选取的高斯消元法。其思路是在每一列选取绝对值最大的主元进行交换，以减轻舍入误差放大。核心代码如下：

```matlab
function x = gaussian_elimination_pp(A, b)
N = size(A, 1);
for k = 1:N - 1
    [~, pivot_rel] = max(abs(A(k:N, k)));
    pivot = pivot_rel + k - 1;
    if pivot ~= k
        A([k, pivot], :) = A([pivot, k], :);
        b([k, pivot]) = b([pivot, k]);
    end
    for i = k + 1:N
        factor = A(i, k) / A(k, k);
        A(i, k:N) = A(i, k:N) - factor * A(k, k:N);
        b(i) = b(i) - factor * b(k);
    end
end
x = zeros(N, 1);
for i = N:-1:1
    x(i) = (b(i) - A(i, i + 1:N) * x(i + 1:N)) / A(i, i);
end
end
```

## 问题四：关键时刻与寿命阈值求解

### 问题描述与实验结果

　　在插值和拟合模型构建完成后，本文进一步求解两个关键根：

1. 主放电区间内电压降到截止值 `2.8V` 的时刻；
2. 容量拟合曲线下降到 `80%` 初始容量阈值时对应的循环数。

　　截止电压时刻基于三次样条电压函数求解；EOL 循环数基于测试误差最优的指数拟合模型求解。结果见表 6-1。

<center>表 6-1 截止电压时刻与 EOL 循环数求根结果</center>

| 目标 | 方法 | 根值 | 迭代次数 |
|---|---|---:|---:|
| 截止电压时刻 | 二分法 | 2740.820026 | 18 |
| 截止电压时刻 | 牛顿法 | 2740.820326 | 3 |
| 截止电压时刻 | 割线法 | 2740.820325 | 4 |
| EOL 循环数 | 二分法 | 107.052767 | 8 |
| EOL 循环数 | 牛顿法 | 107.052885 | 1 |
| EOL 循环数 | 割线法 | 107.052983 | 1 |

　　由表 6-1 可以看到，牛顿法和割线法在两个问题上都明显快于二分法；但二分法由于只依赖区间异号条件，收敛更稳健，因此适合作为基准方法。

### 二分法算法解析

　　二分法要求初始区间 $[a,b]$ 满足 $f(a)f(b)<0$，然后不断将区间长度减半。若中点函数值足够接近零或区间已足够小，则认为收敛。核心实现如下：

```matlab
function result = bisection_method(fun, a, b, tol, max_iter)
fa = fun(a);
fb = fun(b);
if fa * fb > 0
    error('二分法区间端点同号。');
end

for iter = 1:max_iter
    c = (a + b) / 2;
    fc = fun(c);
    if abs(fc) < tol || abs(b - a) / 2 < tol
        result.root = c;
        result.iterations = iter;
        result.value = fc;
        return;
    end
    if fa * fc < 0
        b = c;
        fb = fc;
    else
        a = c;
        fa = fc;
    end
end
result.root = c;
result.iterations = max_iter;
result.value = fc;
end
```

### 牛顿法算法解析

　　牛顿法利用切线迭代思想：

$$
x_{k+1}=x_k-\frac{f(x_k)}{f'(x_k)}.
$$

　　当初值靠近真根且导数不接近零时，其局部收敛速度通常很快。实现如下：

```matlab
function result = newton_method(fun, dfun, x0, tol, max_iter)
x = x0;
for iter = 1:max_iter
    fx = fun(x);
    dfx = dfun(x);
    if abs(dfx) < 1e-12
        error('Newton 法导数过小。');
    end
    x_new = x - fx / dfx;
    if abs(x_new - x) < tol || abs(fun(x_new)) < tol
        result.root = x_new;
        result.iterations = iter;
        result.value = fun(x_new);
        return;
    end
    x = x_new;
end
result.root = x;
result.iterations = max_iter;
result.value = fun(x);
end
```

### 割线法算法解析

　　割线法用两点差商近似导数，其迭代格式为

$$
x_{k+1}=x_k-\frac{f(x_k)(x_k-x_{k-1})}{f(x_k)-f(x_{k-1})}.
$$

　　该方法不需要显式导数，实现简洁，且在很多问题上收敛速度接近牛顿法。核心代码如下：

```matlab
function result = secant_method(fun, x0, x1, tol, max_iter)
f0 = fun(x0);
f1 = fun(x1);
for iter = 1:max_iter
    if abs(f1 - f0) < 1e-12
        error('割线法分母过小。');
    end
    x2 = x1 - f1 * (x1 - x0) / (f1 - f0);
    f2 = fun(x2);
    if abs(x2 - x1) < tol || abs(f2) < tol
        result.root = x2;
        result.iterations = iter;
        result.value = f2;
        return;
    end
    x0 = x1;
    f0 = f1;
    x1 = x2;
    f1 = f2;
end
result.root = x1;
result.iterations = max_iter;
result.value = f1;
end
```

## 综合比较与结论

　　本文围绕 NASA 电池老化数据完成了插值、积分、拟合和求根四类数值实验，并形成了较完整的工程数据分析流程。与单纯使用教材中的标准函数不同，本实验的分析对象是真实测量数据，因此每一步都不仅是“套用算法”，还包含了对数据物理意义、模型适用范围和数值稳定性的判断。

### 不同方法的横向比较

　　首先，在数据预处理层面，最重要的结论不是某个具体算法更优，而是“先分段再分析”这一策略本身就是必要的。NASA 的 `discharge` 数据并不完全等同于纯放电过程，若不剔除静置与恢复尾段，则后续插值会把非主放电影响一并纳入，积分结果会偏离真实有效放电量，截止电压时刻的求解也会失去明确物理意义。因此，本实验认为预处理质量直接决定了后续数值方法比较是否成立。

　　其次，在插值重建问题中，不同方法体现出明显的任务依赖性。Lagrange 和 Newton 属于全局插值方法，在当前主放电电压曲线较光滑、节点数量适中的前提下，取得了较好的电压重建效果；但对于温度曲线，局部结构更复杂、局部波动更明显，三次样条与分段线性方法表现更稳健。这说明插值方法不能脱离数据特征孤立评价，全局方法并不总优于局部方法，局部方法也不必然精度较低。

　　再次，在数值积分问题中，理论阶次与实际误差之间并不是简单一一对应关系。复合 Simpson 公式与 Romberg 积分在理论上误差阶更高，但在本实验中，复合梯形公式在部分划分数下同样取得了极高精度。这一现象说明，对于离散实验数据，积分方法的效果同时受到节点分布、数据平滑性和预处理方式影响。换句话说，高阶方法更像是“潜力更高”，而不意味着在每个实际数据集上都无条件优于低阶方法。

　　在容量衰减拟合问题中，模型比较更加凸显了“拟合”和“预测”之间的区别。三次多项式在训练集上具有最小误差，但在测试集上并未保持优势；指数模型虽然训练误差略高，却在测试集上最优，并给出了与真实 EOL 循环最接近的预测值。新增的对数、倒数和幂律模型虽然没有成为最佳模型，但它们使比较更加完整，也进一步证明：若研究目标是寿命外推，就不能只依据样本内误差来选择模型，而必须引入测试误差与阈值预测效果共同判断。

　　最后，在求根问题中，三种算法的特点十分典型。二分法稳定、可靠，适合作为基准算法；牛顿法在初值合适且导数信息可得时，收敛速度最快；割线法不需要显式导数，在效率和实现复杂度之间具有较好平衡。对于本实验中的截止电压和 EOL 循环求解，牛顿法和割线法效率明显更高，但二分法提供了重要的稳健性保障。

### 结论归纳

　　综合全文实验结果，可以将本文结论概括为以下几点：

1. 对真实工程数据进行数值分析时，数据预处理与物理背景判断与算法本身同等重要。
2. 插值问题中不存在绝对最优方法，方法优劣取决于目标曲线的平滑性、局部波动特征和节点分布。
3. 数值积分方法的实际表现不仅由理论误差阶决定，也受到真实采样数据结构影响。
4. 在寿命预测任务中，模型外推能力比训练集拟合精度更值得关注，指数模型在本文数据上最适合用于 EOL 预测。
5. 求根方法的选择应综合考虑收敛速度、对导数的依赖程度以及初值或区间条件的可获得性。

　　总的来说，本实验说明了数值计算方法在真实工程问题中的应用不是对若干公式的机械堆砌，而是一个“数据理解—模型建立—算法选择—误差比较—结果解释”的完整过程。后续工作还可以从三个方向继续扩展：一是对多块电池进行横向比较，研究不同工况下模型适用性；二是引入更复杂的经验退化模型或分段模型，提高寿命预测精度；三是对算法误差、数据噪声和参数敏感性做更细致分析，从而获得更深入的工程结论。

## 心得体会

　　通过完成这次数值计算方法课程大作业，我对课堂上学习的各类方法有了比平时作业更完整、更具体的认识。以往在课内练习中，很多算法面对的都是构造良好的函数和标准题型，目标往往是验证公式、比较收敛阶或者完成程序实现。而在这次实验中，我第一次比较系统地把插值、积分、拟合、线性方程组求解和非线性求根方法串联到同一个真实数据问题中，体会到这些方法之间并不是孤立存在的，而是常常在一个完整分析流程中彼此衔接。

　　在方法理解上，我最大的收获是认识到“理论上更高级的方法”不一定在所有数据上都更好。比如在积分部分，梯形公式这种看起来较简单的方法，在经过合理分段和节点选取后也能得到非常高的精度；在拟合部分，训练误差最小的模型并不一定最适合做寿命预测。这让我更加理解了数值计算方法课程中反复强调的一个核心思想：算法评价不能只看理论公式，还必须结合具体问题、数据特征和实际目标。

　　在工程意识上，这次作业也让我体会到数据预处理的重要性。最开始如果直接把 `discharge` 数据当成完整纯放电过程来处理，后续很多分析虽然“能算出结果”，但物理意义并不严谨。后来改为先提取主放电区间，再做插值、积分和求根，整个实验的逻辑才真正顺畅起来。这让我意识到，在真实问题中，前处理和问题定义往往比单纯编写算法更关键。

　　从学习方法上看，这门课程让我逐渐形成了“先理解数学原理，再关注算法实现，最后回到结果解释”的思考方式。过去我更容易把 MATLAB 代码当成计算工具，而这次实验让我更清楚地看到代码背后对应的数学结构，例如最小二乘拟合背后是法方程和线性方程组，三次样条背后也是三对角系统，牛顿法和割线法的差别则直接体现在迭代公式和收敛条件上。这种从公式、算法到程序的对应关系，是我在本课程中最有价值的收获之一。

　　总体来说，这次数值计算方法课程的学习和大作业实践，让我不仅掌握了多种常用数值算法的基本原理和实现方法，也学会了如何在一个真实问题中组织这些方法、比较它们的优缺点，并对结果做出更有依据的解释。这种能力对后续做控制、优化、数据分析乃至更复杂的工程建模工作都有很大的帮助。

## 参考文献

[1] NASA Ames Prognostics Center of Excellence. *Li-ion Battery Aging Datasets*[DB/OL]. (2026-05-05)[2026-05-05]. https://data.nasa.gov/dataset/li-ion-battery-aging-datasets.  
[2] NASA DASHlink. *Battery Data Set*[DB/OL]. (2026-05-05)[2026-05-05]. https://c3.nasa.gov/dashlink/resources/133/.  
[3] 徐祖华. *数值计算方法课程讲义*[Z]. 浙江大学.  
[4] 相关教材编写组. *数值计算方法*[M]. 北京: 高等教育出版社.  

## 附录

### 附录 A：补充图像

　　附录中的图片用于补充正文分析，不再单独编号；正文中的关键图表已经按章节统一编号。

- 电压单方法对比：
  - ![Lagrange 电压](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_lagrange_vs_original.png)
  - ![Newton 电压](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_newton_vs_original.png)
  - ![分段线性电压](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_piecewiselinear_vs_original.png)
  - ![三次样条电压](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/voltage_cubicspline_vs_original.png)

- 温度单方法对比：
  - ![Lagrange 温度](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_lagrange_vs_original.png)
  - ![Newton 温度](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_newton_vs_original.png)
  - ![分段线性温度](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_piecewiselinear_vs_original.png)
  - ![三次样条温度](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/temperature_cubicspline_vs_original.png)

- 拟合单模型对比：
  - ![一次多项式拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_poly1_vs_original.png)
  - ![二次多项式拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_poly2_vs_original.png)
  - ![三次多项式拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_poly3_vs_original.png)
  - ![指数拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_exponential_vs_original.png)
  - ![对数拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_logarithmic_vs_original.png)
  - ![倒数拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_reciprocal_vs_original.png)
  - ![幂律拟合](/Users/linzelai/数值计算方法/nasa_battery_project/outputs/figures/capacity_fit_powerlaw_vs_original.png)

### 附录 B：关键数据表与脚本目录

　　为避免正文篇幅过长，完整数据表和全部源码文件路径统一列于本附录中，便于交叉查阅。

- 插值误差表：`nasa_battery_project/outputs/tables/interpolation_metrics.csv`
- 积分误差表：`nasa_battery_project/outputs/tables/integration_metrics.csv`
- 拟合误差表：`nasa_battery_project/outputs/tables/fit_metrics.csv`
- 求根结果表：`nasa_battery_project/outputs/tables/root_finding_metrics.csv`
- 项目主脚本：`nasa_battery_project/run_nasa_battery_project.m`
- 主要源码目录：`nasa_battery_project/src`
