Ns = 100;
Nb = 10;

[p] = pllinit(0.1, 1, 1, 2*pi/100, 1, 1024);

% Ensure 'ref_stepf.mat' is in the current working directory or provide full path
load('ref_stepf.mat');
in = reshape(ref_in, Ns, Nb);
out = zeros(Ns, Nb);

for n = 1:Nb
 [p, out(:,n)] = plldef(p, in(:,n), Ns);
 plot(1:length(in(:,n)), in(:,n), 'b', 1:length(in(:,n)), out(:,n), 'r');
 hold on;
end
hold off;

y = reshape(out, Ns*Nb, 1);
x = ref_in;

figure;
plot(1:length(x), x, 'b', 'LineWidth', 1.2);
hold on; 
plot(1:length(y), y, 'r', 'LineWidth', 1.2);
hold off;
xlabel('Sample Index');
ylabel('Amplitude');
title('PLL Response');
legend('Reference Signal', 'PLL Output');
grid on;

figure;
plot(1:length(x), x, 'b', 'LineWidth', 1.2);
hold on;
plot(1:length(y), y, 'r', 'LineWidth', 1.2);
hold off;

xlim([500 700]);
ylim([-1.5 1.5]);
xlabel('Sample Index');
ylabel('Amplitude');
title('Zoomed-in PLL Response');
legend('Reference Signal', 'PLL Output');
grid on; 
