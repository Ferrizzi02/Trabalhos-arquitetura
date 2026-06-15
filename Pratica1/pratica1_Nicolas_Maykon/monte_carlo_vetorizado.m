r = 1;
center = [0, 0];
t = linspace(0, pi/2, 100);
x = r.*cos(t) + center(1);
y = r.*sin(t) + center(2);
plot(x,y);
hold on;

format long
pi_real = pi
%Uma matriz? um vetor? pra guardar os acertos
%Plot a cada ponto acertado.
n = 500000;
total = 0;
%qtd_acertos = 0

tic();
x_y_rand_points = rand(n,2); %n pontos, de duas colunas
x = rand(n,1);
y = rand(n,1);
x_squared = x.^2;
y_squared = y.^2;

compare = sum((x_squared + y_squared) < 1);
acertos = [x(x_squared + y_squared < 1), y(x_squared + y_squared < 1)];
erros = [x(~(x_squared + y_squared < 1)), y(~(x_squared + y_squared < 1))];
disp(compare);
toc()

plot(acertos(:,1), acertos(:,2),'.',"color", "green");
plot(erros(:,1), erros(:,2),'.', "color", "red");
monte_carlo_pie = ((compare*4) / n)
disp(monte_carlo_pie)
disp(pi_real);
hold off;
