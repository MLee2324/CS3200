B = bucky;
a = ones(size(B));
[L1, U1] = lu(B);
[L2, U2, P] = lu(B);

spy(B);

figure;
subplot(2,2,1);
spy(L1);
title('LU: Lower triangle L');

subplot(2,2,2);
spy(U1);
title('LU: Upper triangle U');

subplot(2,2,3);
spy(L2);
title('LUP: Lower triangle L');

subplot(2,2,4);
spy(U2);
title('LUP: Upper triangle U');

%Value of x
y = L2\(P*a);
x = U2\y;
disp(x);

%To see if near value of zero
dc = B*x-a;
disp(dc);

threshold = 1e-8;
if(norm(dc) < threshold)
    disp('Solution is pretty accurate.');
else
    disp('Solution is incorrect.');
end




