clf()
clc()

figure(1)
n=10000
r = 1;
center = [0, 0];
t = linspace(0,0.5*pi,100);
x = r.*cos(t) + center(1);
y = r.*sin(t) + center(2);
grid
plot(x, y, 'linewidth',2);


PX = rand(1,n);
PY = rand(1,n);
hold on;
plot(PX, PY, 'y*')
title("Implementação serial")

a = [];
b = [];

c = 1;

tic()
while c <= n
  if PX(c)^2 + PY(c)^2 <= 1
    a(end+1) = PX(c);
    b(end+1) = PY(c);
  endif
  c = c + 1;
endwhile

tempo = toc()

plot(a,b,'bo');

disp('Quantidade de pontos dentro do circulo'), disp(numel(a))
pi_calc = numel(a)/(n)*4
disp("Pi monte carlo serial:"), disp(pi_calc)

disp('tempo serial'), disp(tempo)


%----------------

figure(2)
plot(x, y, 'linewidth',2);
tic();
condicao = (PX.^2 + PY.^2)<=1 ;
a = PX(condicao);
b = PY(condicao);
tempo_vetorial = toc()
plot(a,b,'go')
title('Vetorial')
pi_calc = numel(a)/(n)*4
disp('------------vetorial----------')

disp('tempo da forma vetorial'), disp(tempo_vetorial)




