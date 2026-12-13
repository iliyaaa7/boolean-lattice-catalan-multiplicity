from math import comb,lcm
from flint import nmod_mat
def support(m,s,p):
 n=m+int(s==1)
 if n==0:return 0
 def entry(i,j):return comb(j,i)+comb(2*m-j,2*m-i)
 A=nmod_mat(n,n,[(entry(i,j)+(s*entry(i,2*m-j) if j<m else 0))%p for i in range(n) for j in range(n)],p)
 ans=0
 for f,k in A.charpoly().factor()[1]:
  if k%2==0 or not f[0]:continue
  c=tuple(map(int,f))
  if all((c[-1-i]*pow(2,len(c)-1-i,p)-c[0]*u)%p==0 for i,u in enumerate(c)):
   ans^=1<<ids.setdefault(c,len(ids))
 return ans
def table(p):
 global ids
 ids={}
 a=(p+1)//2;b=(p-1)//2
 N=2*a*lcm(2,b)
 def signs(m):return [support(m,s,p) for s in (1,-1)]
 F=[signs(m) for m in range(a+b)]
 def delta(m):
  z=a+(m-a)%b
  return [F[z][i]^F[z-a][1-i] for i in range(2)]
 for m in range(a+b,N+a):
  F.append([F[m-a][1-i]^d for i,d in enumerate(delta(m))])
 assert F[N:]==F[:a]
 for m in (a+b,2*p):
  assert signs(m)==F[m%N],(m,p)
 return F[:N]
if __name__=='__main__':
 L=12
 pairs=[(m,i) for m in range(L) for i in (0,1)]
 for p in [3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]:
  F=table(p);M=lcm(L,len(F))
  pairs=[(m,i) for r,i in pairs for m in range(r,M,L) if not F[m%len(F)][i]]
  L=M
  print(p,len(F),len(ids),len(pairs),L,sorted(pairs)[:9],flush=True)
 with open("second.txt","w") as out:
  for m,i in sorted(pairs): print(m,1-2*i,file=out)
