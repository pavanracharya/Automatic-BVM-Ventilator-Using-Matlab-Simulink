clc;
clear;

% Generate random bits
bits = randi([0 1],1000,1);

% Group bits into pairs
bitPairs = reshape(bits,2,[])';

% Binary to symbols
symbols = bi2de(bitPairs);

% QPSK modulation
modData = pskmod(symbols,4);

% Create Rayleigh channel
rayChan = comm.RayleighChannel( ...
    'PathDelays',0,...
    'AveragePathGains',0,...
    'NormalizePathGains',true,...
    'PathGainsOutputPort',true);

% Pass through channel
[fadedSignal,pathGains] = rayChan(modData);

% Add noise
rxSignal = awgn(fadedSignal,20,'measured');

% Equalization
equalizedSignal = rxSignal ./ pathGains;

% Demodulate
receivedSymbols = pskdemod(equalizedSignal,4);

% Convert symbols back to bits
receivedBits = de2bi(receivedSymbols,2);

receivedBits = receivedBits';

receivedBits = receivedBits(:);

% BER calculation
[numErrors,BER] = biterr(bits,receivedBits);

fprintf('Number of Errors = %d\n',numErrors);
fprintf('BER = %f\n',BER);

% Show constellation after equalization
scatterplot(equalizedSignal)
title('Constellation after Equalization')