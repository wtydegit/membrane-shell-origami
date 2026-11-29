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

% ------------------------------ 计算7个样本的扭矩、拟合参数及准确R² ------------------------------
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

% 1.6mm（第3列）
torque16 = (A(:,3)-A(1,3))*L*5;
model16 = fitlm(sita_original, torque16);
pp16 = [model16.Coefficients.Estimate(2), model16.Coefficients.Estimate(1)];
R2_16 = model16.Rsquared.Ordinary;

% 1.4mm（第4列）
torque14 = (A(:,4)-A(1,4))*L*5;
model14 = fitlm(sita_original, torque14);
pp14 = [model14.Coefficients.Estimate(2), model14.Coefficients.Estimate(1)];
R2_14 = model14.Rsquared.Ordinary;

% 1.2mm（第5列）
torque12 = (A(:,5)-A(1,5))*L*5;
model12 = fitlm(sita_original, torque12);
pp12 = [model12.Coefficients.Estimate(2), model12.Coefficients.Estimate(1)];
R2_12 = model12.Rsquared.Ordinary;

% 1.0mm（第6列）
torque10 = (A(:,6)-A(1,6))*L*5;
model10 = fitlm(sita_original, torque10);
pp10 = [model10.Coefficients.Estimate(2), model10.Coefficients.Estimate(1)];
R2_10 = model10.Rsquared.Ordinary;

% 0.8mm（第7列）
torque08 = (A(:,7)-A(1,7))*L*5;
model08 = fitlm(sita_original, torque08);
pp08 = [model08.Coefficients.Estimate(2), model08.Coefficients.Estimate(1)];
R2_08 = model08.Rsquared.Ordinary;

% 收集所有R²，计算最小值（此时R²一定在[0,1]内）
R2_list = [R2_20, R2_18, R2_16, R2_14, R2_12, R2_10, R2_08];
min_R2 = min(R2_list);

% 计算所有样本扭矩的全局最大值（解决text函数长度不匹配问题）
all_torque = [torque20; torque18; torque16; torque14; torque12; torque10; torque08];
global_max_torque = max(all_torque(:)); % 标量，确保text函数正常运行

% ------------------------------ 绘制散点图与拟合曲线 ------------------------------
% 散点图（颜色与原代码一致，对应7个厚度）
scatter(sita_original, torque20, 5, [59, 232, 176]/255, 'filled', 'LineWidth', 0.5); hold on; % 2.0mm
scatter(sita_original, torque18, 5, [26, 175, 208]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.8mm
scatter(sita_original, torque16, 5, [106, 103, 206]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.6mm
scatter(sita_original, torque14, 5, [255, 185, 0]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.4mm
scatter(sita_original, torque12, 5, [252, 99, 107]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.2mm
scatter(sita_original, torque10, 5, [139, 69, 19]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.0mm
scatter(sita_original, torque08, 5, [34, 139, 34]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.8mm

% 拟合曲线（黑色虚线）
val20 = polyval(pp20, sita_plot); val18 = polyval(pp18, sita_plot);
val16 = polyval(pp16, sita_plot); val14 = polyval(pp14, sita_plot);
val12 = polyval(pp12, sita_plot); val10 = polyval(pp10, sita_plot); val08 = polyval(pp08, sita_plot);
plot(sita_plot, val20, 'k--', sita_plot, val18, 'k--', sita_plot, val16, 'k--', ...
     sita_plot, val14, 'k--', sita_plot, val12, 'k--', sita_plot, val10, 'k--', ...
     sita_plot, val08, 'k--', 'LineWidth', 0.8); hold on;

% ------------------------------ 图2格式设置（含标题、最小R²标注） ------------------------------
% 1. 添加标题（论文规范字体）
title('不同折痕宽度的扭矩与弯曲角关系', 'FontName', '宋体', 'FontSize', 16);

% 2. 标注最小R²（左上角，避免与图例重叠）
text(128, global_max_torque*0.9, ...
     ['R^2 > ', num2str(min_R2, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');

% 3. 图例（移至右下角，避免冲突）
set(gca, 'FontSize', 10);
legend('2.0mm','1.8mm','1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
hLegend = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend)
    hLegend.ItemTokenSize = [18, 5];
end
legend('boxoff');

% 坐标轴设置
xlabel("弯曲角 \beta (\circ)", 'FontName', '宋体');
ylabel('扭矩 M (N·mm)', 'FontName', '宋体');
xlim([127, 170]); ylim([0, global_max_torque*1.1]); % y轴自适应
box on;

% ============================= 图3：刚度K与1/x、1/x²对比图 =============================
figure(3); 
set(gcf, 'unit', 'centimeters', 'position', [3 5 24 10]);
set(gcf, 'color', 'w');

% 基础数据定义
thickness = [2.0, 1.8, 1.6, 1.4, 1.2, 1.0, 0.8];
x1 = 1 ./ thickness;    % 1/x（mm^-1）
x2 = 1 ./ (thickness.^2);% 1/x²（mm^-2）
K = [pp20(1), pp18(1), pp16(1), pp14(1), pp12(1), pp10(1), pp08(1)]; % 7个样本刚度（斜率）
colors = [59,232,176; 26,175,208; 106,103,206; 255,185,0; 252,99,107; 139,69,19; 34,139,34]/255;

% ------------------------------ 子图1：K vs 1/x（厚度倒数） ------------------------------
subplot(1, 2, 1);
% 绘制散点图
for i = 1:7
    scatter(x1(i), K(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end
% 线性拟合与拟合线
[PP1, S1] = polyfit(x1, K, 1);
KK1 = polyval(PP1, x1);
plot(x1, KK1, 'k--', 'LineWidth', 1.5); hold on;
% 拟合优度计算（fitlm确保R²准确）
lm1 = fitlm(x1, K);
R2_1 = lm1.Rsquared.Ordinary;

% 子图1格式设置（标题+左上角R²）
title('刚度与折痕宽度关系', 'FontName', '宋体', 'FontSize', 16);
set(gca, 'FontSize', 12);
legend('2.0mm','1.8mm','1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
hLegend1 = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend1)
    hLegend1.ItemTokenSize = [18,5];
end
legend('boxoff');
% 左上角R²标注
text(min(x1)*1.05, max(K)*0.95, ['R^2: ', num2str(R2_1, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('$\frac{1}{x}$ (mm$^{-1}$)', 'Interpreter', 'latex', 'FontName', 'Times New Roman');
ylabel('K (N·mm/\circ)', 'FontName', 'Times New Roman');
box on;

% ------------------------------ 子图2：K vs 1/x²（厚度平方倒数） ------------------------------
subplot(1, 2, 2);
% 绘制散点图
for i = 1:7
    scatter(x2(i), K(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end
% 线性拟合与拟合线
[PP2, S2] = polyfit(x2, K, 1);
KK2 = polyval(PP2, x2);
plot(x2, KK2, 'k--', 'LineWidth', 1.5); hold on;
% 拟合优度计算（fitlm确保R²准确）
lm2 = fitlm(x2, K);
R2_2 = lm2.Rsquared.Ordinary;

% 子图2格式设置（标题+左上角R²）
title('Stiffness K vs. 1/x^2', 'FontName', 'Times New Roman', 'FontSize', 16);
set(gca, 'FontSize', 12);
legend('2.0mm','1.8mm','1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
hLegend2 = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend2)
    hLegend2.ItemTokenSize = [18,5];
end
legend('boxoff');
% 左上角R²标注
text(min(x2)*1.05, max(K)*0.95, ['R^2: ', num2str(R2_2, 4)], ...
     'FontName', 'Times New Roman', 'FontSize', 12, 'FontWeight', 'bold');
xlabel('$\frac{1}{x^2}$ (mm$^{-2}$)', 'Interpreter', 'latex', 'FontName', 'Times New Roman');
ylabel('Stiffness K (N·mm/\circ)', 'FontName', 'Times New Roman');
box on;

% ============================= 定量输出拟合统计结果（命令行） =============================
disp('='*70);
disp('图2（扭矩-二面角）各曲线的R²值（范围[0,1]，准确可靠）：');
disp(['2.0mm: ', num2str(R2_20, 6), ' | 1.8mm: ', num2str(R2_18, 6), ' | 1.6mm: ', num2str(R2_16, 6)]);
disp(['1.4mm: ', num2str(R2_14, 6), ' | 1.2mm: ', num2str(R2_12, 6), ' | 1.0mm: ', num2str(R2_10, 6)]);
disp(['0.8mm: ', num2str(R2_08, 6)]);
disp(['7条曲线的最小R²: ', num2str(min_R2, 6)]);
disp('='*70);
disp('图3 拟合统计结果（R²范围[0,1]）：');
disp('K与1/x（厚度倒数）：');
disp(['R-squared: ', num2str(R2_1, 6), ' | MSE: ', num2str(lm1.MSE, 6), ' | RMSE: ', num2str(sqrt(lm1.MSE), 6)]);
disp('K与1/x²（厚度平方倒数）：');
disp(['R-squared: ', num2str(R2_2, 6), ' | MSE: ', num2str(lm2.MSE, 6), ' | RMSE: ', num2str(sqrt(lm2.MSE), 6)]);
disp('='*70);