function d = getMahalDistance(Y, mu, S)
    % Y: matrix of data, mu: mean vector, S: covariance matrix
    dev = Y - mu;
    d = sqrt(diag(dev * (S \ dev')));
end