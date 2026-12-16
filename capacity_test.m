clc;
clear;

SNRdB = 0:2:20;

SISO_capacity = zeros(size(SNRdB));
MIMO_capacity = zeros(size(SNRdB));

for k = 1:length(SNRdB)

    snrLinear = 10^(SNRdB(k)/10);

    % SISO capacity
    SISO_capacity(k) = log2(1+snrLinear);

    % Random 2x2 MIMO channel
    H=(randn(2)+1j*randn(2))/sqrt(2);

    % MIMO capacity
    MIMO_capacity(k)=log2(det(eye(2)+ ...
        (snrLinear/2)*(H*H')));

end

plot(SNRdB,SISO_capacity,'-o')
hold on

plot(SNRdB,MIMO_capacity,'-s')

grid on

xlabel('SNR (dB)')
ylabel('Capacity (bits/s/Hz)')

title('SISO vs MIMO Capacity')

legend('SISO','MIMO')