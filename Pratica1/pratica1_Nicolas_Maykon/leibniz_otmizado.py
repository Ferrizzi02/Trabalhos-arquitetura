import numpy as np
import time

def tic():
    global _start_time
    _start_time = time.time()

def toc():
    elapsed = time.time() - _start_time
    print(f"Tempo gasto: {elapsed:.6f} seconds")
    return elapsed

i = np.arange(0, 1000000 + 1)
fouri = 4 * i

tic()
# eficiente
pi_over_4 = np.sum(1 / (fouri + 1) - 1 / (fouri + 3))
toc()

pie = 4 * pi_over_4
print(f"{pie:.15f}")
