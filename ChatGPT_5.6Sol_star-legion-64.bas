10 rem star legion 64 - fast sprite formation
20 sa=1024:ca=55296:sp=12288
30 dim cm(5),ga(4),bi(5)
40 for i=0 to 4:read ga(i):next i
50 data 60,126,219,255,36
60 bt=1:for i=0 to 5:bi(i)=bt:bt=bt*2:next i
70 for mm=0 to 7
80 ba=sp+mm*64
90 for i=0 to 62:poke ba+i,0:next i
100 for rr=0 to 2
110 if (mm and bi(rr))=0 then goto 140
120 for yy=0 to 4:poke ba+(rr*8+yy)*3+1,ga(yy):next yy
140 next rr
150 next mm
160 goto 300
300 print chr$(147);chr$(5);"score 0000  star legion 64  lives 3"
310 print "pc arrows move   space fires   q quits"
320 for i=0 to 5:cm(i)=7:poke 2040+i,199:next i
330 poke 53269,63:poke 53271,0:poke 53277,0
340 poke 53276,0:poke 53275,0
350 for i=0 to 5:poke 53287+i,3+(i and 3):next i
360 fx=3:fy=4:di=1:mt=0:ms=9:ft=20:yp=1
370 px=19:py=22:sx=0:sy=0:sf=0:pt=0:kt=0
380 ex=0:ey=0:ef=0:et=0
390 li=3:sc=0:re=18:gm=0:sn=0
400 for bb=3 to 33 step 10
410 for xx=bb to bb+5:ad=sa+720+xx:poke ad,160:poke ca+720+xx,5:next xx
420 ad=sa+760+bb:poke ad,160:poke ca+760+bb,5
430 ad=sa+765+bb:poke ad,160:poke ca+765+bb,5
440 next bb
450 ad=sa+py*40+px:poke ad,30:poke ca+py*40+px,1
460 gosub 2000:gosub 3500
470 goto 500
500 ky=peek(197):sh=peek(653) and 1
510 if kt>0 then kt=kt-1
520 if ky=2 and sh=1 and px>1 and kt=0 then nx=px-1:gosub 700:kt=2
530 if ky=2 and sh=0 and px<38 and kt=0 then nx=px+1:gosub 700:kt=2
540 if ky=60 and sf=0 then gosub 800
550 if ky=62 then goto 4100
560 if sf=1 then gosub 850
570 if gm>0 then goto 4000
580 if ef=1 then gosub 1100
590 if gm>0 then goto 4000
600 mt=mt+1
610 if mt<ms then goto 640
620 mt=0:gosub 2200
630 if gm>0 then goto 4000
640 if ef=0 then ft=ft-1
650 if ef=0 and ft<1 then gosub 1200
660 if sn>0 then sn=sn-1:if sn=0 then poke 54276,16
670 goto 500
700 if py<fy or py>fy+2 then goto 740
710 cc=int((nx-fx)/4)
720 if cc<0 or cc>5 then goto 740
730 if nx=fx+cc*4 and (cm(cc) and bi(py-fy))<>0 then gosub 3000:return
740 poke sa+py*40+px,32:px=nx:ad=sa+py*40+px
750 poke ad,30:poke ca+py*40+px,1
760 return
800 sf=1:pt=0:sx=px:sy=py-1:ad=sa+sy*40+sx
810 poke ad,46:poke ca+sy*40+sx,1
820 poke 54276,16:poke 54273,35:poke 54276,17:sn=2
830 return
850 pt=pt+1:if pt<2 then return
860 pt=0:ad=sa+sy*40+sx:if peek(ad)=46 then poke ad,32
870 sy=sy-1
880 if sy<2 then sf=0:return
890 ad=sa+sy*40+sx
900 if ef=1 and sx=ex and sy=ey then sf=0:ef=0:poke ad,32:return
910 if peek(ad)=160 then sf=0:poke ad,32:return
920 gosub 1000
930 if sf=0 then return
940 poke ad,46:poke ca+sy*40+sx,1
950 return
1000 if sy<fy or sy>fy+2 then return
1010 cc=int((sx-fx)/4)
1020 if cc<0 or cc>5 then return
1030 if sx<>fx+cc*4 then return
1040 rr=sy-fy:bt=bi(rr)
1050 if (cm(cc) and bt)=0 then return
1060 cm(cc)=cm(cc) and (7-bt):poke 2040+cc,192+cm(cc)
1070 sf=0:re=re-1:sc=sc+100:ad=sa+sy*40+sx:poke ad,32
1080 ms=3+int(re/3):gosub 3500
1090 poke 54276,16:poke 54273,60:poke 54276,17:sn=2
1095 if re=0 then gm=1
1098 return
1100 et=et+1:if et<3 then return
1110 et=0:ad=sa+ey*40+ex:if peek(ad)=42 then poke ad,32
1120 ey=ey+1
1130 if ey>py then ef=0:return
1140 ad=sa+ey*40+ex
1150 if sf=1 and sx=ex and sy=ey then sf=0:ef=0:poke ad,32:return
1160 if peek(ad)=160 then ef=0:poke ad,32:return
1170 if ey=py and ex=px then ef=0:gosub 3000:return
1180 poke ad,42:poke ca+ey*40+ex,2
1190 return
1200 zz=int(rnd(1)*6):ff=0
1210 for tt=0 to 5
1220 cc=zz+tt:if cc>5 then cc=cc-6
1230 if cm(cc)=0 or ff=1 then goto 1280
1240 rr=2:if (cm(cc) and 4)=0 then rr=1
1250 if rr=1 and (cm(cc) and 2)=0 then rr=0
1260 ex=fx+cc*4:ey=fy+rr+1:ef=1:et=0:ff=1
1280 next tt
1290 if ef=0 then return
1300 ad=sa+ey*40+ex:poke ad,42:poke ca+ey*40+ex,2
1310 ft=28+int(rnd(1)*25)
1320 return
2000 xb=0
2010 for cc=0 to 5
2020 ax=16+fx*8+cc*32
2030 if ax>255 then ax=ax-256:xb=xb+bi(cc)
2040 poke 53248+cc*2,ax
2050 if yp=1 then poke 53249+cc*2,50+fy*8
2060 next cc
2070 poke 53264,xb
2080 return
2200 yp=0
2210 if fx+di<1 or fx+20+di>38 then fy=fy+1:di=-di:yp=1:goto 2230
2220 fx=fx+di
2230 gosub 2000
2240 if sf=1 then gosub 1000
2250 if re=0 then gm=1:return
2260 if fy+2<py then return
2270 iv=0
2280 for cc=0 to 5
2290 if cm(cc)=0 then goto 2350
2300 rr=2:if (cm(cc) and 4)=0 then rr=1
2310 if rr=1 and (cm(cc) and 2)=0 then rr=0
2320 ax=fx+cc*4:ay=fy+rr
2330 if ay>py then iv=1
2340 if ay=py and ax=px then iv=1
2350 next cc
2360 if iv=1 then gosub 3000
2370 return
3000 poke 54276,16:poke 54273,8:poke 54276,129:sn=5
3010 ad=sa+py*40+px:poke ad,42:poke ca+py*40+px,2
3020 for de=1 to 60:next de
3030 li=li-1:gosub 3500
3040 if li<1 then gm=2:return
3050 if sf=1 then ad=sa+sy*40+sx:poke ad,32:sf=0
3060 if ef=1 then ad=sa+ey*40+ex:poke ad,32:ef=0
3070 poke sa+py*40+px,32
3080 fx=3:fy=4:di=1:mt=0:px=19:yp=1
3090 ad=sa+py*40+px:poke ad,30:poke ca+py*40+px,1
3100 gosub 2000
3110 return
3500 vv=sc
3510 for dp=9 to 6 step -1
3520 poke sa+dp,48+(vv-int(vv/10)*10):poke ca+dp,1
3530 vv=int(vv/10)
3540 next dp
3550 poke sa+34,48+li:poke ca+34,1
3560 return
4000 poke 53269,0:poke 54276,16:print chr$(147);chr$(5)
4010 if gm=1 then print tab(10);"formation destroyed":goto 4040
4020 print tab(15);"game over"
4030 print:print tab(9);"the earth has fallen"
4040 print:print tab(14);"score";sc
4050 print:print tab(5);"space = restart    q = quit"
4060 ky=peek(197)
4070 if ky=60 then goto 300
4080 if ky=62 then goto 4100
4090 goto 4060
4100 poke 53269,0:poke 54276,16
4110 print chr$(147);"thanks for playing":end
