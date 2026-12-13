"""Exact base cases via subset transforms and Newton identities (Python 3, SymPy)."""
from math import comb
import sympy as sp

x = sp.Symbol('x')

def apply(v, n):
    u, w = v.copy(), v.copy()
    for i in range(n):
        bit = 1 << i
        for j in range(1 << n):
            if not j & bit:
                u[j] += u[j + bit]
                w[j + bit] += w[j]
    return [a+b for a,b in zip(u,w)]

def charpoly(n):
    N = 1 << n
    traces = [0]*(N+1)
    # Subsets of a given size have equal diagonal entries in every power.
    for k in range(n+1):
        a = (1 << k)-1
        v = [0]*N
        v[a] = 1
        for r in range(1, N+1):
            v = apply(v, n)
            traces[r] += comb(n,k)*v[a]
    c = [1]
    for r in range(1,N+1):
        z = -sum(c[r-i]*traces[i] for i in range(1,r+1))
        assert z % r == 0
        c.append(z//r)
    return sp.Poly.from_list(c, x, domain=sp.ZZ)
def check():
    supports = []
    for n in range(9):
        f = charpoly(n)
        unit, pairs = f.factor_list()
        assert unit == 1
        assert f == sp.prod(q**m for q, m in pairs)
        s = {q.as_expr() for q, _ in pairs}
        assert len(s) == n+1
        if n >= 2:
            assert supports[n-2] < s
        new = s - (supports[n-2] if n >= 2 else set())
        print(f"n={n}, count={len(s)}, new={sorted(map(str,new))}", flush=True)
        supports.append(s)

if __name__ == '__main__':
    check()
