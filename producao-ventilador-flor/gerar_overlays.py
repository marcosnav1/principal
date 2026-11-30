import sys
from PIL import Image, ImageDraw, ImageFont, ImageFilter
OUT=sys.argv[1]; FAN=sys.argv[2]
W,H=1080,1920
F='/usr/share/fonts/opentype/inter/Inter-ExtraBold.otf'
def font(s): return ImageFont.truetype(F,s)
def banner(lines, y, size, fill=(255,255,255), bg=(0,0,0,200), accent=None):
    im=Image.new('RGBA',(W,H),(0,0,0,0)); d=ImageDraw.Draw(im); f=font(size)
    for i,t in enumerate(lines):
        tw=d.textlength(t,font=f); x=(W-tw)/2; yy=y+i*int(size*1.32)
        pad=26
        d.rounded_rectangle((x-pad,yy-14,x+tw+pad,yy+size+18),radius=22,fill=accent[i] if accent else bg)
        d.text((x,yy-size*0.12),t,font=f,fill=fill)
    return im
def arrow_down(d,cx,top,size,col):
    d.polygon([(cx-size,top),(cx+size,top),(cx,top+int(size*1.2))],fill=col)
# 1 hook
banner(['SEM ELETRICISTA.','SEM FURAR O TETO.'],230,84,fill=(20,20,20),accent=[(255,214,0,255),(255,255,255,255)]).save(f'{OUT}/ov1_hook.png')
# 2 benefit
banner(['LUZ + VENTILADOR','+ CONTROLE'],230,84,fill=(20,20,20),accent=[(255,255,255,255),(255,214,0,255)]).save(f'{OUT}/ov2_beneficio.png')
# 3 CTA: above bottom 20% (y<1536)
im=banner(['MENOS DE R$ 50','FRETE GRÁTIS'],1190,88,fill=(20,20,20),accent=[(255,214,0,255),(255,255,255,255)])
d=ImageDraw.Draw(im); arrow_down(d,W//2,1430,46,(255,214,0,255)); im.save(f'{OUT}/ov3_cta.png')
# inset E27 proof
im=Image.new('RGBA',(W,H),(0,0,0,0)); d=ImageDraw.Draw(im)
fan=Image.open(FAN).convert('RGB'); fan=fan.crop((6,6,fan.width-6,fan.height-6))
g=fan.convert('L').point(lambda v:255 if v<235 else 0); bb=g.getbbox()
l,t,r,b=bb; pad=20; cw=max(r-l,b-t)+2*pad; cx=(l+r)//2; cy=(t+b)//2
sq=Image.new('RGB',(cw,cw),'white'); sq.paste(fan,(cw//2-cx,cw//2-cy))
# socket = topmost dark pixel column
row=[x for x in range(l,r) if g.getpixel((x,t+3))]; sx=sum(row)/len(row)
S=380; sq=sq.resize((S,S),Image.LANCZOS); k=S/cw
tipx=(sx-(cx-cw//2))*k; tipy=(t+12-(cy-cw//2))*k
x0,y0=640,470
d.rounded_rectangle((x0-14,y0-14,x0+S+14,y0+S+140),radius=28,fill=(255,255,255,255))
im.paste(sq,(x0,y0))
f=font(36)
for i,txt in enumerate(['ROSCA E27 =','BOCAL DA LÂMPADA']):
    tw=d.textlength(txt,font=f); d.text((x0+S/2-tw/2,y0+S+12+i*46),txt,font=f,fill=(20,20,20))
tx,ty=x0+tipx-16,y0+tipy+6
d.line((tx-190,ty-150,tx-30,ty-24),fill=(255,190,0,255),width=16)
d.polygon([(tx,ty),(tx-70,ty-20),(tx-25,ty-75)],fill=(255,190,0,255))
im.save(f'{OUT}/ov_inset_e27.png')
