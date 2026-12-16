clc;
clear;

% Number of antenna elements
N = 8;

% Angle range
theta = -90:0.5:90;

% Desired beam direction
desiredAngle = 30;

% Antenna spacing
d = 0.5;

% Steering vector
w = exp(-1j*2*pi*d*(0:N-1)'*sind(desiredAngle));

pattern = zeros(size(theta));

for k = 1:length(theta)

    a = exp(-1j*2*pi*d*(0:N-1)'*sind(theta(k)));

    pattern(k) = abs(w'*a);

end

pattern = pattern/max(pattern);

plot(theta,20*log10(pattern))

grid on

xlabel('Angle (degrees)')
ylabel('Gain (dB)')
title('Beamforming Radiation Pattern')