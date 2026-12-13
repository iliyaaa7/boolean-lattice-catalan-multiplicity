"""Direct exact check at the base ranks. Run with Python 3 and SymPy."""
import sympy as sp

x = sp.Symbol('x')

def matrix(n):
    return sp.Matrix(1 << n, 1 << n,
        lambda i, j: int(int(i) & int(j) == i) + int(int(i) & int(j) == j))

def check():
    supports = []
    for n in range(9):
        f = matrix(n).charpoly(x).as_poly()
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
