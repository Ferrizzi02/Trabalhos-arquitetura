r = 1;
center = [0, 0];
t = linspace(0, pi/2, 100);
x = r.*cos(t) + center(1);
y = r.*sin(t) + center(2);
plot(x,y);
hold on;

n = 500000;
total = 0;
acertos = [];
erros = [];
%qtd_acertos = 0
i = 0;

tic();
while (i < n)
    x2 = rand();
    y2 = rand();
    %Verifica se ta dentro do quarto de circulo
    if (x2*x2 + y2*y2 < 1)
        acertos = [acertos; x2 y2];
        #plot(x2,y2,"color","green");
    else
        erros = [erros; x2 y2];
        #plot(x2,y2,"color", "red");
    end
    total++;
    i++;
end
toc();

plot(acertos(:,1), acertos(:,2),'.',"color","green");
plot(erros(:,1), erros(:,2),'.',"color", "red");
monter_carlo_pi = (size(acertos, 1)*4)/n
disp(monter_carlo_pi)
hold off;
