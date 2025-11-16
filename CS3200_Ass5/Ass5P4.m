% Setup
n_values = [6, 11, 21, 41, 81, 161, 321, 641];
x_eval = linspace(0, 2, 1001);
y_eval = exp(x_eval);

% Preallocate storage for errors and time
max_err_even = zeros(3, length(n_values));
l2_err_even = zeros(3, length(n_values));
time_even = zeros(3, length(n_values));

max_err_cheb = zeros(3, length(n_values));
l2_err_cheb = zeros(3, length(n_values));
time_cheb = zeros(3, length(n_values));

% Main loop
for i = 1:length(n_values)
    n = n_values(i);
    
    x_even = linspace(0, 2, n);
    y_even = exp(x_even);
    
    % Vandermonde interpolation
    tic;
    ve_v = polyval(polyfit(x_even, y_even, n-1), x_eval);
    time_even(1, i) = toc;
    
    % Spline interpolation
    tic;
    ve_s = spline(x_even, y_even, x_eval);
    time_even(2, i) = toc;
    
    % Polynomial interpolation (Lagrange)
    tic;
    ve_p = zeros(size(x_eval));
    for k = 1:n
        w = ones(size(x_eval));
        for j = [1:k-1, k+1:n]
            w = w .* (x_eval - x_even(j)) / (x_even(k) - x_even(j));
        end
        ve_p = ve_p + w * y_even(k);
    end
    time_even(3, i) = toc;
    
    max_err_even(:, i) = [max(abs(ve_v - y_eval));
                          max(abs(ve_s - y_eval));
                          max(abs(ve_p - y_eval))];
    
    l2_err_even(:, i) = [norm(ve_v - y_eval, 2);
                         norm(ve_s - y_eval, 2);
                         norm(ve_p - y_eval, 2)];
    
    x_cheb = 1 - cos(pi*(0:n-1)/(n-1));  % Recalculate Chebyshev grid for each n
    x_cheb_mapped = x_cheb + 1;  % Scaled to [0,2]
    y_cheb = exp(x_cheb_mapped);
    
    % Vandermonde interpolation
    tic;
    vc_v = polyval(polyfit(x_cheb_mapped, y_cheb, n-1), x_eval);
    time_cheb(1, i) = toc;
    
    % Spline interpolation
    tic;
    vc_s = spline(x_cheb_mapped, y_cheb, x_eval);
    time_cheb(2, i) = toc;
    
    % Polynomial interpolation (Lagrange)
    tic;
    vc_p = zeros(size(x_eval));
    for k = 1:n
        w = ones(size(x_eval));
        for j = [1:k-1, k+1:n]
            w = w .* (x_eval - x_cheb_mapped(j)) / (x_cheb_mapped(k) - x_cheb_mapped(j));
        end
        vc_p = vc_p + w * y_cheb(k);
    end
    time_cheb(3, i) = toc;
    
    max_err_cheb(:, i) = [max(abs(vc_v - y_eval));
                          max(abs(vc_s - y_eval));
                          max(abs(vc_p - y_eval))];
    
    l2_err_cheb(:, i) = [norm(vc_v - y_eval, 2);
                         norm(vc_s - y_eval, 2);
                         norm(vc_p - y_eval, 2)];
end

% Plotting
methods = {'Vandermonde', 'Spline', 'Polyinterp'};

figure(1);
semilogy(n_values, max_err_even', 'LineWidth', 1.5);
title('Figure 1: Max Error on Even Grid');
xlabel('Number of Points'); ylabel('Infinity Norm'); grid on;
legend(methods, 'Location', 'northeast');

figure(2);
semilogy(n_values, l2_err_even', 'LineWidth', 1.5);
title('Figure 2: L2 Error on Even Grid');
xlabel('Number of Points'); ylabel('2-Norm'); grid on;
legend(methods, 'Location', 'northeast');

figure(3);
plot(n_values, time_even', 'LineWidth', 1.5);
title('Figure 3: Time on Even Grid');
xlabel('Number of Points'); ylabel('Seconds'); grid on;
legend(methods, 'Location', 'northwest');

figure(4);
semilogy(n_values, max_err_cheb', 'LineWidth', 1.5);
title('Figure 4: Max Error on Chebyshev Grid');
xlabel('Number of Points'); ylabel('Infinity Norm'); grid on;
legend(methods, 'Location', 'northeast');

figure(5);
semilogy(n_values, l2_err_cheb', 'LineWidth', 1.5);
title('Figure 5: L2 Error on Chebyshev Grid');
xlabel('Number of Points'); ylabel('2-Norm'); grid on;
legend(methods, 'Location', 'northeast');

figure(6);
plot(n_values, time_cheb', 'LineWidth', 1.5);
title('Figure 6: Time on Chebyshev Grid');
xlabel('Number of Points'); ylabel('Seconds'); grid on;
legend(methods, 'Location', 'northwest');