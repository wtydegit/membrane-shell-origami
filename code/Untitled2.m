pressure_smooth = smooth(pressure, 10);
p = zeros(1800, 3);
startPoints = [64; 2062; 4061];
for i = 1:3
    p(:, i) = pressure_smooth(startPoints(i):(startPoints(i)+1799));
    p(:, i) = p(:, i) - mean(p(1400:end, i));
end
p_mean = mean(p, 2);
angles_on_mean = mean(angles_on, 2);
angles_off_mean = mean(angles_off, 2);

% angles_on_append = zeros(950, 1);
% angles_on_append(1:length(angles_on)) = angles_on_mean;
% angles_on_append(length(angles_on)+1:end) = angles_on_append(length(angles_on));
% angles_off_append = zeros(250, 1);
% angles_off_append(1:50) = angles_off_mean(1);
% angles_off_append(51:length(angles_off)+50) = angles_off_mean;
% angles_off_append(length(angles_off)+51:end) = angles_off_append(length(angles_off));

% data = zeros(1200, 3);
% data(:, 1) = (0:1199)';
% data(:, 2) = [angles_on_append; angles_off_append];
% data(:, 3) = p_mean(1:1200);

figure;
hold on;
set(gca, 'FontSize', 10);
yyaxis left;
fill([0, 0, 276, 276], [0, 90, 90, 0], [0.9290 0.6940 0.1250], 'linestyle','none','FaceAlpha',0.075);
plot((0:199)', [angles_on_mean; angles_on_mean(end) * ones(200 - length(angles_on_mean), 1)], '-', 'LineWidth', 1.5, 'Color', '#0072BD');
plot((200:229)', (linspace(angles_on_mean(end), angles_off_mean(1), 30))', ':', 'LineWidth', 1.5, 'Color', '#0072BD');
plot((230:429)', [angles_off_mean(1) * ones(50, 1); angles_off_mean; angles_off_mean(end) * ones(150 - length(angles_off_mean), 1)], '-', 'LineWidth', 1.5, 'Color', '#0072BD');
ylim([0, 90]);
ylabel('Torsional Angle (°)');
yyaxis right;
plot((0:199)', p_mean(1:200), '-', 'LineWidth', 1.5, 'Color', '#D95319');
plot((200:229)', (linspace(p_mean(200), p_mean(951), 30))', ':', 'LineWidth', 1.5, 'Color', '#D95319');
plot((230:429)', p_mean(951:1150), '-', 'LineWidth', 1.5, 'Color', '#D95319');
ylim([0, 60]);
ylabel('Pressure (kPa)');
xlim([0, 426]);
break_axis('axis', 'x', 'position', 215, 'length', 0.2);
xticks([0, 50, 100, 150, 276, 326, 376, 426]);
xticklabels({'0','50','100', '150', '1000', '1050', '1100', '1150'});
xlabel('Time (ms)');
yyaxis left;
text(150, 30, 'Vacuum on', 'FontWeight', 'bold', 'FontSize', 13);
text(325, 30, 'Vacuum off', 'FontWeight', 'bold', 'FontSize', 13);
box on
