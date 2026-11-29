
%静力学角度1_2进行数据拟合
%下面写整个的静力学模型，以进行查看整个的运行的趋势
b=0.025;
%sita=0.01:0.1:50;
%sita=sita/180*pi;
%data=xlsread("E:\1217\角度raw.xlsx");
qiya=qisp2;
sita=wansp;
sita=sita/180*pi;
alpha=2*asin(1-2*sin(sita/2));
%figure(1);
%plot(sita*180/pi,alpha*180/pi)
%xlabel("弯曲角/°")
%ylabel('alpha/°')

%验证无误
%求体积
n=length(alpha);
V=0;
for i=1:n
    V(i)=(b-3/2*sqrt(b^2/4-(b/2*sin(alpha(i)/2+sita(i)/2))^2))*(b*cos(sita(i)/2)/2*(b+b*sin(alpha(i)/2))-b*sin(alpha(i)/2)*b*cos(alpha(i)/2)/4);
end
%figure(2)
%plot(sita,V)
%xlabel('弯曲角/°')
%ylabel('体积变化')

%求势能U
%谷折痕的二面角角的平方
x10=[0,0,0];
x20=[b,0,0];
x21=[b,0,1];%求其他面的二面角扩展参数
x22=[b,1,0];%求其他面二面角扩展参数
x30=[0,b,0];
x40=[b,b,0];
x50=[0,b/2,0];
x60=[b,b/2,0];
x70=[b/2,b/2,0];
x0=[x10;x20;x30;x40;x50;x60];
n=length(alpha);
for i=1:n
  %sita=sita*180/pi;%验证无误
  x1n=x10;
  x2n=x20;
  xv=b*sin(alpha(i)/2)/(1-sin(alpha(i)/2));
  y4=sin(sita(i))*xv;
  x4=b+xv-xv*cos(sita(i));
  x4n=[x4,y4,0];
  y3=(xv+b)*sin(sita(i));
  x3=b+xv-(xv+b)*cos(sita(i));
  x3n=[x3,y3,0];
  y6=b/2*sin((alpha(i)+sita(i))/2);
  x6=b-b/2*cos((alpha(i)+sita(i))/2);
  x6n=[x6,y6,0];
  x5n=(x1n+x3n)/2;
  x7=b/2;
  y7=b/2*sin((alpha(i)+sita(i))/2);
  z7=-sqrt(b^2/4-y7^2);
  x7n=[x7,y7,z7];
  xn=[x1n;x2n;x3n;x4n;x5n;x6n;x7n];
  %figure;
  %con=[1,5,7;1,7,2;7,6,2;3,5,7;3,7,4;7,4,6];
  %animation(con,xn)
  %下面计算Cube的二面角模型
  %首先beta1 121add与平面127
  x1add=[0,-1,0];
  beta1(i)=count(x1n,x2n,x1add,x1n,x2n,x7n);%与框架的山折痕180-120左右
  %beta2 平面267和26x2add
  x2add=[x6,y6,-1];
  beta2(i)=count(x2n,x6n,x7n,x2n,x6n,x2add);%90°-0
  %beta3  平面267和平面467
  beta3(i)=count(x2n,x6n,x7n,x4n,x6n,x7n);%侧面山折痕，对长度要进行修正
  %beta4 平面127和平面267
  beta4(i)=count(x1n,x2n,x7n,x6n,x2n,x7n);%180-30
  %beta5 平面173和平面127
  beta5(i)=count(x1n,x7n,x3n,x1n,x7n,x2n);%180-谷折痕
  h(i)=y7;%高度应该是中间这点
  beta6(i)=count(x2n,x6n,x21,x2n,x21,x22);%
  beta7(i)=-sita(i)*90/pi+180;%背板的折痕宽度不同，需要另外考虑
  %记得考虑最大的一条折痕，是关于广义坐标alpha的折痕
end
%alpha=alpha*180/pi;
sita=sita*180/pi;
%figure(3)
%plot(sita,beta1,sita,beta2,sita,beta3,sita,beta4,sita,beta5,sita,beta6,sita,beta7);
%xlabel("广义坐标")
%ylabel("二面角")
%legend("beta1","beta2","beta3","beta4","beta5",'beta6','beta7')
%figure(4)
%plot(sita,h*1000)
%xlabel('弯曲角/°')
%ylabel('中点高度/mm')

%下面这部分是折痕的能量的改写/8种折痕/加上重力势能
X1=zeros(n,1);
X2=zeros(n,1);
X3=zeros(n,1);
X4=zeros(n,1);
X5=zeros(n,1);
X6=zeros(n,1);
X7=zeros(n,1);
X8=zeros(n,1);
H=zeros(n,1);
alpha=alpha*180/pi;
for i=1:n
    X1(i)=(25+4)*10^-3*(alpha(i)-alpha(1))^2;%谷折痕//最长的谷折痕//用来
    X2(i)=4*b*(beta1(i)-beta1(1))^2;%beta1 山折痕
    X3(i)=4*(b/2)*(beta2(i)-beta2(1))^2;%beta2 山折痕//这个也需要单独领出来
    X4(i)=2*(b/2-0.002)*(beta3(i)-beta3(1))^2;%beta3山折痕
    X5(i)=b*sqrt(2)/2*4*(beta4(i)-beta4(1))^2;%beta4谷折痕
    X6(i)=b*sqrt(2)/2*4*(beta5(i)-beta5(1))^2;%beta5谷折痕
    X7(i)=2*b*(beta6(i)-beta6(1))^2;%山折痕
    X8(i)=2*b*(beta7(i)-beta7(1))^2;%山折痕/考虑不同的折痕宽度
    H(i)=8*10^-3*9.8*(h(i)-h(1));%重力势能
end
%ka=1;
%kb=1;
U1=X2+X3;
U2=X2;
U3=X3+X4+X7;
U4=X1+X5+X6;
U5=X8;
%U6=X4;
%U1=X2+X4+X7+X8;
%U2=X1+X5+X6;
%U3=X3;
dV=diff(-V);
dV=dV.';
dH=diff(H);
dU1=diff(U1);
dU2=diff(U2);
dU3=diff(U3);
dU4=diff(U4);
dU5=diff(U5);
%dU6=diff(U6);
dU1v=dU1./dV;
dU2v=dU2./dV;
dU3v=dU3./dV;
dU4v=dU4./dV;
dU5v=dU5./dV;
%dU6v=dU6./dV;
dHv=dH./dV;
%figure(5)
%plot(1:n-1,ka*dUk1)
%hold on
%plot(1:n-1,kb*dUk2)
%figure(6)
%plot(1:n-1,dHk)


%}
%test seccessfully!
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
  disp(['两个面之间的夹角为：', num2str(theta_degrees), '度']);
  %beta=theta_radians;
  beta=theta_degrees;
end