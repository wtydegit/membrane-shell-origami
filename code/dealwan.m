%处理弯曲数据
%主要将sita角细化均匀化，然后整体曲线平滑一下
data=xlsread("E:\1224\qiyawan1.xlsx",2);
plot(data(:,3),data(:,5),"*")
hold on;
wan=data(:,5);
qi=data(:,3);
wansp=0.01:0.05:46;
qisp = spline(wan, qi, wansp);
plot(qisp,wansp)
order = 1; % 滤波器阶数
cutoff = 0.1; % 截止频率，范围在 0 到 1 之间，表示相对于 Nyquist 频率的比例
b = fir1(order, cutoff);
% 应用滤波器
qisp2 = filter(b, 1, qisp);
N=20;
for i=1:N
    qisp2=smooth(qisp2);
end
hold on
%figure(2)
plot(qisp2,wansp)
