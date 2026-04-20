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