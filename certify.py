from modular import cp
from flint import nmod_poly
import sys,time,hashlib
def primes():
 p=1000003
 while p<1100000:
  if all(p%k for k in range(3,int(p**.5)+1,2)):yield p
  p+=2
def stripped(d,s,p):
 f=cp(d,s,p)
 m=d//2
 if d%2:
  t=len(range(m%3,d+1,3))
  drop=[(0,m+1-t),(1,int(s==-1))]
 else:
  t=m//3+int(s==1)
  a=sum((-1)**i==s for i in range(m))+int(s==1 and m%2==0)
  b=f.degree()-a
  drop=[(-1,a-t),(1,b-t)]
 for root,k in drop:
  assert k>=0
  f,r=divmod(f,nmod_poly([-root,1],p)**k)
  assert not r,(d,s,p,k,root)
 return f
def cert(d,s):
 for t,p in enumerate(primes()):
  f=stripped(d,s,p);k=f.degree()
  if not t:
   sig=hashlib.sha256(str(list(map(int,f))).encode()).hexdigest()
   deg=(1<<(k//2+1))-2
  if not deg: return k,sig,0
  fac=f.factor()[1];w=1
  for a,j in fac:
   for _ in range(j):w |= w<<a.degree()
  deg &= w
  if not deg:return k,sig,t+1
  if t==99:raise RuntimeError((d,s,bin(deg)))
if __name__=='__main__':
 for d in range(int(sys.argv[1]),int(sys.argv[2])+1,int(sys.argv[3])):
  for s in (1,-1):print(d,s,*cert(d,s),flush=True)
