% Lab 4
% Arhaan Muhammad

% 2-1: Load ping signal
load Matched_Filter_1.mat   % loads variable 'ping'

% Sampling info
Ts = 0.01;                  % Sampling period (sec)
Fs = 1/Ts;                  % Sampling frequency
N = length(ping);           % Number of samples in ping
t_ping = (0:N-1) * Ts;      % Time vector for ping

% 2-2: plot ping signal

figure;
plot(t_ping, ping, 'b','LineWidth',1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Transmitted Ping Signal');
grid on;

% 2-3

listen = [zeros(1,800), ping, zeros(1,200)];
L_listen = length(listen);  % number of elements
disp(['Number of elements in listen array: ', num2str(L_listen)]);

% 2-4

% Time vector for listen
t_listen = (0:L_listen-1) * Ts;

figure;
plot(t_listen, listen, 'k','LineWidth',1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Received Listening Signal');
grid on;

% Use gtext to interactively label on the figure:
% gtext('send ping');
% gtext('ping reflected off object');
% gtext('start receiving ping');
% gtext('end receiving ping');
% gtext('stop listening');

% 3-1

% Create impulse response (matched filter)
h = fliplr(ping);

% Time vector for h is same length as ping
t_h = (0:length(h)-1) * Ts;

% Plot
figure
plot(t_h, h, 'r','LineWidth',1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Impulse Response (Matched Filter)');
grid on;

% 3-2

% Apply matched filter to listen signal
conv_out = conv(listen, h);  % convolution
t_conv = (0:length(conv_out)-1) * Ts;

% 3-3

figure;
subplot(2,1,1);
plot(t_listen, listen, 'k','LineWidth',1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Received Listening Signal');
grid on;

subplot(2,1,2);
plot(t_conv, conv_out, 'b','LineWidth',1.5);
xlabel('Time (seconds)');
ylabel('Amplitude');
title('Matched Filter Output');
grid on;

% 3-4

[max_val, index_e] = max(conv_out);  % index_e = END of match
index_b = index_e - (length(ping)-1);  % beginning = end - length of ping + 1

% 3-5

time_e = (index_e-1) * Ts;   % END time
time_b = (index_b-1) * Ts;   % BEGINNING time

% 3-6

c = 1500;  % speed of sound in water (m/s)
distance = (c * time_b) / 2;
disp(['Approximate one-way distance to object: ', num2str(distance), ' meters']);

% 4-1

% Standard deviations
stds = [0.5, 1, 2];

% Noise vectors (same length as listen = 1026 samples)
noise1 = stds(1)*randn(1,1026);
noise2 = stds(2)*randn(1,1026);
noise3 = stds(3)*randn(1,1026);

t_noise = (0:length(noise1)-1) * Ts;

% Plot 6 subplots (2 rows x 3 columns)
figure;

% Top row: noise vs time
subplot(2,3,1);
plot(t_noise, noise1); title('Noise, \sigma=0.5');
xlabel('Time (s)'); ylabel('Amplitude'); axis([-inf inf -6 6]);

subplot(2,3,2);
plot(t_noise, noise2); title('Noise, \sigma=1');
xlabel('Time (s)'); ylabel('Amplitude'); axis([-inf inf -6 6]);

subplot(2,3,3);
plot(t_noise, noise3); title('Noise, \sigma=2');
xlabel('Time (s)'); ylabel('Amplitude'); axis([-inf inf -6 6]);

% Bottom row: histograms
subplot(2,3,4);
hist(noise1,11); title('Histogram, \sigma=0.5');
xlabel('Amplitude'); ylabel('Count'); axis([-6 6 0 300]);

subplot(2,3,5);
hist(noise2,11); title('Histogram, \sigma=1');
xlabel('Amplitude'); ylabel('Count'); axis([-6 6 0 300]);

subplot(2,3,6);
hist(noise3,11); title('Histogram, \sigma=2');
xlabel('Amplitude'); ylabel('Count'); axis([-6 6 0 300]);

% 4-2 and 4-3

listen1 = listen + noise1;  % σ = 0.5
listen2 = listen + noise2;  % σ = 1
listen3 = listen + noise3;  % σ = 2

figure;
subplot(3,1,1);
plot(t_listen, listen1); title('Listen + Noise (\sigma=0.5)');
xlabel('Time (s)'); ylabel('Amplitude'); axis([0 11 -6 6]);

subplot(3,1,2);
plot(t_listen, listen2); title('Listen + Noise (\sigma=1)');
xlabel('Time (s)'); ylabel('Amplitude'); axis([0 11 -6 6]);

subplot(3,1,3);
plot(t_listen, listen3); title('Listen + Noise (\sigma=2)');
xlabel('Time (s)'); ylabel('Amplitude'); axis([0 11 -6 6]);

% 4-4

distance = zeros(3,10);   % Preallocate 3x10 matrix

for I = 1:3
    % Select noise standard deviation
    if I == 1
        std_dev = 0.5;
    elseif I == 2
        std_dev = 1;
    else
        std_dev = 2;
    end
    
    for J = 1:10
        % Generate new noise each run
        noise = randn(1,length(listen));
        
        % Add noise to listen signal
        listenX = listen + std_dev*noise;
        
        % Convolution with matched filter
        intermediate = conv(listenX,h);
        
        % Find index of max peak
        index_e = find(max(intermediate)==intermediate);
        
        % Convert to distance (m) 
        % (subtract 26 ≈ half the ping length for alignment correction)
        distance(I,J) = (index_e - 26) * Ts * 1500 / 2;
    end
end

disp('Distance matrix (m):');
disp(distance);

% 4-5



