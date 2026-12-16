clc;
clear;

% Create receiver object
rx = sdrrx('Pluto');

rx.CenterFrequency = 2.4e9;
rx.BasebandSampleRate = 1e6;
rx.GainSource = 'Manual';
rx.Gain = 30;

% Receive samples
receivedSignal = rx();

% Plot received signal
plot(real(receivedSignal))

xlabel('Sample Number')
ylabel('Amplitude')
title('Received Signal from Pluto')
grid on