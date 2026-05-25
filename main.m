clear; clc; close all;
addpath('functions');
addpath('scripts');
warning('off', 'all'); 

run('step1_import.m');
run('step2_statistics.m');
run('step3_pca_clustering.m');
run('step4_blind_test.m');