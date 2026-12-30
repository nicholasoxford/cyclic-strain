"""Independent replay of all 32 faces on the four-by-four torus.
Integer vectors in units of 1/10000. Bounds use rational arithmetic and
integer square roots. This script does not import any of the four tables.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from math import isqrt
from itertools import product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
unit = 10000
D = 10**13

def sub(a,b):
    return (a[0]-b[0],a[1]-b[1])

def cross(a,b):
    return a[0]*b[1]-a[1]*b[0]

def length2(a):
    return a[0]*a[0]+a[1]*a[1]

def rootlo(x):
    return F(isqrt((x.numerator*D*D)//x.denominator),D)

def check(a,b,c,d,kind):
    u = [(a,b),(c,d)]
    v = [(a,-b),(c,-d)]
    def point(i,j):
        return tuple(sum(u[t%2][k] for t in range(i))+sum(v[t%2][k] for t in range(j))
                     for k in range(2))
    def vertex(z):
        return z[0]%4,z[1]%4
    edges = {}
    incidence = Counter()
    links = defaultdict(dict)
    faces = set()
    area4 = 0
    for i,j in product(range(4),repeat=2):
        p,q,r,s = (i,j),(i+1,j),(i,j+1),(i+1,j+1)
        cells = ((p,q,s),(p,s,r)) if i%2==j%2==0 else ((p,q,r),(q,s,r))
        for face in cells:
            label = tuple(sorted(map(vertex,face)))
            assert label not in faces and len(set(label))==3
            faces.add(label)
            x,y,z = [point(*w) for w in face]
            det = cross(sub(y,x),sub(z,x))
            assert det < 0
            area4 += 2*abs(det)
            for k in range(3):
                w0,w1,w2 = face[k:]+face[:k]
                X,Y,Z = map(vertex,(w0,w1,w2))
                assert Y not in links[X]
                links[X][Y] = Z
                e = tuple(sorted((X,Y)))
                t = length2(sub(point(*w0),point(*w1)))
                assert edges.setdefault(e,t)==t
                incidence[X,Y] += 1
    assert len(faces)==32 and len(edges)==48 and len(links)==16
    assert all(incidence[x,y]==incidence[y,x]==1 for x,y in edges)
    for z,link in links.items():
        slot=next(iter(link))
        seen=set()
        while slot not in seen:
            seen.add(slot)
            slot=link[slot]
        assert len(seen)==len(link)==(7 if z[0]%2==z[1]%2 else 5)
    expected=Counter()
    for t,count in [(a*a+b*b,4),(c*c+d*d,4),(4*a*a,1),(4*d*d,1),((a-c)**2+(b+d)**2,2)]:
        expected[t]+=4*count
    assert Counter(edges.values())==expected
    assert area4 == 32*(a+c)*(b+d)
    lengths=[F(t,unit**2) for t in edges.values()]
    assert all(F(83,100)**2 <= x <= F(124,100)**2 for x in lengths)
    # There are eight pairs and two faces at each edge.
    H=sum(t+1-2*rootlo(t) for t in lengths)/4
    Q=sum((t-1)**2 for t in lengths)/4
    qlo=sum(lengths)/24-F(area4,16*unit**2)/rootlo(F(3))
    B=F(90814,10**6)*Q-F(108,1000)*qlo
    score,upper={'H':(H,136493),'Q':(Q,551896),'B':(B,40663)}[kind]
    assert score < F(upper,10**6)
    print(kind,"torus: 16 vertices, 48 edges, 32 triangles, 8 pairs. Cost per pair <",F(upper,10**6))

if __name__ == "__main__":
    check(5844,6851,8763,4340,"H")
    check(5702,6712,8824,4150,"Q")
    check(5737,6617,8857,4228,"B")
