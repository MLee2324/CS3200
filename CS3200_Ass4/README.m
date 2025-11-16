Numerical Optimization and Linear System Solvers

%% README - MATLAB Scripts Overview

% This project contains implementations of numerical optimization and linear system-solving methods in MATLAB. The methods included are:
%%
% 
% * Newton's Method for solving nonlinear systems.
% * Gradient Descent for optimization.
% * Conjugate Gradient (CG) and Preconditional CG (PCG) for solving larger
% linear systems.
% * Steepest Descent (SD) for solving linear equations.
% * Power Method for computing the dominant eigenvalues.
% 

%% 1. Ass4P1.m
% - Purpose: Demonstrates the difference of Newton's Method and Gradient Descent.
% - Features:
%   - Usage of Jacobian Matrix to find convergence of Newton's Method
%   - Finds Gradient Descent's convergence
%   - Compares the differences: time and number of iterations

%% 2. Ass4P2.m
% - Purpose: To show Newton's method may fail sometimes.
% - Features:
%   - Uses an iterative approach to approximate solutions.
%   - Understanding Newton's method.
%   - Understanding singular and ill-conditioned.

%% 3. Ass4P3.m
% - Purpose: Observing difference from CG, PCG, SD
% - Features:
%   - Implements CG
%   - Implements PCG
%   - Implements SD

%% 4. Ass4P3B.m
% - Purpose: Applying power method to find dominant eigenvalues.
% - Features:
%   - Implements the power method to approximate the dominant eigenvalue of a matrix.
%   - Understanding how power method works.


%% Author:
% - Matthew Lee