%
A=xlsread('D:\study files\labdata\datathickness_for_matlab.xlsx');
A=-A*5;
n=358;
num=1:358;
%figure(1)
%plot(num,A(:,2),num,A(:,3),num,A(:,4))


x=[0.2,0.3,0.4,0.5,0.7];
x=x.*x;
L=sqrt(30^2-25^2);
h=linspace(20, 5, 358);
sita=atan(h./L);
sita=180-sita*180/pi;
M=A.*L;
figure(2)
scatter(sita,M(:,1)-M(1,1),5,[59, 232, 176]/255,'filled','LineWidth', 0.5);
hold on
scatter(sita,M(:,2)-M(1,2),5,[26, 175, 208]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,M(:,3)-M(1,3),5,[106, 103, 206]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,M(:,4)-M(1,4),5,[255, 185, 0]/255,'filled','LineWidth', 0.5)
hold on
scatter(sita,M(:,6)-M(1,6),5,[252, 99, 107]/255,'filled','LineWidth', 0.5)
set(gcf,'unit','centimeters','position',[3 5 6 5])
pp02=polyfit(sita,M(:,1)-M(1,1),1);
pp03=polyfit(sita,M(:,2)-M(1,2),1);
pp04=polyfit(sita,M(:,3)-M(1,3),1);
pp05=polyfit(sita,M(:,4)-M(1,4),1);
pp06=polyfit(sita,M(:,7)-M(1,7),1);
pp07=polyfit(sita,M(:,6)-M(1,6),1);
sita2=130:0.1:163;
val02=polyval(pp02,sita2);
val03=polyval(pp03,sita2);
val04=polyval(pp04,sita2);
val05=polyval(pp05,sita2);
val06=polyval(pp06,sita2);
val07=polyval(pp07,sita2);
hold on
plot(sita2,val02,'--','Color',[0, 0, 0]/255,'LineWidth', 1)
hold on
plot(sita2,val03,'--','Color',[0, 0, 0]/255,'LineWidth', 1)
hold on
plot(sita2,val04,'--','Color',[0, 0, 0]/255,'LineWidth', 1)
hold on
plot(sita2,val05,'--','Color',[0, 0, 0]/255,'LineWidth', 1)
hold on
plot(sita2,val07,'--','Color',[0, 0, 0]/255,'LineWidth', 1)
%legend('fit: 0.2mm','fit: 0.3mm','fit: 0.4mm','fit: 0.5mm','fit: 0.7mm')
set(gca, 'FontSize', 8); 
set(gcf,'color','w');
legend('0.2mm','0.3mm','0.4mm','0.5mm','0.7mm','Linear fit','FontName', 'Times New Roman','Location','northwest')
legend('boxoff')
box on
hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 设置图例图标的大小
 % 防止图例框影响下一个图例位置
xlabel("Dihedral Angle \beta (\circ)",'FontName', 'Times New Roman')
ylabel('Torque M (N·mm)','FontName', 'Times New Roman')
xlim([127,170])
ylim([0,40])


%************************************************************************************************************************
K=[pp02(1),pp03(1),pp04(1),pp05(1),pp07(1)];
colors = [59, 232, 176; % 第一个点的颜色
          26, 175, 208; % 第二个点的颜色
          106, 103, 206; % 第三个点的颜色
          255, 185, 0; % 第四个点的颜色
          252, 99, 107] / 255; % 第五个点的颜色

%axes('position',[0.28,0.58,0.3,0.3]);%关键在这句！所画的小图%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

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
set(gca, 'FontSize', 8); 
set(gcf,'unit','centimeters','position',[3 5 6 5])
plot(x,KK,'k--','LineWidth', 1)
legend('0.2mm','0.3mm','0.4mm','0.5mm','0.7mm','Linear fit','FontName', 'Times New Roman','Location','southeast')
legend('boxoff')
hLegend = findobj(gcf, 'Type', 'Legend');
hLegend.ItemTokenSize = [18, 5]; % 设置图例图标的大小
xlabel('b^2 (mm^2)','FontName', 'Times New Roman')
ylabel('Stiffness K (N·mm/\circ)','FontName', 'Times New Roman')
box on; % 显示边界框
set(gcf,'color','w');

%}
%text(0.3, 0.7, 'R-squared:0.99982', 'HorizontalAlignment', 'right','LineWidth', 2);
text(0.3, 0.8, 'R^2: 0.9998', 'HorizontalAlignment', 'right', 'FontSize', 12, 'LineWidth', 1.5,'FontName', 'Times New Roman');



lm = fitlm(x, K);

% 获取相关指数
R2 = lm.Rsquared.Ordinary; % 获取决定系数
MSE = lm.MSE; % 获取均方误差
RMSE = sqrt(MSE); % 获取均方根误差

% 显示结果
disp(['决定系数 R-squared: ', num2str(R2)]);
disp(['均方误差 MSE: ', num2str(MSE)]);
disp(['均方根误差 RMSE: ', num2str(RMSE)]);