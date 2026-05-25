opts = detectImportOptions('data/data.csv');
opts.VariableNamingRule = 'preserve';
rawT = readtable('data/data.csv', opts);
if ismember('PM2_5', rawT.Properties.VariableNames), rawT.Properties.VariableNames{'PM2_5'} = 'PM25'; end
if ismember('PM2.5', rawT.Properties.VariableNames), rawT.Properties.VariableNames{'PM2.5'} = 'PM25'; end

rawT.Timestamp = datetime(rawT.Timestamp, 'InputFormat', 'yyyy-MM-dd HH:mm:ss');
rawT.Place = categorical(rawT.Place);
TT = table2timetable(rawT);
TT.LogRatio = computeLogRatio(TT.PM25, TT.PM10);
dataMat = [TT.PM25, TT.PM10, TT.LogRatio];
[Z, ~, ~] = zscore(dataMat);
save('data/processed.mat', 'TT', 'Z');
disp('Step 1: Data imported. Timetable and Ratio engineered.');