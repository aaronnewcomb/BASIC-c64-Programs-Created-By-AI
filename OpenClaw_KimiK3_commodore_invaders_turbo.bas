10 dim ax%(14),ay%(14),aa%(14),ac%(14),ap%(14)
11 dim bx%(2),by%(2),ba%(2)
12 hi=0:q=rnd(-ti)
20 poke 53280,0:poke 53281,0
30 print chr$(5);chr$(147)
40 print "commodore invaders"
50 print
60 print "left arrow: move left"
70 print "right arrow: move right"
80 print "space: fire"
90 print "press space to start"
95 get k$:if k$<>chr$(32) then 95
100 print chr$(147)
105 sc=0:li=3:al=15:px=20:py=22:sa=0:fd=1:mc=1:gf=0
106 pb=1904
110 for q=0to2:ba%(q)=0:bx%(q)=0:by%(q)=0:next q
115 for i=0to14
120 r=int(i/5):q=i-5*r
125 ax%(i)=8+q*6:ay%(i)=4+r*2:aa%(i)=1
126 ap%(i)=1024+ay%(i)*40+ax%(i)
130 ac%(i)=42
135 if r=0 then ac%(i)=63
140 if r=2 then ac%(i)=43
145 next i
150 for h=0to3
155 for u=0to2
160 for v=0to1
165 x=6+h*8+u:y=19+v
170 ad=1024+y*40+x
175 poke ad,160:poke ad+54272,5
180 next v
185 next u
190 next h
192 for ad=1064 to 1983
194 poke ad+54272,5
196 next ad
200 for i=0to14
205 ad=ap%(i)
210 poke ad,ac%(i)
215 next i
220 ad=pb+px
225 poke ad,30
230 gosub 7000
500 kc=0
502 if peek(198)=0 then 528
503 if kc=2 or gf<>0 then 528
505 get k$:kv=asc(k$)
510 if kv=157 then gosub 2000
515 if kv=29 then gosub 2100
520 if kv=32 then gosub 2200
525 kc=kc+1
527 goto 502
528 if sa=1 then gosub 2300
529 if al=0 then 8000
530 for j=0to2
532 if ba%(j)=1 and gf=0 then gosub 2500
535 next j
540 if gf<>0 then 8500
545 if al=0 then 8000
550 mc=mc-1
555 if mc<=0 then gosub 3000
560 if gf<>0 then 8500
565 if al=0 then 8000
570 goto 500
2000 if px=0 then return
2005 ad=pb+px:poke ad,32
2010 px=px-1
2015 ad=pb+px
2020 poke ad,30
2022 gosub 2700
2025 return
2100 if px=39 then return
2105 ad=pb+px:poke ad,32
2110 px=px+1
2115 ad=pb+px
2120 poke ad,30
2122 gosub 2700
2125 return
2200 if sa=1 then return
2205 sx=px:sy=py-1:sa=1
2210 ad=1024+sy*40+sx
2215 poke ad,46:poke ad+54272,1
2220 gosub 5000
2225 return
2300 gosub 2400
2305 if sa=1 then gosub 2400
2310 return
2400 ad=1024+sy*40+sx
2405 poke ad,32:poke ad+54272,5
2410 sy=sy-1
2415 if sy<1 then sa=0:return
2420 ad=1024+sy*40+sx
2425 v=peek(ad)
2430 if v=160 then poke ad,32:sa=0:gosub 5200:return
2432 if v<>42 and v<>43 and v<>63 then 2460
2435 f=-1
2440 for i=0to14
2445 if aa%(i)=1 and sx=ax%(i) and sy=ay%(i) then f=i:i=14
2450 next i
2455 if f>=0 then i=f:sa=0:gosub 6500:return
2460 f=0
2465 for j=0to2
2470 if ba%(j)=1 and sx=bx%(j) and sy=by%(j) then f=1:ba%(j)=0:j=2
2475 next j
2480 if f=1 then poke ad,32:poke ad+54272,5:sa=0:gosub 5200:return
2485 poke ad,46:poke ad+54272,1
2490 return
2500 ad=1024+by%(j)*40+bx%(j)
2505 if peek(ad)=33 then poke ad,32:poke ad+54272,5
2510 by%(j)=by%(j)+1
2515 if by%(j)>23 then ba%(j)=0:return
2520 ad=1024+by%(j)*40+bx%(j)
2525 v=peek(ad)
2530 if v=160 then poke ad,32:ba%(j)=0:gosub 5200:return
2535 if sa=1 and bx%(j)=sx and by%(j)=sy then 2600
2540 if sa=1 and bx%(j)=sx and by%(j)=sy+1 then 2600
2545 if bx%(j)=px and by%(j)=py then 2650
2550 poke ad,33:poke ad+54272,10
2555 return
2600 ae=1024+sy*40+sx
2605 poke ae,32:poke ae+54272,5
2606 poke ad,32:poke ad+54272,5
2610 ba%(j)=0:sa=0
2615 gosub 5200
2620 return
2650 poke ad,32:ba%(j)=0
2655 gosub 6000
2660 return
2700 for q=0to2
2710 if ba%(q)=1 and bx%(q)=px and by%(q)=py then j=q:ad=pb+px:gosub 2650:q=2
2720 next q
2730 return
3000 mc=1+int(al/6)
3005 fl=39:fr=0
3010 for i=0to14
3015 if aa%(i)=0 then 3035
3020 if ax%(i)<fl then fl=ax%(i)
3025 if ax%(i)>fr then fr=ax%(i)
3030 rem
3035 next i
3040 if fd=1 and fr>=38 then 3200
3045 if fd=-1 and fl<=1 then 3200
3050 for i=0to14
3055 if aa%(i)=0 then 3105
3060 ad=ap%(i)
3065 if peek(ad)=ac%(i) then poke ad,32
3070 ax%(i)=ax%(i)+fd
3075 ap%(i)=ap%(i)+fd
3077 ad=ap%(i)
3080 poke ad,ac%(i)
3085 if sa=1 and sx=ax%(i) and sy=ay%(i) then sa=0:gosub 6500
3090 if ay%(i)>=py then gf=2
3095 rem
3105 next i
3110 gosub 3500
3115 return
3200 fd=-fd
3205 for i=0to14
3210 if aa%(i)=0 then 3250
3215 ad=ap%(i)
3220 if peek(ad)=ac%(i) then poke ad,32
3225 ay%(i)=ay%(i)+1
3227 ap%(i)=ap%(i)+40
3230 ad=ap%(i)
3235 poke ad,ac%(i)
3240 if sa=1 and sx=ax%(i) and sy=ay%(i) then sa=0:gosub 6500
3245 if ay%(i)>=py then gf=2
3250 next i
3255 gosub 3500
3260 return
3500 if al=0 then return
3502 if ba%(0)=1 and ba%(1)=1 and ba%(2)=1 then return
3505 if rnd(1)>.3 then return
3510 q=int(rnd(1)*5)
3515 r=2
3520 i=r*5+q
3525 if aa%(i)=1 then 3545
3530 r=r-1
3535 if r>=0 then 3520
3540 return
3545 for w=0to2
3550 if ba%(w)=0 then 3570
3555 next w
3560 return
3570 bx%(w)=ax%(i):by%(w)=ay%(i)+1:ba%(w)=1
3575 ad=1024+by%(w)*40+bx%(w)
3580 if peek(ad)=160 then poke ad,32:ba%(w)=0:return
3585 poke ad,33:poke ad+54272,10
3590 return
5000 poke 54296,15:poke 54273,30:poke 54272,0
5005 poke 54277,0:poke 54278,240:poke 54276,17
5010 for t=1to3:next t
5015 poke 54276,16
5020 return
5100 poke 54296,15:poke 54273,70:poke 54272,0
5105 poke 54277,0:poke 54278,240:poke 54276,17
5110 for t=1to5:next t
5115 poke 54276,16
5120 return
5200 poke 54296,15:poke 54273,110:poke 54272,0
5205 poke 54277,0:poke 54278,240:poke 54276,17
5210 for t=1to3:next t
5215 poke 54276,16
5220 return
5300 poke 54296,15:poke 54273,8:poke 54272,0
5305 poke 54277,0:poke 54278,240:poke 54276,129
5310 for t=1to30:next t
5315 poke 54276,128
5320 return
6000 li=li-1:gosub 7000
6005 ad=pb+px
6010 poke ad,42:poke ad+54272,7
6015 gosub 5300
6020 for t=1to250:next t
6025 if li<=0 then gf=1:return
6030 for q=0to2
6035 if ba%(q)=1 then ad=1024+by%(q)*40+bx%(q)
6040 if ba%(q)=1 and peek(ad)=33 then poke ad,32
6045 ba%(q)=0
6050 next q
6055 if sa=1 then ad=1024+sy*40+sx
6060 if sa=1 and peek(ad)=46 then poke ad,32
6065 sa=0
6070 ad=pb+px:poke ad,32:poke ad+54272,5
6075 px=20
6080 ad=pb+px
6085 poke ad,30
6090 return
6500 aa%(i)=0:al=al-1
6505 sc=sc+30-10*int(i/5)
6510 if sc>hi then hi=sc
6515 poke ad,32
6520 gosub 5100
6525 gosub 7000
6530 return
7000 print chr$(19);"score";sc;" hi";hi;" lives";li;"    "
7010 return
8000 if sc>hi then hi=sc
8005 print chr$(147);chr$(158)
8010 print "you win"
8015 print
8020 print "the fleet is destroyed"
8025 goto 8700
8500 if sc>hi then hi=sc
8505 print chr$(147);chr$(28)
8510 if gf=1 then print "game over"
8515 if gf=2 then print "the invaders landed"
8520 print
8700 print "score";sc
8705 print "high score";hi
8710 print
8715 get k$:if k$<>"" then 8715
8720 print "press r to restart"
8725 print "or q to quit"
8730 get k$:if k$="" then 8730
8735 kv=asc(k$)
8740 if kv=82 or kv=114 then 100
8745 if kv=81 or kv=113 then 8760
8750 goto 8730
8760 poke 54296,0
8765 print chr$(147)
8770 end
