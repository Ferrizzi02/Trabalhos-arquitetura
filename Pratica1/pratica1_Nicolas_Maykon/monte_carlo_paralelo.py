from multiprocessing import Pool
import numpy as np

def pie_calculate_monte_carlo(val_dummy):
    x = np.random.random()
    y = np.random.random()
    if (x ** 2 + y ** 2) < 1:
        return 1
    else:
        return 0

if __name__ == '__main__':
    n = 1000000
    with Pool(4) as p:
        acertos = p.map(pie_calculate_monte_carlo, range(n))
    print(sum(acertos))
    pi_carlo = sum(acertos) * 4 / n
    print(f"{pi_carlo:20}")
