function drawSignatureEllipse(mu, S, col)
    % Draws a 3D Mahalanobis ellipsoid (2-sigma)
    [V, D] = eig(S);
    [X, Y, Z] = sphere(20);
    scale = sqrt(diag(D)) * 2; 
    xyz = V * [X(:)'; Y(:)'; Z(:)'];
    X2 = reshape(xyz(1,:)*scale(1), size(X)) + mu(1);
    Y2 = reshape(xyz(2,:)*scale(2), size(Y)) + mu(2);
    Z2 = reshape(xyz(3,:)*scale(3), size(Z)) + mu(3);
    mesh(X2, Y2, Z2, 'EdgeColor', col, 'FaceAlpha', 0.1, 'EdgeAlpha', 0.3);
end