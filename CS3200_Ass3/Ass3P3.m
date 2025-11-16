%% Steepest Descent example
A = randi([1,1000],2,2);
b = randi([1,1000],2,1);
x = [0 0]';
d = b;
normVal = Inf;
alpha = 0.0;
itr = 0;
tol = 0.1e-3;
x_history = x';

%% Algorithm: Steepest Descent%%
fprintf(' %i %6.3f %6.3f %6.3f %6.3f %6.3f \n', itr, x(1), x(2), d(1), d(2), alpha);

while normVal > tol
    xold = x;
    y = A * d;
    alpha = (d' * d) / (d' * y);
    x = x + alpha * d;
    d = d - alpha * y;
    itr = itr + 1;
    normVal = norm(xold - x);
    
    x_history = [x_history ; x'];
    fprintf(' %i %6.3f %6.3f %6.3f %6.3f %6.3f \n', itr, x(1), x(2), d(1), d(2), alpha);
end

%%
fprintf('Solution of the system is : \n%f %f\n residual %f %f\n in %d iterations\n', x, d, itr);

figure;
plot(x_history(:,1), x_history(:,2), '--o', 'LineWidth', 2);
xlabel('x_1');
ylabel('x_2');
title('Steepest Descent Progress');
grid on;
hold on;

x_exact = A\b;
plot(x_exact(1), x_exact(2), 'ro', markersize = 12, linewidth = 3);
legend('Steepest descent path','Exact Solution');
disp('Exact solution:');
disp(x_exact);
