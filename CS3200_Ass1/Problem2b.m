function digits()
    m = [10, 50, 100, 500];
    for i = 1:length(m)
        fprintf('Computing pi for %d digits:\n', m(i));
        tic;
        n=20;
        syms k;
        p = ((-1)^k * factorial(6*k) * (13591409 + 545140134*k)) / ...
            (factorial(3*k) * factorial(k)^3 * 640320^(3*k + 3/2));
        
        approximate = vpa(symsum(p, k, 0, n-1), m(i));
        approximate_pi = 1 / (12 * approximate);
        
        disp('Actual value of pi:');
        disp(vpa(pi, m(i)));

        disp('Approximate value of pi:');
        disp(approximate_pi);
        
        elapsed_time = toc;
        fprintf('Elapsed time for %d digits: %f seconds \n\n', m(i), elapsed_time);
    end
end
