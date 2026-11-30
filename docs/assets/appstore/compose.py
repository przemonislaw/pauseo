import sys, os
from PIL import Image, ImageDraw, ImageFont
lang=sys.argv[1]
base=os.path.expanduser("~/Desktop/pauseo-screens")
caps={
"pl":[("01_runda","Chce Ci się zapalić?\nPrzejdźmy przez te 2 minuty."),
      ("02_slip","Wpadka\nniczego nie zeruje."),
      ("03_akcje","Jedna mała akcja\nzamiast walki."),
      ("04_trigger","Jedno pytanie:\nco to uruchomiło?"),
      ("05_koniec","Każdy przetrwany\ncraving się liczy."),
      ("06_prywatnosc","Bez konta.\nDane zostają w telefonie.")],
"en":[("01_round","Want to smoke?\nLet's get through 2 minutes."),
      ("02_slip","A slip doesn't\nreset anything."),
      ("03_actions","One small action\ninstead of a fight."),
      ("04_trigger","One question:\nwhat set it off?"),
      ("05_done","Every craving you get\nthrough counts."),
      ("06_privacy","No account.\nYour data stays on your phone.")]}
W,H=1320,2868
BG=(57,48,128); FG=(255,255,255)
font=ImageFont.truetype("/System/Library/Fonts/SFNS.ttf",84)
try: font.set_variation_by_name("Bold")
except Exception as e: print("no variation",e)
out=os.path.join(base,"final-"+lang); os.makedirs(out,exist_ok=True)
for name,cap in caps[lang]:
    src=os.path.join(base,"raw-"+lang,name+".png")
    if not os.path.exists(src): print("missing",src); continue
    canvas=Image.new("RGB",(W,H),BG); d=ImageDraw.Draw(canvas)
    d.multiline_text((W/2,330),cap,font=font,fill=FG,anchor="mm",align="center",spacing=24)
    shot=Image.open(src).convert("RGB")
    sw=int(W*0.80); sh=int(shot.height*sw/shot.width)
    shot=shot.resize((sw,sh),Image.LANCZOS)
    mask=Image.new("L",(sw,sh),0); ImageDraw.Draw(mask).rounded_rectangle((0,0,sw,sh),radius=90,fill=255)
    x=(W-sw)//2; y=560
    border=Image.new("L",(sw+24,sh+24),0); ImageDraw.Draw(border).rounded_rectangle((0,0,sw+23,sh+23),radius=100,fill=255)
    canvas.paste((30,24,70),(x-12,y-12),border)
    canvas.paste(shot,(x,y),mask)
    canvas.save(os.path.join(out,name+".png"))
print("done",out)
