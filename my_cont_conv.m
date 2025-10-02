function [y, t_y] = my_cont_conv(x, h, t)
% Continuous-time convolution using Riemann sum approximation
% x, h : input signals
% t    : time array for x and h (assume same sampling)
%
% y    : convolution result
% t_y  : time axis for y

    % Check that time arrays are uniformly sampled
    t_step = t(2) - t(1);
    
    % Lengths of inputs
    N = length(x);
    M = length(h);
    
    % Initialize output
    y = zeros(1, N+M-1);
    
    % Perform convolution (Riemann sum approximation)
    for n = 1:N+M-1
        for k = 1:N
            if (n-k+1 > 0) && (n-k+1 <= M)
                y(n) = y(n) + x(k)*h(n-k+1);
            end
        end
    end
    
    % Multiply by dt to approximate continuous-time integral
    y = y * t_step;
    
    % Create output time axis
    t_y = t(1) + t(1) + (0:N+M-2)*t_step;
end
