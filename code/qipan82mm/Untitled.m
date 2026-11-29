%全运动模块的运动学
b=25;
x10=[0,0,0];
x20=[b,0,0];
x30=[0,b,0];
x40=[b,b,0];
x50=[0,b/2,0];
x60=[b,b/2,0];
x0=[x10;x20;x30;x40;x50;x60];
edges=[1,2;1,5;2,6;5,3;3,4;6,4];
%lines(edges,x0)






%****************************************************************************************************************************
%空间线条
function lines(edges,nodes)
% 绘制线条
figure;
hold on;
for i = 1:size(edges, 1)
    start_node = nodes(edges(i, 1), :);
    end_node = nodes(edges(i, 2), :);
    plot3([start_node(1), end_node(1)], [start_node(2), end_node(2)], [start_node(3), end_node(3)], 'b');
end
% 设置坐标轴标签
xlabel('X轴');
ylabel('Y轴');
zlabel('Z轴');
% 设置图形标题
title('空间线条');
end
