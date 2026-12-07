
clc;
clear;
close all;

%% FUZZY LOGIC FAN SPEED CONTROLLER

% Input temperature values
temperature = [5; 15; 20; 25; 35];

% Initialize fan speed
fanSpeed = zeros(size(temperature));

%% FUZZY LOGIC CALCULATION

for i = 1:length(temperature)

    T = temperature(i);

    % Membership functions
    Cold = max(0, min(1, (20 - T) / 10));

    Warm = max(0, min((T - 10) / 10, ...
                      (30 - T) / 10));

    Hot = max(0, min(1, (T - 20) / 10));

    % Calculate total membership
    total = Cold + Warm + Hot;

    % Defuzzification using weighted average
    if total > 0
        fanSpeed(i) = ...
            (Cold * 20 + Warm * 50 + Hot * 80) / total;
    else
        fanSpeed(i) = 0;
    end

end

%% DISPLAY RESULTS

disp('FUZZY LOGIC FAN SPEED CONTROLLER');
disp('--------------------------------');

Result = table(temperature, fanSpeed, ...
    'VariableNames', {'Temperature', 'FanSpeed'});

disp(Result);

%% PLOT MEMBERSHIP FUNCTIONS

T = 0:0.2:40;

Cold = max(0, min(1, (20 - T) / 10));

Warm = max(0, min((T - 10) / 10, ...
                  (30 - T) / 10));

Hot = max(0, min(1, (T - 20) / 10));

%% CALCULATE FAN SPEED RESPONSE

total = Cold + Warm + Hot;

resp = (Cold * 20 + Warm * 50 + Hot * 80) ./ total;

%% DISPLAY GRAPHS

figure('Name', 'Fuzzy Logic Fan Controller');

% First graph: Membership functions
subplot(1,2,1);

plot(T, Cold, 'b', 'LineWidth', 2);
hold on;

plot(T, Warm, 'g', 'LineWidth', 2);

plot(T, Hot, 'r', 'LineWidth', 2);

xlabel('Temperature (°C)');
ylabel('Membership Value');

title('Input Membership Functions');

legend('Cold', 'Warm', 'Hot');

grid on;
ylim([0 1.1]);

% Second graph: Fan speed response
subplot(1,2,2);

plot(T, resp, 'm', 'LineWidth', 2);

xlabel('Temperature (°C)');
ylabel('Fan Speed (%)');

title('Fuzzy Logic Controller Output');

grid on;
ylim([0 100]);

%% FAN SPEED OUTPUT

figure('Name', 'Temperature vs Fan Speed');

plot(temperature, fanSpeed, 'ko-', ...
    'LineWidth', 2, ...
    'MarkerSize', 8, ...
    'MarkerFaceColor', 'g');

xlabel('Temperature (°C)');
ylabel('Fan Speed (%)');

title('Temperature vs Fan Speed');

grid on;

disp('--------------------------------');
disp('Fuzzy Logic Controller Executed Successfully!');
