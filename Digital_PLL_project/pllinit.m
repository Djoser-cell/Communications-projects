function [state] = pllinit(f, D, k, w0, T, table)

 state.f = f;
 state.D = D;
 state.k = k;
 state.w0 = w0;
 state.T = T;

 for i = 0:table-1
 state.sin_table(i+1) = sin(2*pi*i/table);
 end

 state.t1 = state.k / (state.w0^2);
 state.t2 = (2 * state.D / state.w0) - (1 / state.k);
 state.a1 = -((state.T - 2 * state.t1) / (state.T + 2 * state.t1));
 state.b0 = ((state.T + 2 * state.t2) / (state.T + 2 * state.t1));
 state.b1 = ((state.T - 2 * state.t2) / (state.T + 2 * state.t1));

 state.out_prev = 0.0;
 state.v_prev = 0.0;
 state.e_prev = 0.0;
 state.accum = 0.0;
 state.amp_est = 1;