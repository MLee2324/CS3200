% Given Code
m = 1000;
d = zeros(m,1);
for i = 1:m
    d(i) = 0.5 + sqrt(i);
end

A = diag(ones(m-100,1),-100) + diag(ones(m-1,1),-1) + diag(d) + ...
    diag(ones(m-1,1),1) + diag(ones(m-100,1),100);
b = ones(m,1);

% Power Method
tolerance = 1e-6;
success = 0;
x_prev = ones(m,1) / norm(ones(m,1), inf);
max_iter = 3000;
lam_values = zeros(max_iter,1);

for k = 1:max_iter
    y = A * x_prev;
    x = y / norm(y, inf);

    lam = (x' * A * x) / (x' * x);
    lam_values(k) = lam;

    residual = norm(x - x_prev, inf); 
    fprintf('Power Method iter %3d residual = %.6e\n', k, residual);

if residual < tolerance
    success = 1;
    break; 
end

x_prev = x;
end

lam_values = lam_values(1:k);

if success == 0
    fprintf('Power method failed to converge in 100 iterations \n');
else
    fprintf('Converged in %i iters \n Eigen Vector is [%e , %e ]^T value is %e\n',k,x(1),x(2),lam);
end

%Plot
figure;
plot(1:length(lam_values), lam_values, '-o', 'LineWidth', 2);
xlabel('Iteration');
ylabel('Estimated Largest Eigenvalue');
title('Power Method Convergence');
grid on;
