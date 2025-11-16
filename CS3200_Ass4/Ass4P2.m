%Starting Guess
starting_guesses = [1, 0, 0; 0, 1, 0; 0, 0, 1; 1, 1, 0; 1, 0, 1; 0, 1, 1; 1, 1, 1];
max_iter = 100;
tolerance = 1e-6;

fprintf('Newton''s Method Results:\n------------------------\n');

for num = 1:size(starting_guesses,1)
    x = starting_guesses(num, 1); 
    y = starting_guesses(num, 2);
    z = starting_guesses(num,3);
    
    fprintf('\nStarting point: x = %.1f, y = %.1f\n, z = %.1f\n', x, y, z);

for iter_newton = 1:max_iter
    f1 = x^2 + y^2 + z^2 - 1;
    f2 = x + y + z - 1;
    f3 = x - y^2;
    Df1_dx = 2*x;
    Df1_dy = 2*y;
    Df1_dz = 2*z;
    Df2_dx = 1;
    Df2_dy = 1;
    Df2_dz = 1;
    Df3_dx = 1;
    Df3_dy = -2*y;
    Df3_dz = 0;
    F = [f1; f2; f3]; 
    J = [Df1_dx, Df1_dy, Df1_dz; Df2_dx, Df2_dy, Df2_dz; Df3_dx, Df3_dy, Df3_dz];

if norm(F) < tolerance
    fprintf('Newton''s Method Converged in %d iterations: x = %.6f, y = %.6f\n', iter_newton, x, y);
    fprintf('The Jacobian Matrix is singular or ill-conditioned.');
break;
end

delta = J \ -F;
x = x + delta(1); 
y = y + delta(2);
z = z + delta(3);

end
end

