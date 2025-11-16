%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% README - Assignment 5
% Author: [Matthew Lee]
% Course: [CS3200]
% Instructor: [Martin Berzins]
% Date: [April 18, 2025]
%
% This assignment contains 4 problems. Each one uses MATLAB to
% perform numerical computations involving matrices, eigenvalues,
% SVD, interpolation, and more.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Problem 1: Species Survival Modeling
% - Builds a Leslie matrix using given birth and death rates.
% - Computes the largest eigenvalue of the matrix.
% - Simulates population changes over 1000 years.
% - Evaluates long-term trends.
% - Modifies the death rate of the oldest group and compares results.

%% Problem 2: PageRank
% - Applies the original Google PageRank method.
% - Handles dangling nodes by replacing empty columns.
% - Compares PageRank results with and without the fix.
% - Verifies whether a given ranking matches the fixed method.

%% Problem 3: Matrix Completion Using Iterative SVD
% - Loads a 25x25 user rating matrix from 'Assign4_23_ex2.m'.
% - Applies Iterative SVD to fill in missing values.
% - Tests different numbers of singular values (1 through 10).
% - Selects the best number of singular values based on rating distribution.
% - Removes negative values from the final matrix.

%% Problem 4: Function Interpolation
% File: Problem4_Interpolation.m
% - Interpolates exp(x) on [0, 2] using:
%   - Vandermonde method
%   - Cubic spline (`spline`)
%   - polyinterp (Lagrange-based)
% - Uses both evenly spaced and Chebyshev spaced nodes.
% - Measures error using 2-norm and infinity norm.
% - Measures performance using tic/toc.
% - Plots errors and computation time for comparison.

%%