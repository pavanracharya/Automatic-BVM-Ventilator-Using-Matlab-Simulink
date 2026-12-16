% Pluto SDR Test

% Create transmitter object
tx = sdrtx('Pluto');

% Set parameters
tx.CenterFrequency = 2.4e9;
tx.BasebandSampleRate = 1e6;
tx.Gain = -10;

% Generate complex signal
Fs = 1e6;
t = (0:1/Fs:0.01)';

signal = 0.5*exp(1j*2*pi*10000*t);

% Start transmission
transmitRepeat(tx,signal)