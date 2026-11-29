% ============================= 数据读取与预处理 =============================
% 读取两组Excel实验数据（扭矩相关原始数据）
A = xlsread('D:\study files\labdata\data2_for_matlab.xlsx');
A = -A; % 数据取负：调整原始信号与物理量（扭矩）方向一致
A2 = xlsread('D:\study files\labdata\datalength_for_matlab.xlsx');
A2 = -A2; % 同上，统一两组数据方向

num = 1:357; % 数据点索引（两组数据均为357个采样点）
% 注释：原始数据预览代码（如需查看原始数据分布可取消注释）
% plot(num,A2(:,1),'b',num,A2(:,2),'y',num,A2(:,3),'g',num,A2(:,4),num,A2(:,5),num,A2(:,6),num,A2(:,7),num,A2(:,8),num,A2(:,9))

% ============================= 实验几何参数计算 =============================
L = sqrt(30^2 - 25^2); % 水平力臂（基于实验装置尺寸，勾股定理计算，单位mm）
h = linspace(20, 5, 357); % 样本高度变化（20mm→5mm，线性分布357个点）
sita = atan(h./L); % 倾角（弧度制）：tan(theta)=h/L
sita = 180 - sita*180/pi; % 转换为二面角β（角度制），匹配实验定义

% ============================= 图2：扭矩-二面角关系图（核心实验数据） =============================
figure(2); % 创建第2个图形窗口
% 绘制5种厚度样本的扭矩散点图（消除零漂+力臂转换+单位换算）
scatter(sita, (A2(:,4)-A2(1,4))*L*5, 5, [59, 232, 176]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.6mm
scatter(sita, (A(:,1)-A(1,1))*L*5, 5, [26, 175, 208]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.4mm
scatter(sita, (A2(:,7)-A2(1,7))*L*5, 5, [106, 103, 206]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.2mm
scatter(sita, (A2(:,10)-A2(1,10))*L*5, 5, [255, 185, 0]/255, 'filled', 'LineWidth', 0.5); hold on; % 1.0mm
scatter(sita, (A(:,5)-A(1,5))*L*5, 5, [252, 99, 107]/255, 'filled', 'LineWidth', 0.5); hold on; % 0.8mm

% 设置图2窗口大小（符合论文图表规范）
set(gcf, 'unit', 'centimeters', 'position', [3 5 6 5]);

% 线性拟合：扭矩-二面角（斜率=刚度K，单位N·mm/°）
pp16 = polyfit(sita, (A2(:,4)-A2(1,4))*L*5, 1); % 1.6mm刚度拟合
pp14 = polyfit(sita, (A(:,1)-A(1,1))*L*5, 1);   % 1.4mm刚度拟合
pp12 = polyfit(sita, (A2(:,7)-A2(1,7))*L*5, 1); % 1.2mm刚度拟合
pp10 = polyfit(sita, (A2(:,10)-A2(1,10))*L*5, 1);% 1.0mm刚度拟合
pp08 = polyfit(sita, (A(:,5)-A(1,5))*L*5, 1);   % 0.8mm刚度拟合

% 绘制拟合曲线（覆盖二面角有效范围）
sita2 = 130:0.1:163;
val16 = polyval(pp16, sita2); val14 = polyval(pp14, sita2);
val12 = polyval(pp12, sita2); val10 = polyval(pp10, sita2); val08 = polyval(pp08, sita2);
plot(sita2, val16, 'k--', sita2, val14, 'k--', sita2, val12, 'k--', sita2, val10, 'k--', sita2, val08, 'k--', 'LineWidth', 0.8); hold on;

% 图2格式设置（修复图例顺序）
set(gca, 'FontSize', 8); set(gcf, 'color', 'w');
% 1. 先创建图例
legend('1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit','FontName', 'Times New Roman','Location','northwest');
% 2. 查找图例对象并设置大小（添加空对象判断）
hLegend = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend)
    hLegend.ItemTokenSize = [18, 5];
end
% 3. 最后关闭图例边框
legend('boxoff');
% 坐标轴设置
xlabel("Dihedral Angle \beta (\circ)", 'FontName', 'Times New Roman');
ylabel('Torque M (N·mm)', 'FontName', 'Times New Roman');
xlim([127, 170]); ylim([0, 25]); box on;

% ============================= 图3：对比K-1/x与K-1/x²的线性拟合效果（核心修复部分） =============================
% 基础数据定义（5种样本厚度，单位mm）
thickness = [1.6, 1.4, 1.2, 1.0, 0.8]; 
% 两个自变量（明确区分，避免混淆）
x1 = 1 ./ thickness;    % 自变量1：厚度的倒数 1/x（mm^-1）
x2 = 1 ./ (thickness.^2);% 自变量2：厚度平方的倒数 1/x²（mm^-2）
K = [pp16(1), pp14(1), pp12(1), pp10(1), pp08(1)]; % 5种样本的刚度K（拟合斜率）

% 统一散点颜色（与图2一致，便于对应样本）
colors = [59,232,176; 26,175,208; 106,103,206; 255,185,0; 252,99,107]/255;

figure(3); % 创建第3个图形窗口（含2个子图，横向对比）
set(gcf, 'unit', 'centimeters', 'position', [3 5 12 5]); % 窗口加宽，容纳两个子图
set(gcf, 'color', 'w');

% ------------------------------ 子图1：K vs 1/x（厚度倒数） ------------------------------
subplot(1, 2, 1); % 1行2列，第1个子图
% 绘制散点图
for i = 1:5
    scatter(x1(i), K(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end
% 线性拟合与拟合线绘制
[PP1, S1] = polyfit(x1, K, 1);
KK1 = polyval(PP1, x1);
plot(x1, KK1, 'k--', 'LineWidth', 1.5); hold on;
% 拟合优度计算（先计算，再显示，避免顺序错误）
lm1 = fitlm(x1, K);
R2_1 = lm1.Rsquared.Ordinary; % K-1/x的决定系数
MSE_1 = lm1.MSE; RMSE_1 = sqrt(MSE_1);
% 子图1格式设置（修复图例顺序）
set(gca, 'FontSize', 8);
% 1. 先创建图例
legend('1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit','FontName', 'Times New Roman','Location','southeast');
% 2. 查找图例对象并设置大小（添加空对象判断）
hLegend1 = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend1)
    hLegend1.ItemTokenSize = [18,5];
end
% 3. 最后关闭图例边框
legend('boxoff');
% 坐标轴与文本设置
xlabel('$\frac{1}{x}$ (mm$^{-1}$)', 'Interpreter', 'latex', 'FontName', 'Times New Roman');
ylabel('Stiffness K (N·mm/\circ)', 'FontName', 'Times New Roman');
text(max(x1)*0.95, min(K)*1.1, ['R^2: ', num2str(R2_1, 4)], 'HorizontalAlignment', 'right', 'FontSize', 10, 'FontName', 'Times New Roman');
box on;

% ------------------------------ 子图2：K vs 1/x²（厚度平方倒数） ------------------------------
subplot(1, 2, 2); % 1行2列，第2个子图
% 绘制散点图（颜色与子图1一致，便于对比）
for i = 1:5
    scatter(x2(i), K(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end
% 线性拟合与拟合线绘制
[PP2, S2] = polyfit(x2, K, 1);
KK2 = polyval(PP2, x2);
plot(x2, KK2, 'k--', 'LineWidth', 1.5); hold on;
% 拟合优度计算
lm2 = fitlm(x2, K);
R2_2 = lm2.Rsquared.Ordinary; % K-1/x²的决定系数
MSE_2 = lm2.MSE; RMSE_2 = sqrt(MSE_2);
% 子图2格式设置（修复图例顺序）
set(gca, 'FontSize', 8);
% 1. 先创建图例
legend('1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit','FontName', 'Times New Roman','Location','southeast');
% 2. 查找图例对象并设置大小（添加空对象判断）
hLegend2 = findobj(gca, 'Type', 'Legend');
if ~isempty(hLegend2)
    hLegend2.ItemTokenSize = [18,5];
end
% 3. 最后关闭图例边框
legend('boxoff');
% 坐标轴与文本设置
xlabel('$\frac{1}{x^2}$ (mm$^{-2}$)', 'Interpreter', 'latex', 'FontName', 'Times New Roman');
ylabel('Stiffness K (N·mm/\circ)', 'FontName', 'Times New Roman');
text(max(x2)*0.95, min(K)*1.1, ['R^2: ', num2str(R2_2, 4)], 'HorizontalAlignment', 'right', 'FontSize', 10, 'FontName', 'Times New Roman');
box on;

% ============================= 定量输出拟合统计结果（命令行） =============================
disp('='*50);
disp('K与1/x（厚度倒数）的拟合统计结果：');
disp(['决定系数 R-squared: ', num2str(R2_1, 6)]);
disp(['均方误差 MSE: ', num2str(MSE_1, 6)]);
disp(['均方根误差 RMSE: ', num2str(RMSE_1, 6)]);
disp('='*50);
disp('K与1/x²（厚度平方倒数）的拟合统计结果：');
disp(['决定系数 R-squared: ', num2str(R2_2, 6)]);
disp(['均方误差 MSE: ', num2str(MSE_2, 6)]);
disp(['均方根误差 RMSE: ', num2str(RMSE_2, 6)]);
disp('='*50);