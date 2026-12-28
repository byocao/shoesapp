# Draws the demo's made-up shoes (no brand, no photo): python tools/draw_shoes.py web/demo
import sys
from PIL import Image, ImageDraw
out=sys.argv[1]; S=3; W,H=720,720
def pts(l): return [(x*S,y*S) for x,y in l]
def curve(p0,p1,p2,p3,n=40):
    r=[]
    for i in range(n+1):
        t=i/n;u=1-t
        r.append((u**3*p0[0]+3*u*u*t*p1[0]+3*u*t*t*p2[0]+t**3*p3[0],u**3*p0[1]+3*u*u*t*p1[1]+3*u*t*t*p2[1]+t**3*p3[1]))
    return r
def shoe(name,bg,body,accent,sole,high=False,flip=False):
    im=Image.new('RGB',(W*S,H*S),bg); d=ImageDraw.Draw(im)
    d.ellipse([90*S,500*S,640*S,560*S],fill=tuple(int(c*.9) for c in bg))
    top=210 if high else 270
    up=[(130,470)]+curve((130,470),(118,400),(120,330),(150,top))+curve((150,top),(200,top+38),(260,top+30),(300,top+4))+curve((300,top+4),(350,350),(440,378),(520,392))+curve((520,392),(600,408),(628,440),(626,476))
    d.polygon(pts(up),fill=body)
    heel=[(130,470)]+curve((130,470),(118,400),(120,330),(150,top))+curve((150,top),(170,top+20),(190,top+26),(205,top+28))+curve((205,top+28),(190,370),(200,430),(230,470))
    d.polygon(pts(heel),fill=accent)
    toe=[(500,470)]+curve((500,470),(505,430),(520,405),(545,397))+curve((545,397),(610,412),(628,440),(626,476)); d.polygon(pts(toe),fill=accent)
    for k in range(3): d.ellipse([(300+k*46)*S,(425-k*3)*S,(322+k*46)*S,(447-k*3)*S],fill=accent)
    for i in range(5):
        x=318+i*34; y=(top+4)+(350-top)*.55+i*17+ (0 if not high else 6)
        d.line(pts([(x-16,y+20),(x+20,y-2)]),fill=sole,width=7*S)
    d.rounded_rectangle([118*S,464*S,640*S,512*S],radius=24*S,fill=sole)
    d.rounded_rectangle([118*S,494*S,640*S,516*S],radius=11*S,fill=accent)
    im=im.resize((W,H),Image.LANCZOS)
    if flip: im=im.transpose(Image.FLIP_LEFT_RIGHT)
    im.save(f'{out}/{name}.png',optimize=True)
A=[('runner',(247,236,230),(255,92,56),(35,35,40),(255,255,255),False),('court',(230,238,246),(250,250,252),(38,92,190),(214,220,228),False),
('canvas',(240,240,228),(34,110,84),(20,64,50),(252,250,240),True),('trail',(236,232,226),(92,82,72),(232,150,40),(244,240,232),False),('street',(238,232,246),(24,24,28),(140,96,220),(250,250,250),True)]
for n,*c in A: shoe(n,*c); shoe(n+'-2',*c,flip=True)
