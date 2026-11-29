% 程序：新数据的散点图与线性回归分析（保持原图3尺寸、配色、格式）
% 数据说明：x=t³(mm³)，y=刚度K(N·mm/°)

% ============================= 输入新数据 =============================
x = [0.008, 0.027, 0.064, 0.125, 0.343]; % 新数据x轴（t³，mm³）
y = [0.0144933778, 0.033757796, 0.062011435, 0.106750085, 0.237937008]; % 新数据y轴（刚度K）

% ============================= 图表基础设置（与原图3完全一致） =============================
figure;
set(gcf, 'unit', 'centimeters', 'position', [3 5 14 10]); % 14×10cm，位置[3,5]
set(gcf, 'color', 'w'); % 白色背景

% 沿用原图3的配色方案（5组样本对应颜色）
colors = [59, 232, 176; % 第1个点颜色
          26, 175, 208; % 第2个点颜色
          106, 103, 206; % 第3个点颜色
          255, 185, 0; % 第4个点颜色
          252, 99, 107] / 255; % 第5个点颜色

% ============================= 绘制散点图与拟合线 =============================
% 散点图（大小50、填充色、线宽1，与原图一致）
for i = 1:length(x)
    scatter(x(i), y(i), 50, colors(i,:), 'filled', 'LineWidth', 1); hold on;
end

% 线性拟合与趋势线（黑色虚线，线宽1，与原图一致）
[PP, S] = polyfit(x, y, 1); % 拟合参数[斜率,截距]
y_fit = polyval(PP, x); % 拟合曲线上的y值
plot(x, y_fit, 'k--', 'LineWidth', 1); hold on;

% 计算拟合优度（实际R²，替换硬编码）
lm = fitlm(x, y);
R2 = lm.Rsquared.Ordinary; % 决定系数
MSE = lm.MSE; % 均方误差
RMSE = sqrt(MSE); % 均方根误差

% ============================= 格式设置（与原图3完全一致） =============================
set(gca, 'FontSize', 12); % 坐标轴刻度字号

% 标题（中文宋体16号字，可根据需求修改）
title('刚度与折痕厚度关系', 'FontName', '宋体', 'FontSize', 16);

% 图例（位置、字体、样式与原图一致）
legend('0.2mm', '0.3mm', '0.4mm', '0.5mm', '0.7mm', 'Linear fit', ...
       'FontName', 'Times New Roman', 'Location', 'southeast');
legend('boxoff'); % 取消图例边框
hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 图例图标大小

% 坐标轴标签（Times New Roman，与原图一致）
xlabel('t^3 (mm^3)', 'FontName', 'Times New Roman');
ylabel('K (N·mm/\circ)', 'FontName', 'Times New Roman');
box on; % 显示坐标轴边框

% R²标注（右上角、14号加粗，与原图一致）
text(max(x)*0.35, max(y)*0.95, ['R^2: ', num2str(R2, 4)], ...
     'HorizontalAlignment', 'right', 'FontSize', 14, 'FontWeight', 'bold', ...
     'FontName', 'Times New Roman', 'LineWidth', 1.5);

% ============================= 命令行输出拟合结果 =============================
disp('='*70);
disp('新数据拟合优度结果：');
disp(['决定系数 R-squared: ', num2str(R2, 6)]);
disp(['均方误差 MSE: ', num2str(MSE, 6)]);
disp(['均方根误差 RMSE: ', num2str(RMSE, 6)]);
disp('='*70);