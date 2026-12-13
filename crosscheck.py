from modular import cp
from flint import nmod_mat
from math import comb
def independent(d,s,p):
 q=(d+1)//2
 n=q+int(d%2==0 and s==1)
 def a(i,j): return comb(j,i)+comb(d-j,d-i)
 return nmod_mat(n,n,[(a(i,j)+(s*a(i,d-j) if j<q else 0))%p for i in range(n) for j in range(n)],p).charpoly()
if __name__=='__main__':
 for d in [*range(1,39),801,802,999,1000]:
  for s in [1,-1]:
   p=1000003
   assert cp(d,s,p)==independent(d,s,p),(d,s)
  print(d,flush=True)
