%图像去畸变并保存
% 读取待去畸变的图像
%inputImage = imread('c:\Users\ye\Desktop\8mm\2023-04-13_19_17_44_519.jpg');  % 替换为你的图像文件路
% 使用 cameraParams 进行去畸变
%undistortedImage = undistortImage(inputImage, cameraParams);
% 显示去畸变后的图像
%imshow(undistortedImage);
%title('Undistorted Image');
% 保存去畸变后的图像
%imwrite(undistortedImage, 'c:\Users\ye\Desktop\82mm\2023-04-13_19_17_44_519.jpg');
% 1. 创建一个文件夹用于保存去畸变后的图像
outputFolder = 'C:\Users\ye\Desktop\undistorted_images';
if ~exist(outputFolder, 'dir')
    mkdir(outputFolder);
end

% 2. 列出包含待处理图像的文件夹中的所有图像文件
imageFiles = dir('C:\Users\ye\Desktop\8mm\*.jpg');  % 替换为你的图像文件夹路径和文件扩展名
% 加载相机参数 (cameraParams) 这里假设你已经有了相机参数
% 3. 针对每个图像执行去畸变角点识别并保存
for i = 1:numel(imageFiles)
    % 读取图像
    image = imread(fullfile(imageFiles(i).folder, imageFiles(i).name));
    % 使用相机参数进行去畸变
    undistortedImage = undistortImage(image, cameraParams);
    [imagePoints, boardSize] = detectCheckerboardPoints(undistortedImage);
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


