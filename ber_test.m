clc;
clear;

% Generate random bits
bits = randi([0 1],1000,1);

% Group bits into pairs
bitPairs = reshape(bits,2,[])';

% Convert binary pairs to symbols
symbols = bi2de(bitPairs);

% QPSK modulation
modData = pskmod(symbols,4);

% Rayleigh channel
rayChan = comm.RayleighChannel;

fadedSignal = rayChan(modData);

% Add noise
rxSignal = awgn(fadedSignal,20,'measured');

% Demodulate received signal
receivedSymbols = pskdemod(rxSignal,4);

% Convert symbols back to bits
receivedBits = de2bi(receivedSymbols,2);

receivedBits = receivedBits';
receivedBits = receivedBits(:);

% BER calculation
[numErrors,BER] = biterr(bits,receivedBits);

fprintf('Number of Errors = %d\n',numErrors);
fprintf('BER = %f\n',BER);