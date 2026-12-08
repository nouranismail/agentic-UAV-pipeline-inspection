%% Channel settings
channelID = 12397;

%% Read data (Fields: 1=WindDir, 2=WindSpeed, 3=Humidity, 4=Temp, 5=Rain, 6=Pressure, 8=Light)
data = thingSpeakRead(channelID, 'Fields', [1 2 3 4 5 6 8], 'NumPoints', 2000);
% Columns: 1=Dir 2=Wind 3=Hum 4=Temp 5=Rain 6=Pres 7=Light

%% Wind direction is an angle (0 and 360 are the same), so use sin/cos
dirRad = deg2rad(data(:,1));

%% Features from the previous step (t-1) to predict wind speed at step t
X = [data(1:end-1,2), ...                    % WindLag1
    sin(dirRad(1:end-1)), cos(dirRad(1:end-1)), ...
    data(1:end-1,3:7)];                     % Humidity, Temp, Rain, Pressure, Light

y = data(2:end,2);                           % Next wind speed (response)

%% Build the table and remove rows with missing values (one line)
T = rmmissing(array2table([Xre y], 'VariableNames', ...
    {'WindLag1','DirSin','DirCos','Humidity','Temp','Rain','Pressure','Light','NextWind'}));

%% Open Regression Learner
regressionLearner(T, 'NextWind')