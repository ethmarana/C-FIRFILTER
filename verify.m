x = readmatrix('input.csv');
y = readmatrix('output.csv');
ref = filter(ones(1,8)/8, 1, x);

assert(numel(y) == numel(ref));
err = max(abs(y-ref));
fprintf('Maximum error: %.12g\n', err);
assert(err < 1e-10);

plot(x(1:200)); hold on;
plot(y(1:200));
legend('Input','Filtered');
grid on;
saveas(gcf, 'plot.png');
