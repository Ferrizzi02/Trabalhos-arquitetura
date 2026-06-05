import numpy as np
import time

numeros = [1000, 10000, 100000,1000000]

for i in numeros:
    inicio = time.time()
    n = np.arange(i)
    terminos = ((-1)**n) / (2*n + 1)
    pi_calc = 4*np.sum(terminos)
    fim =time.time()

    print(f"++++++++ n = {i} ++++++")
    print(f"Pi: {str(pi_calc).replace('.', ',')}")
    print(f"Tempo: {str(fim-inicio).replace('.', ',')}\n")

