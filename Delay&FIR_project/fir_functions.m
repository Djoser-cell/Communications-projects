% Creates a new FIR filter.
function [state] = fir_init(h, Ns);
% Inputs:
% h Filter taps
% Ns Number of samples processed per block
% Outputs:
% state Initial state
%% 1. Save parameters
state.h = h;
state.Ns = Ns;
state.Nh = length(h);
%% 2. Create state variables
% of 2 so we can do simple circular indexing.
state.M = 2^(ceil(log2(Ns + state.Nh)) + 1);
% Temporary storage for circular buffer
 state.Mmask = state.M - 1;
 state.buff = zeros(state.M, 1);
% Set initial tail pointer and temp pointer
state.n_t = 0;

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
 sum = sum + s.buff(bitand(ptr, s.Mmask) + 1) * s.h(l + 1);
 ptr = ptr - 1; % Move backward in buffer
 end
 y(ii + 1) = sum;
 end 
% Return updated state
state_out = s;