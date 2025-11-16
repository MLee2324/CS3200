% No dangling nodes
A_unfixed = zeros(12);

A_unfixed(2,1) = 1/3;
A_unfixed(3,1) = 1/3; 
A_unfixed(4,1) = 1/3; 
A_unfixed(1,2) = 1;
A_unfixed(1,3) = 1;
A_unfixed(5,4) = 1/8;   
A_unfixed(6,4) = 1/8;   
A_unfixed(7,4) = 1/8;   
A_unfixed(8,4) = 1/8;   
A_unfixed(9,4) = 1/8;   
A_unfixed(10,4) = 1/8;  
A_unfixed(11,4) = 1/8;  
A_unfixed(12,4) = 1/8; 

%Initialize variable to unfixed
A_fixed = A_unfixed;

% Apply dangling node fix
N = 12;
for j = 1:N
    if sum(A_fixed(:,j)) == 0
        A_fixed(:,j) = 1/N;
    end
end

% Google PageRank Algorithm
function r = pagerank(A, d, epsilon)
    N = size(A, 1);
    r = ones(N,1) / N;
    teleport = (1 - d) / N;
    delta = 1;
    while delta > epsilon
        r_new = d * A * r + teleport;
        delta = norm(r_new - r, 1);
        r = r_new;
    end
    r = r / sum(r);
end

d = 0.85;
epsilon = 1e-8;

%Display Result
r_fixed = pagerank(A_fixed, d, epsilon);
r_unfixed = pagerank(A_unfixed, d, epsilon);
disp("With Dangling Node Fix:")
disp(r_fixed)
disp("Without Dangling Node Fix:")
disp(r_unfixed)
