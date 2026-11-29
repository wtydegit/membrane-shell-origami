%处理压缩的数据
data=xlsread("E:\1224\qiyaya.xlsx",2);
plot(data(:,3),data(:,4),"*")
hold on;
ya=data(:,4);
qi=data(:,3);
yasp=0.01:0.01:15.5;
qisp = spline(ya, qi, yasp);
plot(qisp,yasp)
order = 1; % 滤波器阶数
cutoff = 0.01; % 截止频率，范围在 0 到 1 之间，表示相对于 Nyquist 频率的比例
b = fir1(order, cutoff);
% 应用滤波器
qisp2 = filter(b, 1, qisp);
N=10;
for i=1:N
    qisp2=smooth(qisp2);
end
%hold on
figure(2)
plot(qisp2,yasp)