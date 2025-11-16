% Birth rates
b1 = 0.3; b2 = 0.3; b3 = 0.3; b4 = 0.1;

% Death rates
d1 = 0.1; d2 = 0.2; d3 = 0.5;

d4_old = 0.9;
A_old = [
    b1, b2, b3, b4;
    1 - d1, 0, 0, 0;
    0, 1 - d2, 0, 0;
    0, 0, 1 - d3, 1 - d4_old
];

eigen_value = eig(A_old);
largest_eigenvalue = max(abs(eigen_value));
fprintf("The largest eigenvalue of the matrix that describes this model is: %f\n\n", largest_eigenvalue);

% 2. Based upon these eigenvalues, what do you expect to happen to the population eventually?

%Initial vector
P0 = [100; 200; 150; 75];

% Population after 1000 years with d4 = 0.9
P1000_old = A_old^1000 * P0;
fprintf("Population at year 1000 (original model with d4 = 0.9):\n");
fprintf("P1: %.10e\nP2: %.10e\nP3: %.10e\nP4: %.10e\n", P1000_old(1), P1000_old(2), P1000_old(3), P1000_old(4));
fprintf("Total population at year 1000: %.10e\n\n", sum(P1000_old));

% Modified A with d4 = 0.01
d4_new = 0.01;
A_new = [
    b1, b2, b3, b4;
    1 - d1, 0, 0, 0;
    0, 1 - d2, 0, 0;
    0, 0, 1 - d3, 1 - d4_new
];

% Population after 1000 years with d4 = 0.01
P1000_new = A_new^1000 * P0;
fprintf("Population after 1000 years (new model with d4 = 0.01):\n");
fprintf("P1: %.10e\nP2: %.10e\nP3: %.10e\nP4: %.10e\n", P1000_new(1), P1000_new(2), P1000_new(3), P1000_new(4));
fprintf("Total population at year 1000: %.10e\n\n", sum(P1000_new));