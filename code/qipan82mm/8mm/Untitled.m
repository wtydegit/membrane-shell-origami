%位姿解算
% 步骤1: 加载相机标定数据
%load('cameraParams.mat'); % 加载之前保存的相机标定参数

% 步骤2: 从新图像中检测棋盘格角点
imageFile = 'c:\Users\ye\Desktop\8mm\2023-04-13_19_17_44_519.jpg'; % 替换为你的新图像文件
I = imread(imageFile); % 读取新图像
[imagePoints, boardSize] = detectCheckerboardPoints(I);

% 步骤3: 计算外参矩阵
% 生成棋盘格角点的世界坐标
squareSize = 20;  % 棋盘格的网格单位大小，可以根据实际情况调整
boardSize=[8,11];
worldPoints= generateCheckerboardPoints(boardSize, squareSize);
[R, t] = extrinsics(imagePoints, worldPoints, cameraParams);

% 步骤4: 计算棋盘格在相机坐标系中的位姿
% 假设棋盘格上的某个点在世界坐标系中的坐标为 (X, Y, Z)
X=0;
Y=0;
Z=0;
P_world = [X;Y;Z]; % 在世界坐标系中的坐标，加上1作为齐次坐标
P_camera = R * P_world + t.'; % 使用外参矩阵计算在相机坐标系中的坐标

% 步骤5: 可视化位姿
% 输出棋盘格在相机坐标系中的位姿
disp('Chessboard Pose in Camera Coordinates:');
disp(['X: ', num2str(P_camera(1))]);
disp(['Y: ', num2str(P_camera(2))]);
disp(['Z: ', num2str(P_camera(3))]);

% 可视化棋盘格角点和相机位姿
figure;
imshow(I);
hold on;
plot(imagePoints(:, 1), imagePoints(:, 2), 'go');
title('Detected Checkerboard Points');
hold off;

%获得欧拉角
% 假设你已经有了相机位姿信息 R 和 t
% R 是相机的旋转矩阵
% t 是相机的平移向量

% 使用 eul2rotm 函数将旋转矩阵 R 转换为欧拉角
eulerAngles = rotm2eul(R, 'ZYX');  % 这里假设旋转顺序为 'XYZ'

% eulerAngles 包含了相机的欧拉角，按顺序为 [roll, pitch, yaw]
% 注意：欧拉角的单位通常是弧度

% 将弧度转换为度数（可选）
eulerAngles_degrees = rad2deg(eulerAngles);

% 打印欧拉角
disp('Camera Euler Angles (XYZ order):');
disp(['Roll: ' num2str(eulerAngles_degrees(1)) ' degrees']);
disp(['Pitch: ' num2str(eulerAngles_degrees(2)) ' degrees']);
disp(['Yaw: ' num2str(eulerAngles_degrees(3)) ' degrees']);


% 假设你已经有了相机位姿信息 R 和 t
% 也假设你已经检测到了棋盘格的图像角点 imagePoints

% 转换棋盘格角点到相机坐标系
numPoints = size(imagePoints, 1);
cameraPoints = zeros(numPoints, 3);

for i = 1:numPoints
    imagePoints(i, 3)=0;
    P_camera =  (imagePoints(i, :) - t)*inv(R); % 从图像坐标系到相机坐标系的转换
    cameraPoints(i, :) = P_camera;
end

% 绘制棋盘格点
figure;
plot3(cameraPoints(:, 1), cameraPoints(:, 2), cameraPoints(:, 3), 'ro');
hold on;

% 绘制相机坐标系的坐标轴
origin = [0; 0; 0];
x_axis = [0.1; 0; 0]; % X轴
y_axis = [0; 0.1; 0]; % Y轴
z_axis = [0; 0; 0.1]; % Z轴

% 绘制坐标轴线
quiver3(origin(1), origin(2), origin(3), x_axis(1), x_axis(2), x_axis(3), 'r', 'LineWidth', 2);
quiver3(origin(1), origin(2), origin(3), y_axis(1), y_axis(2), y_axis(3), 'g', 'LineWidth', 2);
quiver3(origin(1), origin(2), origin(3), z_axis(1), z_axis(2), z_axis(3), 'b', 'LineWidth', 2);

xlabel('X (Camera)');
ylabel('Y (Camera)');
zlabel('Z (Camera)');
title('Chessboard Pose in Camera Coordinate System');
axis equal;
grid on;
hold off;





