function [state_out, y] = fir(state_in, x);
% Executes the FIR block.
%
% Inputs:
% state_in Input state
% x Samples to process
% Outputs:
% state_out Output state
% y Processed samples
% Get state
s = state_in;
y = zeros(size(x)); 
% Move samples into tail of buffer
for ii = 0:length(x)-1
 s.buff(s.n_t + 1) = x(ii + 1);
 s.n_t = bitand(s.n_t + 1, s.Mmask);
 end 
% Filter samples and move into output
for ii = 0:length(y)-1
 sum = 0;
 ptr = s.n_t - 1;
 for l = 0:s.Nh-1
 idx = bitand(uint32(ptr), uint32(s.Mmask));
 sum = sum + s.buff(double(idx) + 1) * s.h(l + 1);
 ptr = ptr - 1; % Move backward in buffer
 end
 y(ii + 1) = sum;
 end 
% Return updated state
state_out = s;