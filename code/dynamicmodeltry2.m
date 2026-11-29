%计算
%ka，kb，kh
A = [U1.'; U2.';U3.';U4.'];%; ; dU2v.'
A=A.';
B = V.*qiya*1000+H;

% 定义目标函数
fun = @(K) A * K - B;
% 初始系数猜测值
initialGuess = zeros(4,1);

% 使用 lsqnonlin 求解最小二乘问题
options = optimset('Display', 'iter'); % 选择是否显示迭代信息
K = lsqnonlin(fun, initialGuess, [], [], options);

% K 中存储了最小二乘法求得的系数 K1, K2, K3, K4, K5, K6
disp('最小二乘法求得的系数 K:');
disp(K);

plot(qi,ya,'*')
hold on
plot(A*K./V/1000,h*1000)

legend('data','理论模型')
ylabel("高度/mm")
xlabel("△P/kPa")

%figure(2)
%plot(A*K,sita,qiya,sita)
%又要倒着退出来