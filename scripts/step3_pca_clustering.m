load('data/processed.mat');
[coeff, score] = pca(Z);

figure('Name', 'Step 3: Multivariate Separation (PCA)');
biplot(coeff(:,1:2), 'Scores', score(:,1:2), 'Varlabels', {'PM25', 'PM10', 'LogRatio'});
title('PCA Separation: How variables drive the fingerprint');

rng(100); 
idx = kmeans(Z, 3, 'Replicates', 5);
fprintf('\nStep 3 Discovery Score (ARI): %.4f\n', RandIndexFS(double(TT.Place), idx));

figure('Name', 'Step 3: Unsupervised Clusters'); hold on;
clrs = lines(3);
for i = 1:3
    scatter3(Z(idx==i,1), Z(idx==i,2), Z(idx==i,3), 10, clrs(i,:), 'filled');
end
xlabel('PC1'); ylabel('PC2'); zlabel('PC3'); view(3); grid on;
title('Mathematical Clusters (Blind Discovery)');