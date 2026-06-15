#somatorio de 0 a n
n = 10000000
pi_over_4 = 0

for i in range(0, n):
    # de (-1)^n / 2n+1
    pi_over_4 += (-1)**i * 1 / (2*i + 1)

pi = 4 * pi_over_4
print(pi)
