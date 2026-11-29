%姿态2主要获得图像中的旋转矩阵和平移矩阵
% 已知实际角点坐标（世界坐标系下）
% 生成棋盘格角点的世界坐标
squareSize = 20;  % 棋盘格的网格单位大小，可以根据实际情况调整
boardSize=[8,11];
worldPoints= generateCheckerboardPoints(boardSize, squareSize);

% 绘制生成的棋盘格角点
figure(1);
plot(worldPoints(:, 1), worldPoints(:, 2), 'ro', 'MarkerSize', 10);
grid on;
title('Generated Checkerboard Points');
xlabel('X (mm)');
ylabel('Y (mm)');

% 识别到的图像角点坐标
imageFile = 'c:\Users\ye\Desktop\8mm\11.jpg'; % 替换为你的新图像文件
I = imread(imageFile); % 读取新图像
[imagePoints, boardSize1] = detectCheckerboardPoints(I);  % I 是你的图像
imageFile2 = 'c:\Users\ye\Desktop\8mm\2023-04-13_19_17_51_182.jpg'; % 替换为你的新图像文件
I2 = imread(imageFile2); % 读取新图像
[imagePoints2, boardSize2] = detectCheckerboardPoints(I2);  % I 是你的图像

figure(2);
imshow(I);
hold on;
plot(imagePoints(:, 1), imagePoints(:, 2), 'go');
title('Detected Checkerboard Points');
hold off;
%上述的坐标的确对应了起来，接下来就是怎么求旋转矩阵

%使用相机参数和已知的实际角点坐标，计算旋转矩阵和平移矩阵
[R1, t1] = extrinsics(imagePoints, worldPoints,  cameraParams);
[R2, t2] = extrinsics(imagePoints2, worldPoints,  cameraParams);

%imagePoints= undistortPoints(imagePoints, cameraParams);
% 将图像坐标转换为相机坐标系
cameraPoints = pointsToWorld(cameraParams, R1, t1, imagePoints);

% 绘制生成的棋盘格角点
figure(3);
plot(cameraPoints(:, 1), cameraPoints(:, 2), 'ro', 'MarkerSize', 10);
grid on;
title('Generated Checkerboard Points');
xlabel('X (mm)');
ylabel('Y (mm)');

%计算这幅图像的重投影误差
erro=0;
for i =1:70
    erro=erro+sqrt((cameraPoints(i,1)-worldPoints(i,1))^2+(cameraPoints(i,2)-worldPoints(i,2))^2);
end
erro=erro/70;

% 计算欧拉角（Yaw、Pitch和Roll）和位移
eul1 = rotm2eul(R1);

% 输出结果
fprintf('欧拉角1 (Yaw, Pitch, Roll)：\n');
fprintf('Yaw: %.2f degrees\n', rad2deg(eul1(1)));
fprintf('Pitch: %.2f degrees\n', rad2deg(eul1(2)));
fprintf('Roll: %.2f degrees\n', rad2deg(eul1(3)));
fprintf('位移1 (X, Y, Z)：\n');
fprintf('X: %.2f units\n', t1(1));
fprintf('Y: %.2f units\n', t1(2));
fprintf('Z: %.2f units\n', t1(3));


