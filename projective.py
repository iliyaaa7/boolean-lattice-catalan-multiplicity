"""Second calculation via homogeneous functions on the projective line."""
from flint import nmod_mat,nmod_poly
from math import comb,lcm
def signature(A,p):
 X=nmod_poly([0,1],p)
 S=set()
 for f,k in A.charpoly().factor()[1]:
  if k%2 and f[0]:
   # Compute X^deg(f) f(2/X) by Horner and reduce modulo f.
   h=nmod_poly([int(f[0])],p)
   for j in range(1,f.degree()+1):
    h=h*X+int(f[j])*pow(2,j,p)
   if not h%f:S.add(tuple(map(int,f)))
 return S
def small(m,s,p):
 if not m and s<0:return set()
 n=m+int(s==1)
 def val(i,j):
  return comb(j,i)+comb(2*m-j,2*m-i)
 return signature(nmod_mat(n,n,[(val(i,j)+(s*val(i,2*m-j) if j<m else 0))%p for i in range(n) for j in range(n)],p),p)
def quotient(m,s,p):
 def norm(x,y):
  if x%p:return y*pow(x,-1,p)%p,pow(x,2*m,p)
  return p,pow(y,2*m,p)
 points=[(1,t) for t in range(p)]+[(0,1)]
 piv=[];col={}
 for i,(x,y) in enumerate(points):
  j,c=norm(y,x)
  if i>j or (i==j and c!=s%p):continue
  col[i]=(len(piv),1)
  col[j]=(len(piv),s*pow(c,-1,p)%p)
  piv.append((x,y))
 n=len(piv);A=nmod_mat(n,n,p)
 for i,(x,y) in enumerate(piv):
  for z,c in [norm(x,x+y),norm(x+y,y)]:
   if z in col:
    j,d=col[z];A[i,j]+=c*d
 return signature(A,p)
def periodic(p):
 a=(p+1)//2;b=a-1;N=2*a*lcm(2,b)
 Q=[[quotient(m,s,p) for s in [1,-1]] for m in range(b)]
 V=[[small(m,s,p) for s in [1,-1]] for m in range(a)]
 for m in range(a,N+a):
  V.append([V[m-a][1-i]^Q[m%b][i] for i in (0,1)])
 assert V[N:]==V[:a]
 return V[:N]
if __name__=='__main__':
 L=12
 W=[(m,s) for m in range(L) for s in [1,-1] ]
 for p in range(3,98,2):
  if any(p%q==0 for q in range(2,p)):continue
  F=periodic(p);M=lcm(L,len(F))
  W=[(m,s) for r,s in W for m in range(r,M,L) if not F[m%len(F)][int(s<0)]]
  L=M
  print(p,L,len(W),flush=True)
 with open("exceptions.txt","w") as out:
  for m,s in sorted(W): print(m,s,file=out)
