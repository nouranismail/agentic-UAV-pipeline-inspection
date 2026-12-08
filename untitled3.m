% Official MathWorks weather station channel
channelID = 12397;

% Read 20 recent points from Field 3 (Humidity) and Field 4 (Temperature)
[humidityData, timeStamps] = thingSpeakRead(channelID, 'Fields', 3, 'NumPoints', 20);
[tempData, ~] = thingSpeakRead(channelID, 'Fields', 4, 'NumPoints', 20);

% Build a clean MATLAB table
sensorTable = table(timeStamps, tempData, humidityData, ...
    'VariableNames', {'Time', 'Temperature', 'Humidity'});

% Remove any missing rows
sensorTable = rmmissing(sensorTable);

% Verify size in command window
size(sensorTable)