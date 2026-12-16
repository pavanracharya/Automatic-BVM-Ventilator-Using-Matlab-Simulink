clc;
clear;

% Generate random bits
bits = randi([0 1],1000,1);

% Group bits into pairs
bitPairs = reshape(bits,2,[])';

% Binary to decimal
symbols = bi2de(bitPairs);

% QPSK modulation
modData = pskmod(symbols,4);

% Create Rayleigh fading channel
rayChan = comm.RayleighChannel;

% Pass signal through fading channel
fadedSignal = rayChan(modData);

% Add noise
rxSignal = awgn(fadedSignal,20,'measured');

% Show constellation
scatterplot(rxSignal)

title('QPSK with Rayleigh Fading + Noise')