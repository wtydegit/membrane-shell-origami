%1124版本-目前最终版
% ============================= 数据读取与预处理 =============================
% 读取合并后的Excel数据
A = xlsread('D:\study files\labdata\data_length_1124_for_matlab.xlsx');
A = -A; % 调整原始信号与扭矩方向一致

num = 1:357; % 数据点索引
sita_original = atan(linspace(20, 5, 357)./sqrt(30^2-25^2)); % 原始357个二面角（弧度制）
sita_original = 180 - sita_original*180/pi; % 转换为角度制（保留原始数据用于拟合）

% ============================= 实验几何参数计算 =============================
L = sqrt(30^2 - 25^2); % 水平力臂（mm）
h = linspace(20, 5, 357); % 样本高度变化
sita_plot = 130:0.1:163; % 拟合曲线绘制用的二面角范围（避免覆盖原始数据）

% ============================= 图2：扭矩-二面角关系图（核心实验数据） =============================
figure(2); 
set(gcf, 'unit', 'centimeters', 'position', [3 5 14 10]); % 加宽窗口适配标题和标注
set(gcf, 'color', 'w');

% ------------------------------ 计算5个样本的扭矩、拟合参数及准确R² ------------------------------
% 2.0mm（第1列）
torque20 = (A(:,1)-A(1,1))*L*5;
model20 = fitlm(sita_original, torque20); % 线性拟合模型
pp20 = [model20.Coefficients.Estimate(2), model20.Coefficients.Estimate(1)]; % [斜率k, 截距b]
R2_20 = model20.Rsquared.Ordinary; % 准确R²（范围[0,1]）

% 1.8mm（第2列）
torque18 = (A(:,2)-A(1,2))*L*5;
model18 = fitlm(sita_original, torque18);
pp18 = [model18.Coefficients.Estimate(2), model18.Coefficients.Estimate(1)];
R2_18 = model18.Rsquared.Ordinary;

% 1.4mm（第4列）- 跳过1.6mm（原第3列）
torque14 = (A(:,4)-A(1,4))*L*5;
model14 = fitlm(sita_original, torque14);
pp14 = [model14.Coefficients.Estimate(2), model14.Coefficients.Estimate(1)];
R2_14 = model14.Rsquared.Ordinary;

% 1.0mm（第6列）- 跳过1.2mm（原第5列）
torque10 = (A(:,6)-A(1,6))*L*5;
model10 = fitlm(sita_original, torque10);
pp10 = [model10.Coefficients.Estimate(2), model10.Coefficients.Estimate(1)];
R2_10 = model10.Rsquared.Ordinary;

% 0.8mm（第7列）
torque08 = (A(:,7)-A(1,7))*L*5;
model08 = fitlm(sita_original, torque08);
pp08 = [model08.Coefficients.Estimate(2), model08.Coefficients.Estimate(1)];
R2_08 = model08.Rsquared.Ordinary;

% 收集所有R²，计算最小值（保留5组）
R2_list = [R2_20, R2_18, R2_14, R2_10, R2_08];
min_R2 = min(R2_list);

% 计算所有样本扭矩的全局最大值（解决text函数长度不匹配问题）
all_torque = [torque20; torque18; torque14; torque10; torque08];
global_max_torque = max(all_torque(:)); % 标量，确保text函数正常运行

% ------------------------------ 绘制散点图与拟合曲线（保存句柄用于图例） ------------------------------
% 散点图（保存每个散点的句柄h_scatter，共5个）
h_scatter(1) = scatter(sita_original, torque20, 5, [59, 232, 176]/255, 'filled', 'LineWidth', 0.5); hold on; % 2.0mm
h_scatter(2) = scatter(sita_original, torque18, 5, [26, 175, 208]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.8mm
h_scatter(3) = scatter(sita_original, torque14, 5, [255, 185, 0]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.4mm
h_scatter(4) = scatter(sita_original, torque10, 5, [139, 69, 19]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.0mm
h_scatter(5) = scatter(sita_original, torque08, 5, [34, 139, 34]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.8mm

% 拟合曲线（分开绘制，保存最后一条拟合线的句柄h_fit，用于图例）
val20 = polyval(pp20, sita_plot); val18 = polyval(pp18, sita_plot);
val14 = polyval(pp14, sita_plot); val10 = polyval(pp10, sita_plot); val08 = polyval(pp08, sita_plot);

plot(sita_plot, val20, 'k--', 'LineWidth', 0.8); hold on;
plot(sita_plot, val18, 'k--', 'LineWidth', 0.8); hold on;
plot(sita_plot, val14, 'k--', 'LineWidth', 0.8); hold on;
plot(sita_plot, val10, 'k--', 'LineWidth', 0.8); hold on;
h_fit = plot(sita_plot, val08, 'k--', 'LineWidth', 0.8); hold on; % 保存拟合线句柄

% ------------------------------ 图2格式设置 ------------------------------
% 1. 添加标题（论文规范字体）
title('不同折痕宽度的扭矩与弯曲角关系', 'FontName', '宋体', 'FontSize', 16);

% 2. 标注最小R²（左上角，避免与图例重叠）
text(145, global_max_torque*0.95, ...
     ['R^2 > ', num2str(min_R2, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% 3. 图例（传入[散点句柄+拟合线句柄]，确保Linear fit对应虚线）
set(gca, 'FontSize', 12);
legend([h_scatter, h_fit], '2.0mm','1.8mm','1.4mm','1.0mm','0.8mm','Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'northwest');
hLegend = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend)
    hLegend.ItemTokenSize = [18, 5];
end
legend('boxoff');

% 坐标轴设置
xlabel("\beta (\circ)", 'FontName', 'Times New Roman');
ylabel('M (N·mm)', 'FontName', 'Times New Roman');
xlim([127, 170]); ylim([0, global_max_torque*1.1]); % y轴自适应
box on;

% ============================= 图3：刚度K与1/x（厚度倒数）关系图（仅保留单张子图） =============================
figure(3); 
set(gcf, 'unit', 'centimeters', 'position', [3 5 14 10]); % 大小与图2一致（14×10cm）
set(gcf, 'color', 'w');

% 基础数据定义（保留5组）
thickness = [2.0, 1.8, 1.4, 1.0, 0.8];
x1 = 1 ./ thickness;    % 1/x（mm^-1）
K = [pp20(1), pp18(1), pp14(1), pp10(1), pp08(1)]; % 5个样本刚度（斜率）
colors = [59,232,176; 26,175,208; 255,185,0; 139,69,19; 34,139,34]/255; % 对应5组颜色

% ------------------------------ 绘制散点图与拟合曲线 ------------------------------
% 绘制散点图（保存散点句柄h_scatter1）
for i = 1:5
    h_scatter1(i) = scatter(x1(i), K(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end
% 线性拟合与拟合线（保存拟合线句柄h_fit1）
[PP1, S1] = polyfit(x1, K, 1);
KK1 = polyval(PP1, x1);
h_fit1 = plot(x1, KK1, 'k--', 'LineWidth', 1.5); hold on;
% 拟合优度计算（fitlm确保R²准确）
lm1 = fitlm(x1, K);
R2_1 = lm1.Rsquared.Ordinary;

% ------------------------------ 图3格式设置（与图2风格统一） ------------------------------
title('刚度与折痕宽度关系', 'FontName', '宋体', 'FontSize', 16); % 标题优化更清晰
set(gca, 'FontSize', 12);
legend([h_scatter1, h_fit1], '2.0mm','1.8mm','1.4mm','1.0mm','0.8mm','Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
hLegend1 = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend1)
    hLegend1.ItemTokenSize = [18,5];
end
legend('boxoff');

% 左上角R²标注
text(min(x1)*1.05, max(K)*0.95, ['R^2: ', num2str(R2_1, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% 坐标轴设置（保持原参数不变）
xlabel('$\frac{1}{d}$ (mm$^{-1}$)', 'Interpreter', 'latex', 'FontName', 'Times New Roman');
ylabel('K (N·mm/\circ)', 'FontName', 'Times New Roman');
box on;

% ============================= 定量输出拟合统计结果（命令行） =============================
disp('='*70);
disp('图2（扭矩-二面角）各曲线的R²值（范围[0,1]，准确可靠）：');
disp(['2.0mm: ', num2str(R2_20, 6), ' | 1.8mm: ', num2str(R2_18, 6), ' | 1.4mm: ', num2str(R2_14, 6)]);
disp(['1.0mm: ', num2str(R2_10, 6), ' | 0.8mm: ', num2str(R2_08, 6)]);
disp(['5条曲线的最小R²: ', num2str(min_R2, 6)]);
disp('='*70);
disp('图3（刚度与折痕宽度倒数）拟合统计结果：');
disp(['R-squared: ', num2str(R2_1, 6), ' | MSE: ', num2str(lm1.MSE, 6), ' | RMSE: ', num2str(sqrt(lm1.MSE), 6)]);
disp('='*70);