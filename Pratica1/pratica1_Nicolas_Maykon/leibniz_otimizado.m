output_precision(16);
clc;
pi_over_4 = 0;
SIZE = 500000000;
i = 0:SIZE;

tic;
pi_over_4 = sum(((4*i + 1).^-1) - ((4*i + 3).^-1));
toc;

pi = 4 * pi_over_4;
display(pi);
display(3.1415926535897932 - pi);
