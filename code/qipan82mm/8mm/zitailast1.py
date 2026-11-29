#姿态last
#首先获得去畸变的和角点识别的图像并将其保存在一个文件夹中
import cv2
import numpy as np
import glob
import os
import pandas as pd

# w h分别是棋盘格模板长边和短边规格（角点个数）
w = 11
h = 8

# 世界坐标系中的棋盘格点,例如(0,0,0), (1,0,0), (2,0,0) ....,(8,5,0)，去掉Z坐标，记为二维矩阵，认为在棋盘格这个平面上Z=0
objp = np.zeros((w * h, 3), np.float32)  # 构造0矩阵，88行3列，用于存放角点的世界坐标
objp[:, :2] = np.mgrid[0:w, 0:h].T.reshape(-1, 2)  # 三维网格坐标划分
worldpoint = objp * 20  # 棋盘格的宽度为15mm (array(70,3))

# 读取图像，解决imread不能读取中文路径的问题
def cv_imread(filePath):
    cv_img = cv2.imdecode(np.fromfile(filePath, dtype=np.uint8), -1)
    # imdecode读取的是rgb，如果后续需要opencv处理的话，需要转换成bgr，转换后图片颜色会变化
    # cv_img = cv2.cvtColor(cv_img, cv2.COLOR_RGB2BGR)
    return cv_img

#相机的内参数矩阵
#Camera_intrinsic_8mm = {
#    "mtx": np.array([[1.87555967e+04, 0.00000000e+00, 8.39266081e+02],
#                     [0.00000000e+00, 1.87289720e+04, 6.02149175e+02],
#                     [0.00000000e+00, 0.00000000e+00, 1.00000000e+00]],
#                    dtype=np.double),
#    "dist": np.array([[-1.24088107e+00, 1.78384607e+02, -7.89396744e-03, 2.33007488e-03, 4.51700639e-01]], dtype=np.double),
#}
mtx=np.array([[3.46488046e+03, 0.00000000e+00, 9.14601111e+02],
              [0.00000000e+00, 3.45760404e+03, 5.75139757e+02],
              [0.00000000e+00, 0.00000000e+00, 1.00000000e+00]],
             dtype=np.double)
dist=np.array([[-0.05130096,  0.3956427,   0.00127959, -0.00211732,  0.42229303]], dtype=np.double)
#读取文件夹下的图片，对图片去畸变处理
# 图像文件夹路径
images = glob.glob('c:/Users/ye/Desktop/qipan/biao/*.jpg')
# 图像文件夹路径
# 指定要保存的文件夹路径
output_folder = 'c:/Users/ye/Desktop/try44'  # 替换成你希望保存图像的文件夹路径
# 确保输出文件夹存在，如果不存在就创建它
if not os.path.exists(output_folder):
    os.makedirs(output_folder)

imagepointsall=[]
Rall=[]
tall=[]
objpoints=[]
for fname in images:
    image = cv2.imread(fname)

    # 去畸变处理
    undistorted_image = cv2.undistort(image, mtx, dist)
    
    # 获取文件名，然后将它拼接到输出文件夹路径
    filename = os.path.basename(fname)
    output_filename = os.path.join(output_folder, filename)
    

    # 可选：显示去畸变处理后的图像
    #cv2.imshow('Undistorted Image', undistorted_image)
    #cv2.waitKey(1000)  # 显示下一张图像前等待一段时间
    #下面是角点识别
    criteria = (cv2.TERM_CRITERIA_EPS + cv2.TERM_CRITERIA_MAX_ITER, 30, 0.001)
    # print(cv2.TERM_CRITERIA_EPS,'',cv2.TERM_CRITERIA_MAX_ITER)

    # w h分别是棋盘格模板长边和短边规格（角点个数）
    w = 11
    h = 8
    # 世界坐标系中的棋盘格点,例如(0,0,0), (1,0,0), (2,0,0) ....,(8,5,0)，去掉Z坐标，记为二维矩阵，认为在棋盘格这个平面上Z=0
    objp = np.zeros((w * h, 3), np.float32)  # 构造0矩阵，88行3列，用于存放角点的世界坐标
    objp[:, :2] = np.mgrid[0:w, 0:h].T.reshape(-1, 2)  # 三维网格坐标划分
    # 储存棋盘格角点的世界坐标和图像坐标对
    gray = cv2.cvtColor(undistorted_image, cv2.COLOR_BGR2GRAY)
    # 粗略找到棋盘格角点 这里找到的是这张图片中角点的亚像素点位置，共11×8 = 88个点，gray必须是8位灰度或者彩色图，（w,h）为角点规模
    ret, corners = cv2.findChessboardCorners(gray, (w, h))
    # 如果找到足够点对，将其存储起来
    if ret:
        # 精确找到角点坐标
        corners = cv2.cornerSubPix(gray, corners, (11, 11), (-1, -1), criteria)
        worldpoint = objp * 20  # 棋盘格的宽度为20mm (array(70,3))
        imagepoint = np.squeeze(corners)  # 将corners降为二维
        (success, rvec, tvec) = cv2.solvePnP(worldpoint, imagepoint, mtx, dist)
        imagepointsall.append(imagepoint)
        objpoints.append(objp)
        Rall.append(rvec)
        tall.append(tvec)
        cv2.drawChessboardCorners(undistorted_image, (w, h), corners, ret)
        cv2.imwrite(output_filename, undistorted_image)
        cv2.imshow('findCorners', undistorted_image)
        cv2.waitKey(10)
cv2.destroyAllWindows()
print(Rall[1])
number=len(tall)
#开始遍历所有的数据，计算重投影误差
# 遍历数据计算每个图片的重投影误差
#下面计算各个图片的欧拉角和位移向量 并将该数据保存在excel文件中 
erro=[]
oula=[]
for i in range(len(objpoints)):
        imgpoints2, _ = cv2.projectPoints(objpoints[i], Rall[i], tall[i], mtx, dist)
        imgpoints2 = np.squeeze(imgpoints2)
        error = cv2.norm(imagepointsall[i], imgpoints2, cv2.NORM_L2) / len(imgpoints2)
        #print(range(len(objpoints)))
        erro.append(error)
        print("total error: ", error)
        rvec_matrix = cv2.Rodrigues(Rall[i])[0]
        proj_matrix = np.hstack((rvec_matrix, Rall[i]))
        eulerAngles = -cv2.decomposeProjectionMatrix(proj_matrix)[6]  # 欧拉角
        pitch, yaw, roll = -eulerAngles[0], eulerAngles[1], eulerAngles[2]
        #euler=[yaw,pitch,roll]
        combined_array = np.concatenate((yaw, pitch, roll))
        oula.append(combined_array)

# 将数据转换为DataFrame
tall= np.squeeze(tall)
df1= pd.DataFrame(oula)
df2=pd.DataFrame(tall)
# 指定要保存的Excel文件名
excel_file = 'C:/Users/ye/Desktop/data2.xlsx'
# 创建一个Excel Writer对象
with pd.ExcelWriter(excel_file) as writer:
    # 将第一个DataFrame保存到第一个工作表
    df1.to_excel(writer, sheet_name='Data1', index=False)
    # 将第二个DataFrame保存到第二个工作表
    df2.to_excel(writer, sheet_name='Data2', index=False)

print(f'Data saved to {excel_file}')


        

