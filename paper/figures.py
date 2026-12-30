"""Vector diagrams. Only layout uses floating point. No certificate data are taken from here."""
from math import cos, sin, pi
from pathlib import Path
import reportlab
from reportlab.pdfgen.canvas import Canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont

fonts = Path(reportlab.__file__).parent/"fonts"
pdfmetrics.registerFont(TTFont("Vera",str(fonts/"Vera.ttf")))
pdfmetrics.registerFont(TTFont("VeraBold",str(fonts/"VeraBd.ttf")))
from reportlab.lib.colors import HexColor as color

root = Path(__file__).resolve().parent
ink = color("#172E40")
teal = color("#007266")
red = color("#A03820")
soft = color("#DDEFEA")
grey = color("#627684")
mist = color("#EDF2F4")
white = color("#FFFFFF")
thin = color("#B9CAD0")

def start(name, width, height):
    global c
    c = Canvas(str(root/(name+".pdf")), pagesize=(width,height),invariant=True,pageCompression=1,initialFontName="Vera")
    c.setTitle("Cyclic compatibility in triangular meshes")
    c.setAuthor("Nicholas Oxford")
    c.setLineCap(1)
    c.setLineJoin(1)

def text(x,y,t,size=9,col=ink,bold=False):
    c.setFont("VeraBold" if bold else "Vera",size*.91)
    c.setFillColor(col)
    c.drawCentredString(x,y,t)

def segment(p,q,col=grey,w=1):
    c.setStrokeColor(col)
    c.setLineWidth(w)
    c.line(*p,*q)

def triangle(a,b,d,fill=soft,stroke=ink,w=1.15):
    path = c.beginPath()
    path.moveTo(*a)
    path.lineTo(*b)
    path.lineTo(*d)
    path.close()
    c.setFillColor(fill)
    c.setStrokeColor(stroke)
    c.setLineWidth(w)
    c.drawPath(path, stroke=1, fill=1)

def disk(p,s,r=7):
    x,y=p
    paint = {"+":teal,"-":red,"0":grey,"o":white}[s]
    c.setStrokeColor(ink if s=="o" else white)
    c.setFillColor(paint)
    c.setLineWidth(1)
    c.circle(x,y,r,fill=1,stroke=1)
    if s=="0":
        text(x,y-3,"0",9,white,True)
    elif s in ("+","-"):
        segment((x-r*.40,y),(x+r*.40,y),white,1.55)
        if s=="+":
            segment((x,y-r*.40),(x,y+r*.40),white,1.55)

def pol(p,a,r):
    return p[0]+r*cos(a),p[1]+r*sin(a)

def model(center,angles,labels,title,subtitle):
    x,y=center
    u,v,w=[i*pi/450 for i in angles]
    base=89
    p=(x-base/2,y)
    q=(x+base/2,y)
    t=pol(p,v,base*sin(w)/sin(u))
    triangle(p,q,t)
    for i,label,j in zip((t,p,q),labels,angles):
        disk(i,label,7.8)
    text(x,130,title,10,ink,True)
    text(x,5,subtitle,8.9,grey)

start("obstruction",458,144)
model((70,35),(192,129,129),("+","-","-"),"I    Two copies","192, 129, 129")
model((222,35),(172,128,150),("+","-","0"),"II    Three copies","172, 128, 150")
text(383,130,"III    Seven neighbours",10,ink,True)
O=(383,74)
nodes=[pol(O,pi/2+pi/7-i*2*pi/7,44) for i in range(7)]
for i,p in enumerate(nodes):
    segment(O,p,thin,.75)
    segment(p,nodes[(i+1)%7],ink,1.1)
segment(nodes[0],nodes[1],red,3.4)
for i,p in enumerate(nodes):
    disk(p,"+" if i%2==0 and i>0 else "o",6.1)
disk(O,"-",7.8)
text(383,5,"Alternation fails at the top",8.9,red)
for x in (146,302):
    segment((x,9),(x,137),thin,.55)
c.showPage()
c.save()

start("links",458,150)
text(109,136,"A    Opposite labels exchange places",9.6,ink,True)
p,q=(111,37),(111,114)
a,b=(38,82),(180,65)
triangle(a,p,q,mist,grey)
triangle(b,p,q,soft,grey)
segment(p,q,teal,2.6)
for pt,s in zip((a,b,p,q),("-","+","0","+")):
    disk(pt,s,7.8)
text(78,75,"L",11,ink,True)
segment((138,72),(143,72),ink,1.2)
text(148,68,"L",11,ink,True)
text(109,8,"The shared side has the same length",8.8,grey)
segment((225,8),(225,141),thin,.55)
text(343,136,"B    One face reads four neighbours",9.6,ink,True)
O=(343,72)
ring=[pol(O,pi/2+3*pi/7-i*2*pi/7,50) for i in range(7)]
for i,p in enumerate(ring):
    triangle(O,p,ring[(i+1)%7],soft if i in (0,2) else mist,thin,.72)
triangle(O,ring[1],ring[2],color("#B6DCD3"),teal,1.45)
for i in (0,1,2):
    segment(ring[i],ring[i+1],teal,2)
for i,s in enumerate(("0","+","-","+","0","0","-")):
    disk(ring[i],s,7)
disk(O,"-",8)
for i,txt in enumerate(["1","2","3","4"]):
    x,y=ring[i]
    text(x+((-1 if i<2 else 1)*(14 if i in (0,3) else 12)),y+(0 if i in (0,3) else 1)-3,txt,8.5,teal,True)
text(343,4,"The central sector gives  0, +, -, +",8.8,grey)
c.showPage()
c.save()

start("torus",458,124)
a,b,d,e=.5844,.6851,.8763,.4340
for flip in [False,True]:
    cx=113 if not flip else 345
    def vertex(i,j):
        return (cx+48*(sum([a,d][:i])+sum([a,d][:j])-a-d),
                62+48*(sum([b,e][:i])-sum([b,e][:j])))
    for i,j in [(0,0),(1,0),(0,1),(1,1)]:
        P,Q,R,S=vertex(i,j),vertex(i+1,j),vertex(i,j+1),vertex(i+1,j+1)
        accent=(i,j)==(0,0)
        fill=soft if accent else mist
        triangle(P,Q,S,fill,fill,.1)
        triangle(P,R,S,fill,fill,.1)
        for u,v in [(P,Q),(P,R),(Q,S),(R,S)]:
            segment(u,v,grey,.9)
        u,v=(P,S) if accent and flip else (Q,R)
        segment(u,v,(teal if flip else red) if accent else grey,2.3 if accent else .95)
    for i in range(3):
        for j in range(3):
            p=vertex(i,j)
            if flip: disk(p,"-" if i%2==j%2 else "+",6.6)
            else:
                c.setFillColor(ink)
                c.circle(*p,2.5,fill=1,stroke=0)
segment((214,62),(244,62),teal,1.35)
segment((237,67),(244,62),teal,1.35)
segment((237,57),(244,62),teal,1.35)
c.showPage()
c.save()
