load('data/processed.mat');
stats = groupsummary(TT, 'Place', {"mean", "std"}, ["PM25", "PM10", "LogRatio"]);
disp('Step 2: Signatures:'); disp(stats);

figure('Name', 'Stat Analysis: Magnitude vs Composition');
subplot(2,1,1); boxchart(TT.Place, TT.PM25); ylabel('PM2.5'); title('Magnitude');
subplot(2,1,2); boxchart(TT.Place, TT.LogRatio); ylabel('LogRatio'); title('Source Composition');

places = categories(TT.Place);
fprintf('\nSpearman Correlation (PM25 vs PM10):\n');
for i = 1:length(places)
    idx = TT.Place == places{i};
    rho = corr(TT.PM25(idx), TT.PM10(idx), 'Type', 'Spearman');
    fprintf('%s: %.4f\n', places{i}, rho);
end