function[state_out, y] = plldef(state_in, x, N)
 s = state_in;
 y = zeros(size(x));

 amp = 0;
 for j = 1:N
 amp = amp + abs(x(j));
 end
 amp_est = amp / N;
 for i = 1:N
 scale(i) = x(i) / amp_est;

 e = scale(i) * s.out_prev;
 v = s.a1 * s.v_prev + s.b0 * e + s.b1 * s.e_prev;

 s.accum = s.accum + s.f - (s.k / (2*pi)) * v;
 s.accum = s.accum - floor(s.accum);

 y(i) = s.sin_table(floor(1024 * s.accum) + 1);

 s.out_prev = y(i);
 s.e_prev = e;
 s.v_prev = v;
 end
 state_out = s;
end 