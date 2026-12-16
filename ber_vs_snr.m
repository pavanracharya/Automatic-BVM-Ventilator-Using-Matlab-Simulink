clc;
clear;

BER = [];
SNR = 0:2:20;

for snr = SNR

    % Generate bits
    bits = randi([0 1],10000,1);

    bitPairs = reshape(bits,2,[])';

    symbols = bi2de(bitPairs);

    modData = pskmod(symbols,4);

    % Channel
    rayChan = comm.RayleighChannel( ...
        'PathDelays',0,...
        'AveragePathGains',0,...
        'NormalizePathGains',true,...
        'PathGainsOutputPort',true);

    [fadedSignal,pathGains] = rayChan(modData);

    % Add noise
    rxSignal = awgn(fadedSignal,snr,'measured');

    % Equalize
    equalizedSignal = rxSignal./pathGains;

    % Demodulate
    receivedSymbols = pskdemod(equalizedSignal,4);

    receivedBits = de2bi(receivedSymbols,2);

    receivedBits = receivedBits';
    receivedBits = receivedBits(:);

    [~,ber] = biterr(bits,receivedBits);

    BER = [BER ber];

end

semilogy(SNR,BER,'-o')
grid on

xlabel('SNR (dB)')
ylabel('BER')
title('BER vs SNR for QPSK')