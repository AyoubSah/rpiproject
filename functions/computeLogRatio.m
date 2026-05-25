function lr = computeLogRatio(pm25, pm10)
    lr = log10(pm10 + eps) - log10(pm25 + eps);
end