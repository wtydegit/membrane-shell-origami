%姿态获取及位置信息last
%首先是建立世界坐标系下的棋盘格信息
% 生成棋盘格角点的世界坐标
squareSize = 20;  % 棋盘格的网格单位大小，可以根据实际情况调整
boardSize=[9,12];
worldPoints= generateCheckerboardPoints(boardSize, squareSize);
% 绘制生成的棋盘格角点
figure(1);
plot(worldPoints(:, 1), worldPoints(:, 2), 'ro', 'MarkerSize', 10);
grid on;
title('Generated Checkerboard Points');
xlabel('X (mm)');
ylabel('Y (mm)');
%批量识别角点信息并将信息保存在imagePoints，并将角点图片保存在一个文件夹中，并计算每张图像的重投影误差
outputFolder = 'C:\Users\ye\Desktop\zitaiimages';
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end
imageFiles = dir('C:\Users\ye\Desktop\qipan\biao\*.jpg');  % 替换为你的图像文件夹路径和文件扩展名
% 加载相机参数 (cameraParams) 这里假设你已经有了相机参数
% 3. 针对每个图像执行去畸变角点识别并保存
 numImages=numel(imageFiles);
imagePointsall =zeros(88,2, numImages);
cameraPoints=zeros(88,2, numImages);
boardSize = zeros(1, 2, numImages);
Rall=zeros(3,3, numImages);
tall=zeros(numImages,3);
for i = 1:numel(imageFiles)
    % 读取图像
    image = imread(fullfile(imageFiles(i).folder, imageFiles(i).name));
    % 使用相机参数进行去畸变
    undistortedImage = undistortImage(image, cameraParams);
    [imagePoints, boardSize(:,:,i)] = detectCheckerboardPoints(undistortedImage);
    [R, t] = extrinsics(imagePoints, worldPoints,  cameraParams);
    Rall(:,:,i)=R;
    tall(i,:)=t;
    imagePointsall(:,:,i)=imagePoints;
    % 如果成功检测到角点，保存图像
    if ~isempty(imagePoints)
        annotatedImage = insertMarker(undistortedImage, imagePoints, 'o', 'size', 2, 'color', 'r');
         % 构建保存路径和文件名
        [~, imageName, imageExt] = fileparts(imageFiles(i).name);
        outputFilePath = fullfile(outputFolder, [imageName '_undistorted' imageExt]);
         % 保存去畸变后的图像
        imwrite(annotatedImage, outputFilePath);
    end
end
%计算每张图片的重投影误差
erro=zeros(12,1);
for i=1:numel(imageFiles)
    cameraPoints(:,:,i)= pointsToWorld(cameraParams, Rall(:,:,i), tall(i,:), imagePointsall(:,:,i));
    for j =1:70
        erro(i)=erro(i)+sqrt((cameraPoints(j,1,i)-worldPoints(j,1))^2+(cameraPoints(j,2,i)-worldPoints(j,2))^2);
    end
end
erro=erro/70;

%获得每张图片的欧拉角
% 计算欧拉角（Yaw、Pitch和Roll）和位移
eu=zeros(numel(imageFiles),3);
for i=1:numel(imageFiles)
    eu(i,:) = rotm2eul(Rall(:,:,i));
end
eu=rad2deg(eu);