clc;
clear;
close all;

% Solar PV parameters
V = 0:0.5:40;       % Voltage (V)

% Simple PV current model
Isc = 5;            % Short-circuit current (A)
Voc = 40;           % Open-circuit voltage (V)

% Solar irradiance
G = 600;        % Irradiance in W/m^2
G_ref = 1000;    % Reference irradiance

% Adjust current according to irradiance
Isc_G = Isc * (G / G_ref);

I = Isc_G * (1 - (V/Voc).^2);

% Calculate power
P = V .* I;

% Find maximum power point
[Pmax, index] = max(P);
Vmp = V(index);
Imp = I(index);

% Display results
fprintf('Maximum Power = %.2f W\n', Pmax);
fprintf('Voltage at MPP = %.2f V\n', Vmp);
fprintf('Current at MPP = %.2f A\n', Imp);

% Plot P-V curve
figure;
plot(V, P, 'LineWidth', 2);
grid on;
xlabel('Voltage (V)');
ylabel('Power (W)');
title('Solar PV P-V Characteristic');

saveas(gcf, 'PV_Power_Curve.png');
% P&O MPPT Algorithm

Vmppt = 10;          % Initial voltage
step = 0.1;          % Voltage step
iterations = 200;     % Number of iterations

V_track = zeros(1, iterations);
P_track = zeros(1, iterations);

for k = 1:iterations

    % Calculate current at present voltage
    I_mppt = Isc_G * (1 - (Vmppt/Voc)^2);
    
    % Calculate power
    P_mppt = Vmppt * I_mppt;

    % Store values
    V_track(k) = Vmppt;
    P_track(k) = P_mppt;

    % Perturb voltage
    V_test = Vmppt + step;

    % Calculate test current and power
    I_test = Isc_G * (1 - (V_test/Voc)^2);
    P_test = V_test * I_test;

    % P&O decision
    if P_test > P_mppt
        Vmppt = Vmppt + step;
    else
        step = -step;
        Vmppt = Vmppt + step;
    end

end

% Display MPPT result
fprintf('\nP&O MPPT Result\n');
fprintf('Voltage = %.2f V\n', V_track(end));
fprintf('Power = %.2f W\n', P_track(end));

% Plot MPPT tracking
figure;
plot(V_track, P_track, 'o-');
grid on;

xlabel('Voltage (V)');
ylabel('Power (W)');
title('P&O MPPT Tracking');
% DC-DC Boost Converter

Vin = V_track(end);       % PV voltage from MPPT
Vout = 48;                % Desired output voltage

% Calculate duty cycle
D = 1 - (Vin / Vout);

fprintf('\nDC-DC Boost Converter\n');
fprintf('Input Voltage = %.2f V\n', Vin);
fprintf('Output Voltage = %.2f V\n', Vout);
fprintf('Duty Cycle = %.2f\n', D);
fprintf('Duty Cycle = %.2f %%\n', D*100);

% Final MPPT Summary

figure;

subplot(2,1,1);
plot(V_track, P_track, 'o-');
grid on;
xlabel('PV Voltage (V)');
ylabel('PV Power (W)');
title('P&O MPPT Tracking');

subplot(2,1,2);
plot(1:iterations, V_track, 'o-');
grid on;
xlabel('Iteration');
ylabel('PV Voltage (V)');
title('MPPT Voltage Tracking');
