A = [ 0 0 0 0 4 5 0 0 4 0 3 0 0 0 0 2 0 0 4 0 2 0 0 0 4;
0 0 4 0 0 0 0 0 0 3 0 0 0 0 0 0 5 1 0 0 0 0 0 0 0;
0 5 0 4 0 0 4 0 0 0 0 0 3 0 5 0 0 0 0 0 0 0 0 0 0;
0 0 0 0 0 0 0 0 0 0 0 5 0 0 0 0 0 0 4 0 2 0 0 0 0;
0 0 0 0 0 0 5 0 0 4 5 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
0 0 0 0 0 0 0 0 0 0 0 4 0 0 0 0 0 0 0 0 0 0 0 0 5;
2 4 0 0 0 0 0 0 0 0 5 0 0 0 0 0 0 2 0 0 0 0 0 0 0;
0 0 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0;
0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 3 3;
0 0 4 0 0 0 0 0 0 0 0 0 1 0 5 0 0 0 0 0 0 0 0 0 0;
0 5 0 0 0 4 0 0 2 0 5 0 1 5 0 0 0 0 0 4 0 0 0 0 0;
0 0 0 0 3 0 0 3 0 0 0 4 1 0 4 0 4 0 0 0 0 0 0 3 4;
5 0 3 0 0 0 0 0 3 0 0 4 0 0 5 0 0 0 0 0 5 4 0 0 0;
0 0 1 0 0 5 0 0 0 4 0 0 1 0 0 0 0 3 0 0 0 0 3 0 4;
0 0 4 0 0 4 0 0 0 5 0 4 0 5 0 0 4 2 0 0 0 0 0 3 0;
0 0 0 0 0 0 5 0 0 0 0 0 0 0 0 0 0 0 0 0 0 5 0 0 0;
0 0 0 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0 0 4 0 3 4;
0 4 0 0 0 4 0 0 0 0 0 0 2 0 0 0 0 0 0 0 0 0 0 0 0;
0 2 0 0 0 0 4 0 0 0 0 0 1 0 0 4 0 0 0 0 0 0 5 0 0;
1 0 0 0 0 0 0 0 0 0 0 0 0 5 0 0 4 0 0 4 0 0 0 3 3;
0 2 0 0 0 0 0 0 3 0 0 0 1 0 0 4 0 0 0 0 0 4 0 0 0;
0 0 0 0 4 0 0 0 0 4 0 0 5 0 0 2 0 0 0 0 0 0 0 5 4;
0 0 0 0 0 0 0 0 3 0 0 5 0 0 4 0 0 4 0 0 3 0 0 0 4;
4 0 0 0 0 0 0 0 0 3 0 0 0 0 0 0 0 0 0 1 0 0 0 0 1;
0 0 1 0 0 0 0 0 0 2 3 0 0 0 0 0 3 3 0 0 0 0 0 0 0 ];
%
max_iter = 20;
k_range = 1:10;
[orig_rows, orig_cols] = find(A > 0);
original_values = A(A > 0);

original_dist = histcounts(original_values, 0.5:1:5.5, 'Normalization', 'probability');

best_k = 1;
min_diff = inf;
best_A_filled = [];

for k = k_range
    A_filled = A;
    [row, col] = find(A == 0);
    
    for i = 1:max_iter
        [U, S, V] = svd(A_filled);
        A_k = U(:,1:k) * S(1:k,1:k) * V(:,1:k)';
        for j = 1:length(row)
            A_filled(row(j), col(j)) = A_k(row(j), col(j));
        end
    end
    
    A_filled = round(max(min(A_filled, 5), 1)); 
    new_values = A_filled(A == 0);  
    
    % Get distribution of predicted ratings
    new_dist = histcounts(new_values, 0.5:1:5.5, 'Normalization', 'probability');
    
    % Compare with original distribution
    diff = sum(abs(new_dist - original_dist));
    
    if diff < min_diff
        min_diff = diff;
        best_k = k;
        best_A_filled = A_filled;
    end
end

fprintf('Best number of singular values: %d\n', best_k);
disp('Original Matrix (with zeros for missing):');
disp(A);

disp('Completed Matrix (best k):');
disp(best_A_filled);

fprintf('Best number of singular values: %d\n', best_k);
disp('This k gives the predicted rating distribution closest to the original known ratings.');
