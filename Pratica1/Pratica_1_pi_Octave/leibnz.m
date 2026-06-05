clc()

#Pi leibnz = 4*(1-1/3+/1/5-...)


for n = [1000, 10000, 100000,1000000]
  pi_calc = 0;
  i = 0;
  #serial
  tic()
  while i < n
    pi_calc = pi_calc + ((-1)^i) / (2*i + 1);
    i = i + 1;
  end
  tempo_serial = toc();
  pi_calc = 4 * pi_calc;
  disp("+++++++++++++++++++++++++++++++++++++++++++")

  printf("Valor de pi para n= %d (serial): %.4f\n", n, pi_calc)
  disp("tempo serial"),disp(tempo_serial)

  #vetorizado
  pi_calc=0;
  tic()
  j = 0:n-1;
  pi_calc = 4 * sum(((-1).^j) ./ (2*j + 1));
  tempo_vetor = toc();

  speedup = tempo_serial / tempo_vetor;

  printf("Valor de pi para n= %d (vetorial): %.6f\n", n, pi_calc)
  disp("tempo vetorial"),disp(tempo_ve)
  printf("Speedup:%.2f\n", speedup)
  disp("+++++++++++++++++++++++++++++++++++++++++++")


endfor

