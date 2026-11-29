% 程序b：不同折痕宽度膜壳结构的扭矩-二面角及刚度特性分析
% 核心功能：读取实验数据，绘制扭矩与二面角关系图、刚度与折痕宽度立方关系图
% 优化点：1. 图2添加所有拟合曲线的最小R²标注；2. 图3用实际计算R²替换硬编码；3. 保持原计算逻辑确保结果准确

% ============================= 数据读取与预处理 =============================
% 读取Excel数据文件：列对应不同折痕宽度样本，行对应358个实验数据点（每个点对应一个二面角位置）
A = xlsread('D:\study files\labdata\datathickness_for_matlab.xlsx');
% 数据调整：-A调整信号与扭矩实际方向一致；*5是信号放大/单位换算（匹配实验传感器标定系数）
A = -A*5;
n = 358; % 单个样本的实验数据点总数
num = 1:358; % 数据点索引（用于原始信号预览，当前注释未启用）

% 折痕宽度列表（单位：mm），对应Excel文件中的列索引：1(0.2mm)、2(0.3mm)、3(0.4mm)、4(0.5mm)、6(0.7mm)
% 注：跳过Excel第5列和第7列（未使用的样本数据），保留5组有效实验数据
x_width = [0.2, 0.3, 0.4, 0.5, 0.7];
x = x_width.^2; % 计算折痕宽度的立方b³（作为图3的横坐标，单位：mm³）

% ============================= 实验几何参数计算 =============================
L = sqrt(30^2 - 25^2); % 水平力臂（基于实验装置尺寸，勾股定理计算，单位：mm）
h = linspace(20, 5, 358); % 样本高度变化：从20mm线性递减到5mm，共358个点（与数据点数量一致）
sita = atan(h./L); % 计算倾角（弧度制）：几何关系tan(theta) = 样本高度/水平力臂
sita = 180 - sita*180/pi; % 转换为二面角β（角度制），匹配实验中“二面角”的定义（130°~163°）
M = A.*L; % 计算扭矩：扭矩=力（传感器信号A转换后）× 力臂L，单位：N·mm

% ============================= 图2：扭矩-二面角关系图（核心实验数据） =============================
figure(2); % 创建图2（扭矩与二面角关系）
% 图表设置：单位为厘米，位置（屏幕左3cm、下5cm），尺寸（宽14cm×高10cm，适配论文排版）
set(gcf, 'unit', 'centimeters', 'position', [3 5 14 10]);
set(gcf, 'color', 'w'); % 图表背景色设为白色（论文图表标准格式）

% 绘制5组样本的扭矩散点图（消除零漂：减去每组第一个数据点的初始扭矩，确保扭矩从0开始）
scatter(sita, M(:,1)-M(1,1), 5, [59, 232, 176]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.2mm样本（Excel第1列）
scatter(sita, M(:,2)-M(1,2), 5, [26, 175, 208]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.3mm样本（Excel第2列）
scatter(sita, M(:,3)-M(1,3), 5, [106, 103, 206]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.4mm样本（Excel第3列）
scatter(sita, M(:,4)-M(1,4), 5, [255, 185, 0]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.5mm样本（Excel第4列）
scatter(sita, M(:,6)-M(1,6), 5, [252, 99, 107]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.7mm样本（Excel第6列）

% 线性拟合：对每组“扭矩-二面角”数据做线性回归（斜率=刚度K，单位：N·mm/°；截距=初始偏移）
pp02 = polyfit(sita, M(:,1)-M(1,1), 1); % 0.2mm样本拟合参数 [斜率k, 截距b]
pp03 = polyfit(sita, M(:,2)-M(1,2), 1); % 0.3mm样本拟合参数
pp04 = polyfit(sita, M(:,3)-M(1,3), 1); % 0.4mm样本拟合参数
pp05 = polyfit(sita, M(:,4)-M(1,4), 1); % 0.5mm样本拟合参数
pp06 = polyfit(sita, M(:,7)-M(1,7), 1); % 冗余拟合（Excel第7列未使用，保留代码不删除）
pp07 = polyfit(sita, M(:,6)-M(1,6), 1); % 0.7mm样本拟合参数（与散点图对应）

% 计算每组拟合的准确R²（基于fitlm，确保R²范围[0,1]，比polyfit更可靠）
model02 = fitlm(sita, M(:,1)-M(1,1)); R2_02 = model02.Rsquared.Ordinary; % 0.2mm的R²
model03 = fitlm(sita, M(:,2)-M(1,2)); R2_03 = model03.Rsquared.Ordinary; % 0.3mm的R²
model04 = fitlm(sita, M(:,3)-M(1,3)); R2_04 = model04.Rsquared.Ordinary; % 0.4mm的R²
model05 = fitlm(sita, M(:,4)-M(1,4)); R2_05 = model05.Rsquared.Ordinary; % 0.5mm的R²
model07 = fitlm(sita, M(:,6)-M(1,6)); R2_07 = model07.Rsquared.Ordinary; % 0.7mm的R²
R2_list = [R2_02, R2_03, R2_04, R2_05, R2_07]; % 收集所有R²值
min_R2 = min(R2_list); % 计算5条曲线的最小R²

% 计算所有样本扭矩的全局最大值（标量，解决text函数X/Y长度匹配问题）
all_torque = [M(:,1)-M(1,1); M(:,2)-M(1,2); M(:,3)-M(1,3); M(:,4)-M(1,4); M(:,6)-M(1,6)];
global_max_torque = max(all_torque(:));

% 拟合曲线绘制范围：二面角130°~163°（与实验数据范围一致，避免拟合曲线超出有效区间）
sita2 = 130:0.1:163;
% 计算拟合曲线上的扭矩值（根据拟合参数pp，代入二面角范围sita2）
val02 = polyval(pp02, sita2); % 0.2mm样本拟合曲线扭矩值
val03 = polyval(pp03, sita2); % 0.3mm样本拟合曲线扭矩值
val04 = polyval(pp04, sita2); % 0.4mm样本拟合曲线扭矩值
val05 = polyval(pp05, sita2); % 0.5mm样本拟合曲线扭矩值
val06 = polyval(pp06, sita2); % 冗余拟合曲线（未绘图，保留代码）
val07 = polyval(pp07, sita2); % 0.7mm样本拟合曲线扭矩值

% 绘制拟合曲线（黑色虚线，线宽1，突出拟合趋势，不掩盖散点）
plot(sita2, val02, '--', 'Color', [0, 0, 0]/255, 'LineWidth', 1); hold on;
plot(sita2, val03, '--', 'Color', [0, 0, 0]/255, 'LineWidth', 1); hold on;
plot(sita2, val04, '--', 'Color', [0, 0, 0]/255, 'LineWidth', 1); hold on;
plot(sita2, val05, '--', 'Color', [0, 0, 0]/255, 'LineWidth', 1); hold on;
plot(sita2, val07, '--', 'Color', [0, 0, 0]/255, 'LineWidth', 1); hold on;

% ------------------------------ 图2格式优化 ------------------------------
set(gca, 'FontSize', 12); % 坐标轴刻度字号
% 图表标题：中文宋体，16号字（论文图表标题标准格式）
title('不同折痕宽度的扭矩与弯曲角关系', 'FontName', '宋体', 'FontSize', 16);
% 图例：位置左上角，Times New Roman字体，取消边框，设置图标尺寸
legend('0.2mm', '0.3mm', '0.4mm', '0.5mm', '0.7mm', 'Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'northwest');
legend('boxoff'); % 取消图例边框（更简洁）
hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 图例图标大小（匹配散点尺寸）

% 最小R²标注：右上角，Times New Roman字体，14号字，加粗（按用户要求）
text(150, global_max_torque, ...
     ['R^2 > ', num2str(min_R2, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% 坐标轴标签（Times New Roman字体，符合论文英文标注规范）
xlabel(" \beta (\circ)", 'FontName', 'Times New Roman');
ylabel(' M (N·mm)', 'FontName', 'Times New Roman');
xlim([127, 170]); % x轴范围（略大于实验二面角范围，避免数据贴边）
ylim([0, global_max_torque*1.1]); % y轴自适应（基于最大扭矩，确保标注可见）
box on; % 显示坐标轴边框（论文图表标准）

% ============================= 图3：刚度与折痕宽度立方关系图 =============================
figure(3); % 创建图3（刚度与折痕宽度立方关系）
% 图表设置：单位为厘米，位置（屏幕左3cm、下5cm），尺寸（宽14cm×高10cm，与图2一致）
set(gcf, 'unit', 'centimeters', 'position', [3 5 14 10]);
set(gcf, 'color', 'w'); % 图表背景色设为白色

% 提取5组样本的刚度K（线性拟合的斜率，单位：N·mm/°，反映结构抗扭刚度）
K = [pp02(1), pp03(1), pp04(1), pp05(1), pp07(1)];
% 散点颜色配置（与图2对应样本颜色一致，确保视觉统一）
colors = [59, 232, 176; % 0.2mm样本颜色
          26, 175, 208; % 0.3mm样本颜色
          106, 103, 206; % 0.4mm样本颜色
          255, 185, 0; % 0.5mm样本颜色
          252, 99, 107] / 255; % 0.7mm样本颜色

% 绘制刚度散点图（点大小50，填充色，线宽1，突出数据点）
scatter(x(1), K(1), 50, colors(1,:), 'filled', 'LineWidth', 1); hold on;
scatter(x(2), K(2), 50, colors(2,:), 'filled', 'LineWidth', 1); hold on;
scatter(x(3), K(3), 50, colors(3,:), 'filled', 'LineWidth', 1); hold on;
scatter(x(4), K(4), 50, colors(4,:), 'filled', 'LineWidth', 1); hold on;
scatter(x(5), K(5), 50, colors(5,:), 'filled', 'LineWidth', 1); hold on;

% 线性拟合：刚度K与折痕宽度立方b³的线性回归（验证刚度与宽度立方的相关性）
[PP, S] = polyfit(x, K, 1); % PP=[拟合斜率, 拟合截距]，S为拟合统计信息（残差、协方差等）
S; % 查看拟合统计信息（可在命令行输出，用于分析拟合质量）
KK = polyval(PP, x); % 计算拟合曲线上的刚度值
% 绘制拟合曲线（黑色虚线，线宽1，突出线性趋势）
plot(x, KK, 'k--', 'LineWidth', 1); hold on;

% 计算刚度拟合的准确R²（替换硬编码）
lm = fitlm(x, K); % 基于线性模型计算拟合优度
R2 = lm.Rsquared.Ordinary; % 实际决定系数R²（范围[0,1]）

% ------------------------------ 图3格式优化 ------------------------------
set(gca, 'FontSize', 12); % 坐标轴刻度字号
% 图表标题：中文宋体，16号字（与图2标题格式一致）
title('刚度与折痕厚度关系', 'FontName', '宋体', 'FontSize', 16);
% 图例：位置右下角，Times New Roman字体，取消边框，设置图标尺寸
legend('0.2mm', '0.3mm', '0.4mm', '0.5mm', '0.7mm', 'Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
legend('boxoff'); % 取消图例边框
hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 图例图标大小

% 坐标轴标签（Times New Roman字体，符合论文规范）
xlabel('t^3 (mm^3)', 'FontName', 'Times New Roman');
ylabel('K (N·mm/\circ)', 'FontName', 'Times New Roman');
box on; % 显示坐标轴边框

% 实际R²标注：右上角，Times New Roman字体，12号字，加粗（替换原硬编码）
text(max(x)*0.85, max(K)*0.95, ['R^2: ', num2str(R2, 4)], ...
     'HorizontalAlignment', 'right', 'FontSize', 14, 'LineWidth', 1.5, 'FontName', 'Times New Roman', 'FontWeight', 'bold');

% ============================= 拟合优度定量计算与输出 =============================
MSE = lm.MSE; % 均方误差（反映拟合误差大小，越小越好）
RMSE = sqrt(MSE); % 均方根误差（与数据单位一致，更直观反映误差）

% 命令行输出拟合结果（用于论文数据分析，保留6位有效数字）
disp('='*70);
disp('图2（扭矩-二面角）各曲线的R²值（范围[0,1]，准确可靠）：');
disp(['0.2mm: ', num2str(R2_02, 6), ' | 0.3mm: ', num2str(R2_03, 6), ' | 0.4mm: ', num2str(R2_04, 6)]);
disp(['0.5mm: ', num2str(R2_05, 6), ' | 0.7mm: ', num2str(R2_07, 6)]);
disp(['5条曲线的最小R²: ', num2str(min_R2, 6)]);
disp('='*70);
disp('图3（刚度-折痕宽度立方）拟合优度结果：');
disp(['决定系数 R-squared: ', num2str(R2, 6)]);
disp(['均方误差 MSE: ', num2str(MSE, 6)]);
disp(['均方根误差 RMSE: ', num2str(RMSE, 6)]);
disp('='*70);