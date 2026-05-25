load('data/processed.mat');
places = categories(TT.Place);
X = [TT.PM25, TT.PM10, TT.LogRatio];

% Split 50/50 Train/Test
trainIdx = []; testIdx = [];
for i = 1:length(places)
    pIdx = find(TT.Place == places{i});
    mid = floor(length(pIdx)/2);
    trainIdx = [trainIdx; pIdx(1:mid)];
    testIdx = [testIdx; pIdx(mid+1:end)];
end

% Build models and Visualize Zones
figure('Name', 'Step 4: Environmental Fingerprint Territories'); hold on; grid on;
clrs = lines(length(places));

for i = 1:length(places)
    idx_p = intersect(trainIdx, find(TT.Place == places{i}));
    trainData = X(idx_p, :);
    models(i).mu = mean(trainData);
    models(i).S = cov(trainData);
    
    % Plot raw data and 3D fingerprint zone (ellipsoid)
    scatter3(trainData(:,1), trainData(:,2), trainData(:,3), 10, clrs(i,:), 'filled', 'MarkerFaceAlpha', 0.2);
    drawSignatureEllipse(models(i).mu, models(i).S, clrs(i,:));
end

% Blind Classification
X_blind = X(testIdx, :);
dists = zeros(length(testIdx), length(places));
for i = 1:length(places)
    dists(:,i) = getMahalDistance(X_blind, models(i).mu, models(i).S);
end
[~, p_idx] = min(dists, [], 2);
actual = TT.Place(testIdx);
predicted = categorical(places(p_idx));

% Fix: Convert 'order' to cellstr to avoid table crash
[C, order] = confusionmat(actual, predicted);
T_res = array2table(C, 'RowNames', cellstr(order), 'VariableNames', cellstr(order));

fprintf('\n--- BLIND TEST RESULTS ---\n');
fprintf('Recognition Accuracy: %.2f%%\n', (sum(actual == predicted)/length(actual))*100);
disp(T_res);

figure('Name', 'Step 4: Confusion Matrix');
heatmap(cellstr(order), cellstr(order), C);
title('Recognition Engine: Actual vs Predicted');
xlabel('Predicted'); ylabel('Actual');