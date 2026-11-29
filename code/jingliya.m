%压缩模块的理论与实际的拟合
%下面进行静力学压缩模块的k值拟合
%二面角的计算
%考虑复杂模型
%考虑内部折叠定点的位置x7
b=0.025;
x10=[0,0,0];
x20=[b,0,0];
x30=[0,b,0];
x40=[b,b,0];
x50=[0,b/2,0];
x60=[b,b/2,0];
x70=[b/2,b/2,0];
x0=[x10;x20;x30;x40;x50;x60;x70];
con=[1,5,7;1,7,2;7,6,2;3,5,7;3,7,4;7,4,6];
figure;
animation(con,x0)
%{
%test sccessfully!
h=0:0.1:25;
h=h*0.001;
%data=xlsread("E:\1219\gao03.xlsx");
%qiya=data(:,1);
%h=data(:,2);
qiya=qisp2;
h=yasp;
h=h*10^-3;
h2=0.025-h;%执行器的高度
n=length(h);
alpha=2*asin(h2/b);
%figure(1);
%plot(h,alpha*180/pi)
for i=1:length(h)
    %V1(i)=b*b*h2(i)-1/4*b*h2(i)*sqrt(b^2-h2(i)^2)-1/12*sqrt(b^2-h2(i)^2)*(b*h2(i)-1/4*h2(i)*sqrt(b^2-h2(i)^2));
    V(i)=b*b*h2(i)-1/2*b*h2(i)*sqrt(b^2-h2(i)^2)+1/12*sqrt(b^2-h2(i)^2)*h2(i)*b;
end
%figure(2);
%plot(h,V1,h,V2);
%xlabel('高度/mm')
%ylabel('体积变化')
for i=1:length(alpha)
  x1n=x10;
  x2n=x20;
  x3n=[0,b*sin(alpha(i)/2),0];
  x4n=[b,b*sin(alpha(i)/2),0];
  x6n=[b,b/2*sin(alpha(i)/2),-b/2*cos(alpha(i)/2)];
  x5n=[b/2*cos(alpha(i)/2),b/2*sin(alpha(i)/2),0];
  x7n=[b/2,b/2*sin(alpha(i)/2),-b/2*cos(alpha(i)/2)];
  %xn=[x1n;x2n;x3n;x4n;x5n;x6n;x7n];
  %animation(con,xn)
  %test seccessfully!
  %计算beta1
  %126 与121add
  x1add=[b,-1,0];
  beta1(i)=count(x1n,x2n,x1add,x1n,x2n,x6n);%与框架相连的山折痕同样拎出来
  %计算beta2，平面157,152add
  x2add=[b/2*cos(alpha(i)/2),b/2*sin(alpha(i)/2),-1];
  beta2(i)=count(x1n,x5n,x2add,x1n,x5n,x7n);%侧面山折痕，单独拎出来
  %计算beta3 平面157和357
  beta3(i)=count(x1n,x5n,x7n,x3n,x5n,x7n);%正表面的山折痕
  %计算beta4平面 126 和346
  beta4(i)=count(x1n,x2n,x6n,x3n,x4n,x6n);%内部谷折痕/可能存在接触的部分
  %计算beta5 平面157和平面127
  beta5(i)=count(x1n,x5n,x7n,x1n,x2n,x7n);%内部谷折痕
end

%figure(1)
%alpha=alpha*180/pi;
%plot(h,beta1,h,beta2,h,beta3,h,beta4,h,beta5)
%xlabel("广义坐标")
%ylabel("各个二面角")
%legend("beta1","beta2","beta3","beta4","beta5");

%
%************************
%下面计算整个模块的的动能的表达式
X1=zeros(n,1);
X2=zeros(n,1);
X3=zeros(n,1);
X4=zeros(n,1);
X5=zeros(n,1);
H=zeros(n,1);%重力势能，考虑mg*h/2
for i=1:n
    X1(i)=8*b*(beta1(i)-beta1(1))^2;%山折痕
    X2(i)=8*b/2*(beta2(i)-beta2(1))^2;%山折痕
    X3(i)=4*b/2*(beta3(i)-beta3(1))^2;%山折痕
    X4(i)=b/2*4*(beta4(i)-beta4(1))^2;%谷折痕
    X5(i)=b*sqrt(2)/2*8*(beta5(i)-beta5(1))^2;%谷折痕
    %重力势能
    H(i)=6.9*10^-3*9.8*(h(i)-h(1));
end
%下面尝试一下ka 和kb系数
V=V.';
U1=X1;
U2=X2;
U3=X3;
U4=X4+X5;
%U5=X5;
%U6=X3;
dU1=diff(U1);
dU2=diff(U2);
dU3=diff(U3);
dU4=diff(U4);
%dU5=diff(U5);
%dU6=diff(U6);
dV=diff(V);
dH=diff(H);
dU1v=dU1./dV;
dU2v=dU2./dV;
dU3v=dU3./dV;
dU4v=dU4./dV;
%dUk5=dU5./dV;
%dUk6=dU6./dV;
dHv=dH./dV;

%}


%*************************************************************************************************************
%已知三角连接关系和位置信息画出图形 循环前 记得先figure
%*********************************************************************************************************
function []=animation(con,xn)
  for i = 1:size(con, 1)
    vertices = con(i, :);  % 获取当前三角形的顶点索引
    triangle = xn(vertices, :);  % 获取三角形的坐标信息
    
    % 绘制三角形
    %patch(triangle(:, 1), triangle(:, 2), triangle(:, 3), 'FaceColor', 'none', 'EdgeColor', 'b');
    fill3(triangle(:, 1), triangle(:, 2), triangle(:, 3), 'b', 'FaceAlpha', 0.5);
    hold on;  % 保持绘图窗口，以便绘制更多图形
  end
  % 设置图形属性
  xlabel('X');
  ylabel('Y');
  zlabel('Z');
  grid on;
  axis equal;  % 设置坐标轴比例相等
end

%*****************************************************************************************************
%********************************************************************************************************
%将normal和plane组合在一起算
%***********************************************************************************************
function beta=count(A1,A2,A3,B1,B2,B3)
  N1=normal(A1,A2,A3);
  N2=normal(B1,B2,B3);
  beta=plane(N1,N2);
end

%****************************************************************************************************
%法向方向向量判断
%**************************************************************************************************
function enz=normal(x1,x2,x3)
  e1=x2-x1;
  e2=x3-x1;
  enz=cross(e1,e2)/norm(cross(e1,e2));
end

%****************************************************************************************
%已知两个面法向向量，求两个面之间的夹角
%***********************************************************************************
function beta=plane(N1,N2)
 % 计算点积
 dot_product = dot(N1, N2);
  % 计算法向量的模
  norm_N1 = norm(N1);
  norm_N2 = norm(N2);
  % 计算夹角的余弦值
  cos_theta = dot_product / (norm_N1 * norm_N2);
  % 计算夹角的弧度
  theta_radians = acos(cos_theta);
  % 将弧度转换为度数
  theta_degrees = rad2deg(theta_radians);
  %disp(['两个面之间的夹角为：', num2str(theta_degrees), '度']);
  %beta=theta_radians;
  beta=theta_degrees;
end