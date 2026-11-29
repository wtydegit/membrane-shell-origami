%
A=xlsread('D:\study files\labdata\data2_for_matlab.xlsx');
A=-A;
A2=xlsread('D:\study files\labdata\datalength_for_matlab.xlsx');
A2=-A2;
hold on
num=1:357;
%plot(num,A2(:,1),'b',num,A2(:,2),'y',num,A2(:,3),'g',num,A2(:,4),num,A2(:,5),num,A2(:,6),num,A2(:,7),num,A2(:,8),num,A2(:,9))
L=sqrt(30^2-25^2);
h=linspace(20, 5, 357);
sita=atan(h./L);

sita=180-sita*180/pi;

figure(2)
%plot(sita,(A2(:,4)-A2(1,4))*L*5,'Color',[59, 232, 176]/255,'LineWidth', 2)
%hold on
scatter(sita,(A2(:,4)-A2(1,4))*L*5,5,[59, 232, 176]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,(A(:,1)-A(1,1))*L*5,5,[26, 175, 208]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,(A2(:,7)-A2(1,7))*L*5,5,[106, 103, 206]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,(A2(:,10)-A2(1,10))*L*5,5,[255, 185, 0]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,(A(:,5)-A(1,5))*L*5,5,[252, 99, 107]/255,'filled','LineWidth', 0.5)
set(gcf,'unit','centimeters','position',[3 5 6 5])
pp18=polyfit(sita,(A2(:,4)-A2(1,4))*L*5,1);
pp16=polyfit(sita,(A2(:,4)-A2(1,4))*L*5,1);
pp14=polyfit(sita,(A(:,1)-A(1,1))*L*5,1);
pp12=polyfit(sita,(A2(:,7)-A2(1,7))*L*5,1);
pp10=polyfit(sita,(A2(:,10)-A2(1,10))*L*5,1);
pp08=polyfit(sita,(A(:,5)-A(1,5))*L*5,1);
sita2=130:0.1:163;
%val22=polyval(pp22,sita2);
%val20=polyval(pp20,sita2);
val18=polyval(pp18,sita2);
val16=polyval(pp16,sita2);
val14=polyval(pp14,sita2);
val12=polyval(pp12,sita2);
val10=polyval(pp10,sita2);
val08=polyval(pp08,sita2);
hold on
plot(sita2,val16,'k--',sita2,val14,'k--',sita2,val12,'k--',sita2,val10,'k--',sita2,val08,'k--', 'LineWidth', 0.8)%sita2,val18,'k--',
 set(gca, 'FontSize', 8);
 set(gcf,'color','w');
 legend('1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit','FontName', 'Times New Roman','Location','northwest')
 hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 设置图例图标的大小
xlabel("Dihedral Angle \beta (\circ)",'FontName', 'Times New Roman')
ylabel('Torque M (N·mm)','FontName', 'Times New Roman')
xlim([127,170])
ylim([0,25])
legend('boxoff');
box on

x=[1.6,1.4,1.2,1.0,0.8];
x=1./(x.*1);
K=[pp16(1),pp14(1),pp12(1),pp10(1),pp08(1)];%太宽与理论模型的模型的吻合程度就不会很高，但是也不能太窄了，这个是限制
colors = [ 59, 232, 176;% 第一个点的颜色
          26, 175, 208; % 第二个点的颜色
          106, 103, 206; % 第三个点的颜色
          255, 185, 0; % 第四个点的颜色
          252, 99, 107] /255;% 第五个点的颜色
%axes('position',[0.28,0.58,0.3,0.3]);
figure (3)
scatter(x(1),K(1), 50,colors(1,:), 'filled','LineWidth', 1)
hold on
scatter(x(2),K(2), 50,colors(2,:), 'filled','LineWidth', 1)
hold on
scatter(x(3),K(3), 50,colors(3,:), 'filled','LineWidth', 1)
hold on
scatter(x(4),K(4), 50,colors(4,:), 'filled','LineWidth', 1)
hold on
scatter(x(5),K(5), 50,colors(5,:), 'filled','LineWidth', 1)
[PP,S]=polyfit(x,K,1);
S
KK=polyval(PP,x);
hold on
plot(x,KK,'k--','LineWidth', 1.5)
hold on
xx=[2.2,2.0];
xx=1./(xx.*xx);
%kk=[pp22(1),pp20(1)];
%plot(xx,kk,'*')
legend('1.6mm','1.4mm','1.2mm','1.0mm','0.8mm','Linear fit','FontName', 'Times New Roman','Location','southeast')
legend('boxoff')
 hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 设置图例图标的大小
set(gca, 'FontSize', 8); 
set(gcf,'unit','centimeters','position',[3 5 6 5])

%xlabel('$\frac{1}{x^2}$ (mm^-2)', 'Interpreter', 'latex')
xlabel('$\frac{1}{x}$ (mm$^{-1}$)', 'Interpreter', 'latex','FontName', 'Times New Roman');
ylabel('Stiffness K (N·mm/\circ)','FontName', 'Times New Roman')%,'FontName', 'Times New Roman'

%text(1, 0.55, 'R^2: 0.9884', 'HorizontalAlignment', 'right', 'FontSize', 12, 'LineWidth', 1.5,'FontName', 'Times New Roman');
% 动态显示拟合得到的R²（保留4位小数，更准确）
text(1, 0.55, ['R^2: ', num2str(R2, 4)], 'HorizontalAlignment', 'right', 'FontSize', 12, 'LineWidth', 1.5,'FontName', 'Times New Roman');
set(gcf,'color','w');
box on; % 显示边界框
lm = fitlm(x, K);

% 获取相关指数
R2 = lm.Rsquared.Ordinary; % 获取决定系数
MSE = lm.MSE; % 获取均方误差
RMSE = sqrt(MSE); % 获取均方根误差

% 显示结果
disp(['决定系数 R-squared: ', num2str(R2)]);
disp(['均方误差 MSE: ', num2str(MSE)]);
disp(['均方根误差 RMSE: ', num2str(RMSE)]);
