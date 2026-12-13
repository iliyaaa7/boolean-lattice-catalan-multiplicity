"""Check the predicted Newton polygon data directly from A_d over the integers."""
from flint import fmpz_mat, fmpz_poly
from math import comb
for d in range(1,102,2):
 m=d//2
 I=range(m%3,d+1,3)
 L=len(I)
 def a(i,j):return comb(j,i)+comb(d-j,d-i)
 for s in (1,-1):
  F=fmpz_mat([[a(i,j)+s*a(i,d-j) for j in range(m+1)] for i in range(m+1)]).charpoly()
  G,R=divmod(F,fmpz_poly([0,1])**(m+1-L))
  assert not R and G[0]%2
  H=G(fmpz_poly([3,2]))
  assert all(t%2**L==0 for t in H)
  H=H//(2**L)
  if s==-1:
   assert H[0]%2
   continue
  def v(x):
   x=abs(int(x))
   return (x&-x).bit_length()-1 if x else 10000
  if d%4==3:
   r=sum(j%4==0 for j in I)
   for j in range(L+1):
    assert v(H[L-j])>=max(j/2,j-r)
    if j in (2*r,L):assert v(H[L-j])==max(j/2,j-r)
  else:
   assert all(2*v(H[L-j])>j for j in range(1,L+1))
   if d>1:assert any(H[j] for j in range(m//6+1))
print("All odd degrees 1 through 101 passed.")
