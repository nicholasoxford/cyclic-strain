"""Independent replay of the geometric, combinatorial and separation bounds.
Inputs are small integer witnesses only. No solver, floating optimization or mesh data.
"""
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement
import json
from pathlib import Path
import sys
from flint import arb as A, ctx

if not __debug__:
    raise RuntimeError("Assertions must be enabled. Do not run Python with -O.")
ctx.prec = 128
ctx.threads = 1
ROOT = Path(__file__).resolve().parent
ALPHA = (-1, 0, 1)
SIGNS = (-1, 1)
EDGE = list(product(combinations_with_replacement(ALPHA, 2), combinations(ALPHA, 2)))
SCALE = 10**8
PI = A.pi()
ROOT3 = A(3).sqrt()
L, H = A(6889)/10000, A(15376)/10000
K = A(3)/4
N = 2**19
STEP = (H-L)/N
CORNERS = tuple(product((0, 1), repeat=3))
# Multiplication also works for a ball containing zero.
def sq(x):
    return x*x

def canonical(word):
    return min(word, word[::-1])

WORDS = sorted({(a, canonical(w)) for a in SIGNS for w in product(ALPHA, repeat=4)})

def shape(s):
    t = tuple(sum(s)-2*x for x in s)
    D = sum(x*y for x, y in zip(s, t)).sqrt()
    Q = sum(sq(x-1) for x in s)
    B = A(90814)/1000000*Q - A(108)/1000*(sum(s)/6-D/(2*ROOT3))
    return Q, B, D, t

def analytic_bounds():
    # D^2 is concave in each coordinate, so its minimum occurs at a corner.
    for s in product((L,H), repeat=3):
        _, _, D, t = shape(s)
        assert D > A(119)/100 and all(abs(x) < A(24)/10 for x in t)
    assert 3*L + ROOT3*A(119)/100 > 4
    assert A(90814)/1000000 > A(108)/4000
    assert A(108)/(2000*ROOT3) < A(32)/1000
    m, c, v, d = A(86)/1000, A(32)/1000, A(24)/10, A(119)/100
    bound = A(2)/10 + A(16)/100 + m*(H-L)/(2*L*L*d)
    bound += (m*(1+(H-L)/(2*L))+c*v)*v/(d**3)
    assert bound < K
    print("Uniform upper bound for each diagonal derivative", bound.str(14), "< 3/4")

def relaxation():
    # In units pi/450 the deviations are (42,-21,-21) and (22,-22,0).
    # Check the angle totals in each group of corners, including the unused label.
    assert 2*42 + 3*22 == 150 and -4*21 - 3*22 == -150
    assert 5*150+150 == 7*150-150 == 6*150 == 900
    q, b, h = A(0), A(0), A(0)
    for copies, alpha in ((2, (192,129,129)), (3, (172,128,150))):
        assert sum(alpha) == 450 and 0 < min(alpha) and max(alpha) < 225
        v = [(PI*i/450).sin() for i in alpha]
        length = [x*sum(v)/sum(map(sq,v)) for x in v]
        h += copies*sum(sq(x-1) for x in length)
        u = list(map(sq,v))
        s = [x*sum(u)/sum(map(sq,u)) for x in u]
        assert all(L < x and x < H for x in s)
        Q, B, _, _ = shape(s)
        q += copies*Q
        b += copies*B
    assert q < A(452858)/10**6 and b < A(32820)/10**6
    assert 110*452858 < 100*499664 and 111*32820 < 100*36594
    assert h < A(113856)/10**6
    print("Relaxed costs per pair (spring, Q, B)", h.str(18), q.str(18), b.str(18), flush=True)

@lru_cache(maxsize=90000)
def node(x, y, z, general, spring):
    s = (tuple(1+A(i)/N for i in (x,y,z)) if general else
         tuple(L+i*STEP for i in (x,y,z)))
    if spring:
        _, _, D, t = shape(tuple(map(sq,s)))
        energy = 2*sum(sq(x-1) for x in s)/5
        return s, energy, None, tuple(A.atan2(D,r)-PI/3 for r in t)
    Q, B, D, t = shape(s)
    return s, Q/10, B, tuple(A.atan2(D,r)-PI/3 for r in t)

def code(pairs):
    return ''.join(str(i+1) for p in pairs for i in p)

def radial_bounds():
    # For Q <= r < 1 use S=sum(s) and D^2=(S-2)^2+2(1-Q).
    # The bounds are evaluated with Arb, without conversions to floating point.
    U = {}
    for i in range(1,91):
        r = A(i)/100
        lowest = 1-r.sqrt()
        d = (2-2*r).sqrt()
        span = A(86)/1000
        delta = (2*r).sqrt()
        t = 1+(3*r).sqrt()
        bound = A(36)/100 + span*delta/(2*lowest*lowest*d)
        bound += span*(1+delta/(2*lowest))*t/(d**3)
        assert lowest > 0 and d > 0
        U[i] = bound
    return U

def spring_bounds():
    U = {}
    for i in range(1,26):
        r = A(i)/100
        lo, hi = 1-r.sqrt(), 1+r.sqrt()
        l, h = sq(lo), sq(hi)
        d = ((3-(3*r).sqrt())*(1-(3*r).sqrt())*lo*(1-(r/2).sqrt())).sqrt()
        span = A(90)/1000
        delta = (2*r).sqrt()*(2+(2*r).sqrt())
        bound = A(112)/100 + span*(2+delta/l)/d
        bound += 4*span*(h+delta/2)*(2*h-l)/(d**3)
        assert l > 0 and d > 0
        U[i] = bound
    return U

def replay(name, geometric=True):
    spring = (name == 'spring')
    general = name in ('universal','spring')
    bounds = spring_bounds() if spring else (radial_bounds() if general else None)
    witness = json.loads((ROOT/'data'/(name+'.json')).read_text('ascii'))
    law, prices, dual = (witness[k] for k in ('law','prices','potentials'))
    assert all(type(x) is int for x in law + dual + list(prices.values()))
    assert len(law) == 38 and len(dual) == 110 and len(WORDS) == 90 and len(EDGE) == 18
    assert 0 < min(law[:2]) and sum(law[:2]) <= (9000000 if spring else 8600000) and max(map(abs,law[2:])) <= (16000000 if spring else 8000000)
    assert all(law[2+i] == law[20+i] == 0 for i, (e,_) in enumerate(EDGE) if e == (0,0))
    assert min(prices.values()) >= 0
    assert set(prices) == {code(p) for p in combinations_with_replacement(product(ALPHA,repeat=2),3)}
    p = dict(zip(WORDS,dual[2:92]))
    def data(pairs):
        a, beta = zip(*pairs)
        w, t, u = [], [], []
        total = 0
        for i in range(3):
            j, k = (i+1)%3, (i+2)%3
            w.append({0:0,1:law[0],-1:-law[1]}[a[i]])
            if a[i]:
                total += p[a[i],canonical((beta[k],a[j],a[k],beta[j]))]
            if a[i] == beta[i]:
                t.append(0)
                u.append(0)
            else:
                idx = EDGE.index((tuple(sorted((a[j],a[k]))),tuple(sorted((a[i],beta[i])))))
                sign = 1 if a[i] < beta[i] else -1
                total += sign*dual[92+idx]
                t.append(sign*law[2+idx])
                u.append(sign*law[20+idx])
        r = prices[code(sorted(pairs))]
        assert 100*r <= total
        if not any(a):
            assert r == 0 and not any(t+u+w)
        return w,t,u,r
    for pairs in product(product(ALPHA,repeat=2),repeat=3):
        data(pairs)
    print(name, "729 ordered labelings and 165 prices checked")
    for n, c, cap in ((5,1,dual[0]),(7,-1,dual[1])):
        def cycle(z):
            return sum(p[c,canonical((z+z)[i:i+4])] for i in range(n))
        maximum = max(cycle(z) for z in product(ALPHA, repeat=n))
        assert maximum <= cap
        if spring and n == 7:
            z = (-1,-1,-1,0,0,0,0)
            values = [p[c,canonical((z+z)[i:i+4])] for i in range(7)]
            assert values == [56805347,50046240,33123840,28424304,33123840,50046240,56805347]
            assert sum(values) == maximum
            assert max(p[-1,w] for a,w in WORDS if a == -1) == p[-1,(0,0,-1,1)] == 97772135
        print(n, "cycles", 3**n, "max", maximum, "cap", cap)
    factor = A(5)/2 if spring else (1 if name == 'shear' else 10)
    five, seven = (factor*(PI*law[i]/(3*SCALE)-A(dual[i])/(100*SCALE)) for i in (0,1))
    lower = {'lengths':(29105403,20861077), 'universal':(28354797,21041384),
             'shear':(2155568,1503926),'spring':(7233073,5380590)}[name]
    if spring:
        assert five < A(73)/1000 and seven < A(54)/1000
        assert 110*11385600 < 100*sum(lower)
    elif general:
        assert five < A(284)/1000 and seven < A(211)/1000
        assert 109*45285800 < 100*sum(lower)
    assert five > A(lower[0])/SCALE and seven > A(lower[1])/SCALE
    print("Five, seven, pair", *(v.str(18) for v in (five,seven,five+seven)), flush=True)
    if not geometric:
        return
    count, depth, used = 0, 0, 0
    def certify(pairs):
        nonlocal used
        a, b, d, r = data(pairs)
        if not any(a):
            return
        used += 1
        w,t,u = [[A(i)/SCALE for i in row] for row in (a,b,d)]
        price = A(r)/SCALE
        @lru_cache(maxsize=30000)
        def gap(x,y,z):
            coord, normalized, B, dev = node(x,y,z,general,spring)
            energy = B if name == 'shear' else normalized
            return energy+price-sum(w[i]*dev[i]+(coord[i]-1)*(t[i]+u[i]*(coord[i]-1)) for i in range(3))
        rates = {1:73,-1:54,0:0} if spring else {1:284,-1:211,0:0}
        threshold = sum(rates[e] for e,_ in pairs)
        def visit(x,y,z,n,level):
            nonlocal count, depth
            depth = max(depth,level)
            count += 1
            if general:
                # Extremal squared norms of y=x-1 (x is length for spring, squared length for Q) on an integer dyadic box.
                mn = sum(max(0, a, -a-n)**2 for a in (x,y,z))
                if 1000*mn > threshold*N*N:
                    return
                mx = sum(max(abs(a),abs(a+n))**2 for a in (x,y,z))
                index = (100*mx+N*N-1)//(N*N)
                err = 3*bounds[index]*sq(A(n)/N)/8 if index in bounds else None
            else:
                err = 3*K*sq(n*STEP)/8
            if err is not None and all(gap(x+i*n,y+j*n,z+k*n) > err for i,j,k in CORNERS):
                return
            if n <= 1:
                raise ArithmeticError((name,code(pairs),x,y,z,gap(x,y,z)))
            m = n//2
            for i,j,k in CORNERS:
                visit(x+i*m,y+j*m,z+k*m,m,level+1)
        if general:
            visit(-N,-N,-N,2*N,0)
        else:
            visit(0,0,0,N,0)
        gap.cache_clear()
    for pairs in combinations_with_replacement(product(ALPHA,repeat=2),3):
        certify(pairs)
    assert used == 155
    expected = {'spring':(1740163,13),'universal':(2642075,11),
                'lengths':(998779,11),'shear':(929211,11)}
    if (count,depth) != expected[name]:
        print("Traversal differs from the reference run. Every box was still checked.")
    print(name, "verified", used, "used classes,", count, "boxes, maximum depth", depth, flush=True)
    node.cache_clear()

if __name__ == '__main__':
    if sys.argv[1:] not in ([], ['--finite-only']):
        raise SystemExit("usage: verify.py [--finite-only]")
    analytic_bounds()
    relaxation()
    for label in ('spring','universal','lengths','shear'):
        replay(label, len(sys.argv)==1)
    print("PASS" if len(sys.argv)==1 else "Finite replay only. Continuous boxes skipped.")
