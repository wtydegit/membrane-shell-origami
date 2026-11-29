%将前面求的K值带入然后算
A = [dU1v.'; dU2v.'; dU3v.';dU4v.';dU5v.';dHv.';dU6v.'];
A=A.';
plot(qi,wan,'*')
hold on
plot(A*K,sita(1:n-1))
legend('data','理论模型')
ylabel('弯曲角/°')
xlabel("△P/kPa")