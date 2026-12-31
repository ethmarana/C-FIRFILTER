fs = 8000;
t = (0:7999)' / fs;
x = sin(2*pi*100*t) + 0.5*sin(2*pi*1200*t);
writematrix(x, 'input.csv');
