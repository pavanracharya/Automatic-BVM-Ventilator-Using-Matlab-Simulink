clc;
clear;

% Generate bits
bits = randi([0 1],1000,1);

% Convert to symbols
bitPairs = reshape(bits,2,[])';
symbols = bi2de(bitPairs);

modData = pskmod(symbols,4);

% Create 2x2 MIMO channel matrix
H = (randn(2)+1j*randn(2))/sqrt(2);

% Two transmitted streams
txSignal = [modData modData];

% Channel transmission
rxSignal = txSignal*H;

% Add noise
rxSignal = awgn(rxSignal,20,'measured');

% Equalization
equalizedSignal = rxSignal/H;

% Recover one stream
receivedSymbols = pskdemod(equalizedSignal(:,1),4);

receivedBits = de2bi(receivedSymbols,2);
receivedBits = receivedBits';
receivedBits = receivedBits(:);

[numErrors,BER] = biterr(bits,receivedBits);

fprintf('Number of Errors = %d\n',numErrors);
fprintf('BER = %f\n',BER);

scatterplot(equalizedSignal(:,1))
title('2x2 MIMO Constellation')