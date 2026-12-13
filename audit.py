"""Verify coverage and pairwise distinction of the computed residuals.
Regenerate the rows with certify.py to check the modular factorizations."""
import hashlib,sys
def sig(a):
 return hashlib.sha256(str([x%1000003 for x in a]).encode()).hexdigest()
seen=[{sig(a) for a in ([-2,1],[-1,1],[1,1],[2,-5,1],[2,-11,1])},
      {sig(a) for a in ([0,1],[-1,1],[-3,1],[-7,1])}]
data={}
for path in sys.argv[1:]:
 for line in open(path):
  d,s,k,h,r=line.split()
  key=int(d),int(s)
  assert data.setdefault(key,line)==line
assert set(data)=={(d,s) for d in range(5,1001) for s in (1,-1)}
for d in range(5,1001):
 for s in (1,-1):
  row=data[d,s];_,_,k,h,r=row.split()
  assert int(k)>0 and (int(r)>0 or int(k)==1)
  assert h not in seen[d%2]
  seen[d%2].add(h)
  print(row,end='')
 assert len(seen[d%2])==d+1
