% ---------------------------------------------------------
% BLDC Motor Ripple Analysis and Ripple Reduction
% MATLAB Code
% ---------------------------------------------------------

clc;
clear;
close all;

% Time Parameters
t = 0:0.0001:0.1;

% Original BLDC Motor Current Signal
motor_current = sin(2*pi*50*t);

% Ripple Component
ripple = 0.25 * sin(2*pi*1000*t);

% Combined Signal with Ripple
output_signal = motor_current + ripple;

% Apply Low Pass Filter for Ripple Removal
filtered_signal = lowpass(output_signal,100,10000);

% ---------------------------------------------------------
% Plot 1 - Original Motor Current
% ---------------------------------------------------------

figure;

plot(t, motor_current, 'LineWidth', 1.5);

title('Original BLDC Motor Current');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% ---------------------------------------------------------
% Plot 2 - Ripple Waveform
% ---------------------------------------------------------

figure;

plot(t, ripple, 'LineWidth', 1.5);

title('Ripple Waveform');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% ---------------------------------------------------------
% Plot 3 - Output Signal with Ripple
% ---------------------------------------------------------

figure;

plot(t, output_signal, 'LineWidth', 1.5);

title('BLDC Motor Current with Ripple');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% ---------------------------------------------------------
% Plot 4 - Filtered Output Signal
% ---------------------------------------------------------

figure;

plot(t, filtered_signal, 'LineWidth', 1.5);

title('Filtered BLDC Motor Current');
xlabel('Time (seconds)');
ylabel('Amplitude');
grid on;

% ---------------------------------------------------------
% Display Message
% ---------------------------------------------------------

disp('Simulation Completed Successfully');
disp('Ripple Reduction Analysis Performed');