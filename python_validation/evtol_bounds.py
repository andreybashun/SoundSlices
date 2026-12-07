"""Exact rational enclosures for the declared mathematical eVTOL map.
Decimal constants are taken as exact rationals; pi enclosure is an assumption
(3.14159 < pi < 3.14160). No physical-model or float-solver certification.
"""
from fractions import Fraction as Q
from math import isqrt

PI_LO, PI_HI = Q('3.14159'), Q('3.14160')
g, rho = Q('9.81'), Q('1.225')
scale = 10**12

def sqrt_bracket(x):
    n = isqrt(x.numerator*scale**2//x.denominator)
    lo, hi = Q(n,scale), Q(n+1,scale)
    assert lo*lo <= x < hi*hi
    return lo,hi

def powers(m, pi):
    w = (730+m)*g
    area = 8*pi*Q('1.26')**2
    h_lo,h_hi = sqrt_bracket(w**3/(2*rho*area))
    h_lo /= Q('.70')*Q('.85')*1000
    h_hi /= Q('.70')*Q('.85')*1000
    ind = 2*w*w/(rho*55*6*pi*Q('.85')*8)
    par = Q('0.5')*rho*55**3*6*Q('.03')
    cruise = (ind+par)/(Q('.80')*1000)
    return h_lo,h_hi,cruise,ind

def f_bounds(m):
    hlo,_,clo,_ = powers(m,PI_HI)
    _,hhi,chi,_ = powers(m,PI_LO)
    def f(h,c): return (h*Q(5,60)+Q('1.15')*max(h,c)*Q(2,60)+c*Q(45,60))*1000/(200*Q('.85'))
    return f(hlo,clo),f(hhi,chi)

def main():
    m=Q(500)
    _,h,c,ind=powers(m,PI_LO)
    w=(730+m)*g
    dh=Q(3,2)*g*h/w
    dc=2*g*ind/(w*Q('.80')*1000)
    k=(dh*Q(5,60)+Q('1.15')*max(dh,dc)*Q(2,60)+dc*Q(45,60))*1000/(200*Q('.85'))
    lo0,_=f_bounds(Q(0)); lo401,hi401=f_bounds(Q(401)); _,hi500=f_bounds(m)
    sec=(hi500-lo401)/99
    assert lo0>=0 and hi500/Q('.9')<=500
    assert hi401<401 and k<Q('.50')<Q('.9')
    assert sec<Q('.4888')
    print('D=[0,500] kg; epsilon in [0,1/10]')
    print(f'f0(0) lower={float(lo0):.9f}; fs(500) upper at epsilon=.1={float(hi500/Q(".9")):.9f}')
    print(f'f0(401) upper={float(hi401):.9f}; Lipschitz upper={float(k):.9f}; secant upper={float(sec):.9f}')
    print('PASS: rational inequalities (displayed decimals rounded; exact comparisons above).')

if __name__=='__main__': main()
