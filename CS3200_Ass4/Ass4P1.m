%Starting Guess
starting_guesses = [0.5 -0.5; -0.5 -0.5; -0.5 0.5; 0.5 0.5];
max_iter = 100;
tolerance = 1e-6;
alpha = 0.001;

fprintf('Newton''s Method Results:\n------------------------\n');

%Iterate through matrix
for num = 1:size(starting_guesses,1)
    x = starting_guesses(num, 1); 
    y = starting_guesses(num, 2);

    x_gd = x; 
    y_gd = y;
    fprintf('\nStarting point: x = %.1f, y = %.1f\n', x, y);

%Newton's Method
tic;
for num = 1:max_iter
    f1 = 200*(y-x^2)*(-2*x) + 2*(x-1); f2 = 200*(y-x^2);
    Df1_dx = -400*y + 1200*x^2 + 2; 
    Df1_dy = -400*x;
    Df2_dx = -400*x; 
    Df2_dy = 200;
    F = [f1; f2]; 
    J = [Df1_dx, Df1_dy; Df2_dx, Df2_dy];

if norm(F) < tolerance
    fprintf('Newton''s Method Converged in %d iterations: x = %.6f, y = %.6f\n', num, x, y);
break;
end

delta = J \ -F;
x = x + delta(1); 
y = y + delta(2);

end

newton_time = toc;

if num == max_iter
    fprintf('Newton''s Method did not converge within %d iterations. Final point: x = %.6f, y = %.6f\n', max_iter, x, y);
end

tic;
converged_gd = false;
for iter_gd = 1:max_iter
    f1_gd = 200*(y_gd - x_gd^2)*(-2*x_gd) + 2*(x_gd - 1);
    f2_gd = 200*(y_gd - x_gd^2);
    grad_F = [f1_gd; f2_gd];

if norm(grad_F) < tolerance
    fprintf('Gradient Descent Converged in %d iterations: x = %.6f, y = %.6f\n', iter_gd, x_gd, y_gd);
    converged_gd = true;
break;
end

new = alpha * grad_F;
x_gd = x_gd - new(1); 
y_gd = y_gd - new(2);
end

gd_time = toc;
if ~converged_gd
    fprintf('Gradient Descent did not converge within %d iterations. Final point: x = %.6f, y = %.6f\n', max_iter, x_gd, y_gd);
end

fprintf('\nComparison between Newton''s Method and Gradient Descent:\n');
fprintf('Final Newton''s Method Point: x = %.6f, y = %.6f\n', x, y);
fprintf('Final Gradient Descent Point: x = %.6f, y = %.6f\n', x_gd, y_gd);
fprintf('Newton''s Method Time: %.6f seconds, Iterations: %d\n', newton_time, num);
fprintf('Gradient Descent Time: %.6f seconds, Iterations: %d\n', gd_time, iter_gd);
fprintf('----------------------------------------------------------\n');
end
