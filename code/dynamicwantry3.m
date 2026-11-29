%进行拟合求出最好的系数k
%ka，kb，kh
A = [dU2v.';dU1v.'+ dU3v.';dU4v.';dU5v.';dHv.'];%dU2v.';
A=A.';
B = qiya(1:n-1);
%B=B-B(1);

% 定义目标函数
fun = @(K) A * K - B;
% 初始系数猜测值
initialGuess = zeros(5,1);

% 使用 lsqnonlin 求解最小二乘问题
options = optimset('Display', 'iter'); % 选择是否显示迭代信息
K = lsqnonlin(fun, initialGuess, [], [], options);

% K 中存储了最小二乘法求得的系数 K1, K2, K3, K4, K5, K6
disp('最小二乘法求得的系数 K:');
disp(K);
%kk=[-0.000128041764179378;-0.000694589000003045;4.86081684608195e-05;1.44976327333443e-05;0.000650763189002502;0];
plot(qi,wan,'*')
hold on
plot(A*K,sita(1:n-1))
legend('data','理论模型')
ylabel('弯曲角/°')
xlabel("△P/kPa")

%figure(2)
%plot(A*K,sita,qiya,sita)
%又要倒着退出来