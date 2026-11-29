%测试2，验证刚刚计算的高度，是不是正确的，看看是不是最接近的
hce=0:0.01:25;
b=25;
x1_1=[-b/2,-b/2,0];
x2_1=[b/2,-b/2,0];
x3_1=[-b/2,b/2,0];
x4_1=[b/2,b/2,0];
%初始x5x6x7x8的位置
x10=[-b/2,-b/2,b];
x20=[b/2,-b/2,b];
x30=[-b/2,b/2,b];
x40=[b/2,b/2,b];
%旋转规则，上表面中心点保持不动进行旋转
%theta=50*pi/180;
%R = [cos(theta),-sin(theta),0;
 %    sin(theta),cos(theta),0;
 %    0,0,1];
 %x5ce=x10*R;
 %x5li=x10*R;
 %n=b/(tan(theta/2)+1);
 %n=b/2*sqrt(2)*sin(theta)/sin(135*pi/180-theta);
 %h=sqrt(b^2-n^2);
 
% x5li(3)=h;
 %min=25;
 theta=0:0.01:90;
 theta=theta*pi/180;
 hmin=zeros(1,9001);
 for j=1:9001
     R = [cos(theta(j)),-sin(theta(j)),0;
         sin(theta(j)),cos(theta(j)),0;
         0,0,1];
     x5ce=x10*R;
     min=99;
     for i=1:2501
       x5ce(3)=hce(i);
       bian=norm(x5ce-x1_1);
       if(abs(bian-b)<min)
         min=abs(bian-b);
         hmin(j)=hce(i);
       end
     end
 end     

 plot(theta*180/pi,hmin)
