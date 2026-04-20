Nb = 100; % Number of buffers
Ns = 128; % Samples in each buffer
% Generate filter coefficients
p.beta = 0.5;
p.fs = 0.1;
p.root = 0; % 0=rc 1=root rc
M = 64;
[h f H Hi] = win_method('rc_filt', p, 0.2, 1, M, 0);
% Generate some random samples.
x = randn(Ns*Nb, 1);
% Type of simulation
state_fir = fir_init(h, Ns);
yb = zeros(Ns, Nb);
for bi = 1:Nb
[state_fir, yb(:, bi)] = fir(state_fir, x((bi-1)*Ns+1:bi*Ns));
end
% Convert back to continuous signal
y = reshape(yb, Ns * Nb, 1); 
% Compute approximate transfer function using PSD
Npsd = 200; % Blocksize (# of freq) for PSD
[Y1 f1] = periodogram(y, [], Npsd, 1);
[X1 f1] = periodogram(x, [], Npsd, 1);
plot(f1, abs(sqrt(Y1./X1)), f, abs(H));
xlim([0 0.2]);