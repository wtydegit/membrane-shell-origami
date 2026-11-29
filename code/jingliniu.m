%扭转模块的静力学模型
%假设初始扭转角为sita0；
b=25*0.001;
r=sqrt(2)*b/2;
l1=35.09067512*0.001;%38.598455
l11=38.598455*0.001;
l2=25.3856653*0.001;%雀食
l22=23.07864741*0.001;
x10=[-b/2,-b/2,0];
x20=[b/2,-b/2,0];
x30=[-b/2,b/2,0];
x40=[b/2,b/2,0];
x1add=[-b/2,-b/2,-1];

%down=[x1_1;x2_1;x30;x40];
%初始x5x6x7x8的位置_实际上有一个初始扭转角sita0——计算一下初始扭转角--并验证一下--量角器测量
x50=[-b/2,-b/2,b];
x60=[b/2,-b/2,b];
x70=[-b/2,b/2,b];
x80=[b/2,b/2,b];
sita0=2*asin(sqrt(l2^2-b^2)/2/r);%这个公式中的b是高度h
%sita0*180/pi;%查看初始角度
sitaend=2*asin(l22/2/r);
%sitaend*180/pi;%查看end角度
%下面建立高度与扭转角之间的关系
%data=xlsread("E:\1219\temp.xlsx");
%qiya=data(:,1);
%sita=data(:,2);
%sitan=0:0.1:67;
sita=niusp;
qiya=qisp2;
%qiya=qiyan;
%sita=sitan+14.3;
n=length(sita);
%sita=15;
sita=sita*pi/180;
for i=1:length(sita)
    h(i)=sqrt((l1+0.000165)^2-(2*r*sin(sita(i)/2+pi/4))^2)+8*0.4*0.001;%存在一些误差考虑了壁厚
    h2(i)=sqrt((l22)^2-(2*r*sin(sita(i)/2))^2)+6*0.4*0.001;
end
%plot(sita*180/pi-14.3,(h2+h)/2*1000)
%xlabel('扭转角/°')
%ylabel('高度/mm')
%现在与理论是一致的了，主要是两个一起求的，然后取平均

%下面建立与体积之间的关系
for i=1:length(sita)
    R = [cos(sita(i)),-sin(sita(i)),0;
        sin(sita(i)),cos(sita(i)),0;
        0,0,1];
    x5n=x50*R;
    x6n=x60*R;
    x7n=x70*R;
    x8n=x80*R;
    x5n(3)=h(i);
    x6n(3)=h(i);
    x7n(3)=h(i);
    x8n(3)=h(i);
    ll1(i)=sqrt(h(i)^2+4*r*r*sin(sita(i)/2+pi/2)*sin(sita(i)/2+pi/2));
    ll2(i)=sqrt(h(i)^2+4*r*r*sin(sita(i)/2)*sin(sita(i)/2));
    %nei=(x6n-x10)/2;
    %bian(i)=2*sqrt(nei(1)^2+nei(2)^2);%上表面正方体的边长。
    %hx=bian(i)*h(i)/(25-bian(i));
    %V(i)=1/3*b^2*(hx+h(i))-1/3*bian(i)^2*hx;
    %下面求两个向量之间的夹角
    nei1=(x5n-x20)/2;
    nei2=(x5n-x10)/2;
    nei3=(x6n-x20)/2;
    xx1=nei2-nei1;
    xx2=nei3-nei1;
    jia(i)= pi-acos(dot(xx1,xx2) / (norm(xx1) * norm(xx2)));
    %jia(i)*180/pi
    beta1(i)=count(x10,x20,x5n,x10,x20,x1add);%180-90，与框架相连
    beta2(i)=count(x10,x5n,x20,x10,x5n,x7n);%侧面的山折痕
    beta3(i)=count(x10,x20,x5n,x5n,x6n,x20);%长谷折痕
    V(i)=b^2*h(i)*(2/3-1/3*(sin(jia(i))+cos(jia(i))));%主要根据公式//根据计算应该没啥问题了
end
figure(1)
%plot(sita*180/pi,V)%这个体积好像算错了
%figure(2)
%alpha=alpha*180/pi;
sita=sita*180/pi;
plot(sita,beta1,sita,beta2,sita,beta3)
xlabel("广义坐标")
ylabel("各个二面角")
legend("beta1","beta2","beta3");
%figure(3);
%plot(sita,jia*180/pi)
%figure(4)%验证整体的长度变化，//实际上变化趋势是短-长-短---还是不考虑长度的变化，但是要加入扭转弹簧
%plot(sita,ll1,sita,ll2)
%test successflly!!!!!!!

%下面计算整体能量的变化。
for i=1:length(sita)
    X1(i)=b*8*(beta1(i)-beta1(1))^2;%
    X2(i)=b*4*(beta2(i)-beta2(1))^2;%侧面宽度比较宽
    X3(i)=b*4*(beta3(i)-beta3(1))^2;
    H(i)=6.9*10^-3*9.8*(h(1)-h(i));%下降的高度
    niuk(i)=(sita(i)-sita(1))^2;%扭转角注意是角度单位
    %后面有需要再考虑接触力的影响
    L1(i)=4*(ll1(i)-ll1(1))^2;%不考虑折痕长度的变化
    L2(i)=4*(ll2(i)-ll2(1))^2;
end
dU1=diff(X1);
dU2=diff(X2);
dU3=diff(X3);
dL1=diff(L1);
dL2=diff(L2);
dV=diff(-V);
dH=diff(H);
dniu=diff(niuk);
dU1v=dU1./dV;
dU2v=dU2./dV;
dU3v=dU3./dV;
dLk1=dL1./dV;
dLk2=dL2./dV;
dHv=dH./dV;
dniuv=dniu./dV;

%figure(1)
%plot(sita(1:n-1),dU1v);
%figure(2)
%plot(sita(1:n-1),dU2v);
%figure(3)
%plot(sita(1:n-1),dU3v);
%figure(4);
%plot(sita(1:n-1),dniuv)
%figure(5);
%plot(sita(1,n-1),dU1v+dU2v+dU3v+dHv)

%}

%************************************************************************************
%画图看看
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
