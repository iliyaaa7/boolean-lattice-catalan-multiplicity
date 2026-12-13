import ctypes as c,flint,time
compute=c.CDLL('./h.so').compute
def cp(n,s,p):
 a=(c.c_int*((n+1)//2+int(n%2==0 and s==1)+1))()
 compute(n,s,p,a)
 return flint.nmod_poly(list(a),p)
