from fractions import Fraction as Q


def main():
    eps, k = Q(1, 8), Q(1, 4)
    f0 = lambda x: k*x + 1
    fs = lambda x: f0(x)/(1-eps)
    x0, xs = 1/(1-k), 1/(1-eps-k)
    a, b = Q(0), Q(2)
    q, g = k/(1-eps), eps*x0/(1-eps)
    assert 0 < eps < 1 and 0 <= k < 1-eps
    assert a <= f0(a) <= f0(b) <= b
    assert a <= fs(a) <= fs(b) <= b
    assert a <= x0 <= xs <= b and f0(x0) == x0 and fs(xs) == xs
    error = (xs-x0)/x0
    bound = eps/(1-eps-k)
    assert (x0, xs, error, bound) == (Q(4,3), Q(8,5), Q(1,5), Q(1,5))
    print(f'D=[{a},{b}]; f0(D)=[{f0(a)},{f0(b)}]; fs(D)=[{fs(a)},{fs(b)}]')
    print(f'x0={x0}; xs={xs}; relative_error={error}; bound={bound}; q={q}; g={g}')
    x = x0
    for n in range(11):
        assert x-x0 == g*(1-q**n)/(1-q)
        print(f'n={n}; error={x-x0}; recursion_bound={g*(1-q**n)/(1-q)}')
        x = fs(x)
    cap = Q(3,2)
    assert x0 <= cap < xs
    print(f'cap={cap}; reference=ADMIT; conservative=REJECT (not a repair decision)')
    bad_k = Q(1)
    assert k <= bad_k
    bad_bound = eps/(1-eps-bad_k)
    assert bad_bound == -1 and error > bad_bound
    print(f'negative_control: kappa={bad_k}; denominator={1-eps-bad_k}; bound={bad_bound}; violates_bound={error > bad_bound}')
    print('C0: PASS (exact rational arithmetic; not a Lean build)')


if __name__ == '__main__':
    main()
