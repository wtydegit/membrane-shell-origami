%解算所有图片的欧拉角以及位移向量
% 获取图像的数量
numImages = numel(cameraParams.RotationMatrices);

% 初始化一个数组来存储每个图像的欧拉角
eulerAngles = zeros(numImages, 3);

% 遍历每个图像
for i = 1:22
    % 从RotationMatrices中获取旋转矩阵
    R = cameraParams.RotationMatrices(:,:,i);
    
    % 使用旋转矩阵计算欧拉角（使用MATLAB的RotationMatrix解析函数）
    euler = rotm2eul(R, 'XYZ'); % 'ZYX'表示旋转顺序是绕Z、Y和X轴
    eulerAnglesInDegrees = rad2deg(euler);

    
    % 存储欧拉角到数组中
    eulerAngles(i, :) = eulerAnglesInDegrees;
end

% 现在，eulerAngles包含了每个图像的欧拉角
