%Given Code
m = 1000;
for i = 1:m
    d(i) = 0.5 + sqrt(i);
end

A = diag(ones(m-100,1),-100) + diag(ones(m-1,1),-1) + diag(d) + ...
diag(ones(m-1,1),1) + diag(ones(m-100,1),100);
b = ones(m,1);

%CG Example
disp('--- Conjugate Gradient (CG) ---');
v = zeros(m,1);
r = b - A*v;
d = r;
niter = 100;
cg_residuals = zeros(niter,1);
cg_converged = false;

for j = 1:niter
    q = A * d;
    alpha = (r' * r) / (d' * q);
    v = v + alpha * d;
    r_new = r - alpha * q;
    relres = norm(r_new) / norm(b);
    cg_residuals(j) = relres;
fprintf('CG iter %4i residual = %e\n', j, relres);

if relres < 1e-6
    cg_converged = true;
    break;
end

beta = (r_new' * r_new) / (r' * r);
d = r_new + beta * d;
r = r_new;
end

if cg_converged
    fprintf('\nCG converged in %i iterations, final residual = %e\n', j, relres);
end

%PCG Example
disp('--- Preconditioned Conjugate Gradient (PCG) ---');
M = diag(diag(A));
tolerance = 1e-6;
[x_pcg, flag_pcg, relres_pcg, iter_pcg, resvec_pcg] = pcg(A, b, tolerance, niter, M);

for k = 1:iter_pcg
    fprintf('PCG iter %4i residual = %e\n', k, resvec_pcg(k+1));
end

if flag_pcg == 0
fprintf('\nPCG converged in %i iterations, final residual = %e\n', iter_pcg, relres_pcg);
end

%SD Example
disp('--- Steepest Descent (SD) ---');
v_sd = zeros(m,1);
r_sd = b - A*v_sd;
niter_sd = 10000;
sd_residuals = zeros(niter_sd,1);
sd_converged = false;

for k_sd = 1:niter_sd
    q_sd = A * r_sd;
    alpha_sd = (r_sd' * r_sd) / (r_sd' * q_sd);
    v_sd = v_sd + alpha_sd * r_sd;
    r_new_sd = r_sd - alpha_sd * q_sd;
    relres_sd = norm(r_new_sd) / norm(b);
    sd_residuals(k_sd) = relres_sd;
fprintf('Steepest Descent iter %4i residual = %e\n', k_sd, relres_sd);

if relres_sd < 1e-6
    sd_converged = true;
    break;
end

r_sd = r_new_sd;
end

if sd_converged
    fprintf('\nSteepest Descent converged in %i iterations, final residual = %e\n', k_sd, relres_sd);
end

%Plot
figure(1);
validity = find(cg_residuals > 0);
semilogy(validity, cg_residuals(validity), '-o');
xlabel('Iteration'); ylabel('Relative Residual'); title('Conjugate Gradient Convergence');
yline(1e-4, '--r', '1e-4');
yline(1e-6, '--g', '1e-6');
yline(1e-8, '--b', '1e-8');

figure(2);
semilogy(1:iter_pcg, resvec_pcg(2:iter_pcg+1), '-o');
xlabel('Iteration'); ylabel('Relative Residual'); title('Preconditioned Conjugate Gradient Convergence');
yline(1e-4, '--r', '1e-4');
yline(1e-6, '--g', '1e-6');
yline(1e-8, '--b', '1e-8');

figure(3);
semilogy(1:k_sd, sd_residuals(1:k_sd), '-o');
xlabel('Iteration'); ylabel('Relative Residual'); title('Steepest Descent Convergence');
yline(1e-4, '--r', '1e-4');
yline(1e-6, '--g', '1e-6');
yline(1e-8, '--b', '1e-8');