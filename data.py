from scipy import optimize
import numpy as np
from math import *


C_ox = 4.659e-9
C_max = 4.56e-9
C_min = 2.13e-9

dox = (1e-3*8.54e-14*3.9)/C_ox

beyond = (11.7*dox*(C_max/C_min-1)*1.602e-19)**2 /(3.9*3.9*4*8.854e-14*11.7*1.38e-23*300)

print("d_ox=", dox)


def f(x):
    return beyond*x-log(x)


N_a = optimize.bisect(f, 1e18, 1e21)
print("N_A=", N_a)

C_FB = C_ox/(1+(3.9/11.7/dox) * sqrt((1.38e-23*300*8.854e-14*11.7)/(1.602e-19**2*N_a)))

print('C_FB=', C_FB)

Fermi = 1.38e-23*300/1.602e-19*log(N_a)
Ums = -0/6-Fermi

print('Ums=', Ums)