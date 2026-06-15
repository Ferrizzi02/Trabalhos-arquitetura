output_precision(16);
clc;
pi_over_4 = 0;
SIZE = 50000000;

tic;
for i=0:SIZE
    pi_over_4 += (-1)^(i) * 1/(2*i+1);
end
toc;

pi = 4 * pi_over_4;
display(pi);
display(3.1415926535897932 - pi);
