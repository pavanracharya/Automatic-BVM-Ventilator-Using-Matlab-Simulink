clc;
clear;

% Generate random bits
bits = randi([0 1],1000,1);

% Group bits into pairs
bitPairs = reshape(bits,2,[])';

% Convert to decimal symbols
symbols = bi2de(bitPairs);

% QPSK modulation
modData = pskmod(symbols,4);

% Show constellation
scatterplot(modData)

title('QPSK Constellation')