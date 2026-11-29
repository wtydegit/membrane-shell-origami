

% 获取重投影误差数据
reprojectionErrors = cameraParams.ReprojectionErrors;
erro=zeros(13,1);
% 计算平均重投影误差
for i=1:13
    for j=1:70
        erro(i)=erro(i)+sqrt(reprojectionErrors(j,1,i)^2+reprojectionErrors(j,2,i)^2);
        sqrt(reprojectionErrors(j,1,i)^2+reprojectionErrors(j,2,i)^2)
    end
end
sumerro=sum(erro)/ numel(cameraParams.ReprojectionErrors);

