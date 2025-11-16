n_values = [4, 8, 16, 64, 128]; 
con_Num = zeros(size(n_values)); 
con_Num_est = zeros(size(n_values)); 
error_threshold = 1e-8;   % Single precision
error = zeros(size(n_values)); 

for i = 1:max(n_values)
    
    H = hilb(i);
    con_Num_est(i) = cond(H);  % Estimated conditional number
    
    invH = invhilb(i);
    con_Num(i) = norm(H) * norm(invH);  % Actual conditional number
    
    I = H * invH;
    true_I = eye(i);

    error(i) = norm(I - true_I, 'fro');  % Corrected error computation

    fprintf('  Actual Condition Number: %e\n', con_Num_est(i));
    fprintf('  Estimated Condition Number: %e\n', con_Num(i));
    fprintf('  Error: %e\n\n', error(i));

    if error(i) > error_threshold
        fprintf('N value stopped: %d\n', i);
    end
end

grid on
semilogy(1:max(n_values),con_Num,'r-o');
hold on
semilogy(1:max(n_values),con_Num_est,'b-o');
xlabel('n values')
ylabel('Condition Number')
legend('Actual Conditional Number','Estimated Conditional Number','Location', 'northwest')
title('Condition Number Comparison for Hilbert Matrices')

figure;
semilogy(1:max(n_values),error, 'g-x');
xlabel('n values')
ylabel('Error')
title('Error estimation')


% Solve ill-conditioned system of equations in double and extended precision:
digit_precision = [16,32,64,128,256];
compute_time = zeros(length(n_values), length(digit_precision));
residual_norm = zeros(length(n_values), length(digit_precision));

for i = 1:length(n_values) 
    A = hilb(n_values(i));
    b = rand(n_values(i), 1);

    x = A\b;
    residual_norm(i, 1) = norm(A*x - b, 1) / (norm(A, 1) * norm(b, 1));  % Computed solution residual norm

for j = 2:length(digit_precision)
    digits(digit_precision(j));  
    tic;
    x = vpa(A) \ vpa(b);  % Solve with extended precision
    compute_time(i, j) = toc;  
    r = vpa(A*x-b);
    residual_norm(i, j) = double(norm(r, 1) / (norm(A, 1) * norm(b, 1)));  
end
end

% Display computation time table
T_compute_time = table(digit_precision', compute_time(1,:)', compute_time(2,:)', compute_time(3,:)', compute_time(4,:)', compute_time(5,:)', 'VariableNames', {'Precision', 'n=4', 'n=8', 'n=16', 'n=64', 'n=128'});
disp('Computation Time Table:');
disp(T_compute_time);

% Display scaled residual norms table for vpa
T_residual_norm = table(digit_precision', residual_norm(1,:)', residual_norm(2,:)', residual_norm(3,:)', residual_norm(4,:)', residual_norm(5,:)', 'VariableNames', {'Precision', 'n=4', 'n=8', 'n=16', 'n=64', 'n=128'});
disp('Scaled Residual Norm Table:');
disp(T_residual_norm);

% Display the number of digits for each n value based on the precision level
fprintf('Precision level required to achieve a scaled residual norm <= 1e-16:\n');

for i = 1:length(n_values)
for j = 1:max(digit_precision)
    if residual_norm(i, j) <= 1e-16
        fprintf('For n = %d, %d digits of precision is sufficient.\n', n_values(i), digit_precision(j));
        break;
    end
end
end

% Plot Computation Time vs Precision
figure;
semilogy(digit_precision, compute_time(1, :), 'r-o');  % n = 4
hold on;
semilogy(digit_precision, compute_time(2, :), 'g-o');  % n = 8
semilogy(digit_precision, compute_time(3, :), 'b-o');  % n = 16
semilogy(digit_precision, compute_time(4, :), 'm-o');  % n = 64
semilogy(digit_precision, compute_time(5, :), 'k-o');  % n = 128
xlabel('Digits of Precision');
ylabel('Computation Time (s)');
legend({'n = 4', 'n = 8', 'n = 16', 'n = 64', 'n = 128'}, 'Location', 'northeast');
title('Computation Time vs Precision for Different n Values');

% Plot Residual Norm vs Precision
figure;
semilogy(digit_precision, residual_norm(1, :), 'r-o');  % n = 4
hold on;
semilogy(digit_precision, residual_norm(2, :), 'g-o');  % n = 8
semilogy(digit_precision, residual_norm(3, :), 'b-o');  % n = 16
semilogy(digit_precision, residual_norm(4, :), 'm-o');  % n = 64
semilogy(digit_precision, residual_norm(5, :), 'k-o');  % n = 128
xlabel('Digits of Precision');
ylabel('Residual Norm');
legend({'n = 4', 'n = 8', 'n = 16', 'n = 64', 'n = 128'}, 'Location', 'northeast');
title('Residual Norm vs Precision for Different n Values');

