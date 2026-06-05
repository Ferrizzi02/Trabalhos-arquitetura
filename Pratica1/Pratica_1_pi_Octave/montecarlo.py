import numpy as np
import multiprocessing as mp
import time
import matplotlib
matplotlib.use('TkAgg')
import matplotlib.pyplot as plt

def calcular_pontos_no_circulo(n_part):
    px = np.random.rand(n_part)
    py = np.random.rand(n_part)

    condicao = (px**2 + py**2) <= 1

    return px[condicao], py[condicao], np.sum(condicao)


n_total = 1000000
num_processos = mp.cpu_count()
n_por_processo = n_total // num_processos

print(f"Iniciando cálculo com {num_processos} processos...")

start_time = time.time()


with mp.Pool(processes=num_processos) as pool:
    resultados = pool.map(calcular_pontos_no_circulo, [n_por_processo] * num_processos)


pontos_x = np.concatenate([r[0] for r in resultados])
pontos_y = np.concatenate([r[1] for r in resultados])
total_dentro = sum([r[2] for r in resultados])

tempo_paralelo = time.time() - start_time
pi_calc = (total_dentro / n_total) * 4

print(f"----resultado ---")
print(f"Pi calculado: {pi_calc}")
print(f"Tempo paralelo: {tempo_paralelo:.4f} segundos")


text = f"Tempo de execução {tempo_paralelo:.4f} \nNum de PI{pi_calc:.4f}\nPontos dentro do circulo{total_dentro}"

fig, ax = plt.subplots(figsize=(8,6))
t = np.linspace(0, 0.5 * np.pi, 100)
ax.plot(np.cos(t), np.sin(t), 'r', linewidth=2)
ax.scatter(pontos_x, pontos_y, c='green', s=1)
ax.set_title(f"Monte Carlo Paralelo")

ax.text(1.05, 0.6, text, transform=ax.transAxes, fontsize=9, verticalalignment='top')

plt.subplots_adjust(right=0.7)
ax.grid(True)
plt.show()