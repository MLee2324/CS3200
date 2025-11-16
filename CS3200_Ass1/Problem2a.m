syms k;
p = ((-1)^k * factorial(6*k) * (13591409 + 545140134*k)) / ...
    (factorial(3*k) * factorial(k)^3 * 640320^(3*k + 3/2));

n = 20;
approximate = vpa(symsum(p, k, 0, n-1));

approximate_pi = 1 / (12 * approximate);

disp('Actual value of pi:');
disp(vpa(pi));

disp('Approximate value of pi:');
disp(vpa(approximate_pi));

