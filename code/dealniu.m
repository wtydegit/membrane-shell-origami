%处理扭转的数据，等会处理的时候注意sita的变化是从14.3变化的
data=xlsread("E:\1224\qiyaniu.xlsx",2);
plot(data(:,3),data(:,5),"*")
hold on;
%plot(data(:,3),data(:,5))
%hold on
qi=data(:,3);
niu=data(:,5);
niusp=0.01:0.05:64;
qisp = spline(niu, qi, niusp);
%hold on;
%N=100;
%for i=1:N
%    qisp2=smooth(qisp);
%end
% 设计低通滤波器
order = 10; % 滤波器阶数
cutoff = 0.1; % 截止频率，范围在 0 到 1 之间，表示相对于 Nyquist 频率的比例
b = fir1(order, cutoff);
% 应用滤波器
qisp2 = filter(b, 1, qisp);
%figure(2)

niusp=niusp+14.3;
N=1;
for i=1:N
    qisp2=smooth(qisp2);
end
plot(qisp2,niusp)