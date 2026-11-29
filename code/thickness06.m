%0.65
L=sqrt(30^2-25^2);
h=linspace(20, 5, 30);
sita=atan(h./L);
sita=180-sita*180/pi;
A=xlsread('E:/0203/thickness2.xlsx');
A=-A*5;
n=30;
num=1:30;
figure(1)
plot(sita,A(:,1),sita,A(:,2),sita,A(:,3),sita,A(:,4),sita,A(:,5),sita,A(:,6),sita,A(:,7));

pp08=polyfit(sita,A(:,1),1);
pp06=polyfit(sita,A(:,2),1);
pp062=polyfit(sita,A(:,3),1);
pp05=polyfit(sita,A(:,4),1);
pp04=polyfit(sita,A(:,5),1);
pp03=polyfit(sita,A(:,6),1);
pp02=polyfit(sita,A(:,7),1);
pp07=polyfit(sita,A(:,8),1);
sita2=130:0.1:163;
val02=polyval(pp02,sita2);
val03=polyval(pp03,sita2);
val04=polyval(pp04,sita2);
val05=polyval(pp05,sita2);
val06=polyval(pp06,sita2);
val062=polyval(pp062,sita2);
val08=polyval(pp08,sita2);
val07=polyval(pp07,sita2);
hold on
plot(sita2,val02,sita2,val03,'b--',sita2,val04,'g--',sita2,val05,sita2,val06,sita2,val08,'m--', 'LineWidth', 0.8)
x=[0.2,0.3,0.4,0.5,0.6,0.8,0.7];
x=x.*x;
K=[pp02(1),pp03(1),pp04(1),pp05(1),pp06(1),pp08(1),pp07(1)];
figure(3)
plot(x,K,'*')
