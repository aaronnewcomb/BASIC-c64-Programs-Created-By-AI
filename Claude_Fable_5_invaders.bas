10 rem cosmic invaders - pure basic v2
15 poke 53280,0:poke 53281,0:print chr$(142)chr$(5);
20 sd=54272:poke sd+24,15
25 poke sd+5,9:poke sd+6,0:poke sd+12,9:poke sd+13,0
30 d$=chr$(19):for i=1 to 24:d$=d$+chr$(17):next
35 cr$="":for i=1 to 38:cr$=cr$+chr$(29):next
40 bl$="":for i=1 to 17:bl$=bl$+" ":next
45 dim al(2,4),r$(2),ac(2),co(2),pt(2)
50 ac(0)=113:ac(1)=120:ac(2)=97
55 co(0)=158:co(1)=159:co(2)=153
60 pt(0)=30:pt(1)=20:pt(2)=10
65 q=rnd(-ti)
100 print chr$(147);
105 print left$(d$,8)left$(cr$,12)chr$(158)"cosmic invaders"
110 print left$(d$,11)left$(cr$,8)chr$(5)"left/right arrows : move"
115 print left$(d$,13)left$(cr$,8)"space bar : fire"
120 print left$(d$,16)left$(cr$,13)chr$(159)"press any key"
125 poke 198,0
130 get k$:if k$="" then 130
200 sc=0:li=3
205 print chr$(147);
210 fx=13:fy=3:dx=1:na=15:by=-1:ay=-1:px=19:mv=0:ov=0
215 for i=0 to 2:for j=0 to 4:al(i,j)=1:next:next
220 for i=0 to 2:gosub 900:next
225 gosub 800:gosub 850
230 poke 1944+px,30:poke 56216+px,14
300 k=peek(197)
305 if k=60 and by<0 then by=22:bx=px:poke sd+4,32:poke sd+1,60:poke sd+4,33
310 if k=2 then gosub 500
315 if by>=0 then gosub 550
320 mv=mv+1:if mv>1 or na<6 then mv=0:gosub 600
325 if ay<0 then gosub 700
330 if ay>=0 then gosub 730
335 if na=0 then 1000
340 if fy+4>=22 then 1100
342 if ov=1 then 1100
345 goto 300
500 poke 1944+px,32
505 if (peek(653) and 1)=1 then px=px-1:if px<0 then px=0
510 if (peek(653) and 1)=0 then px=px+1:if px>39 then px=39
512 if peek(1944+px)=42 then poke 1944+px,32:goto 770
515 poke 1944+px,30:poke 56216+px,14:return
550 poke 1024+by*40+bx,32
555 by=by-2:if by<1 then by=-1:return
560 t=by+1:gosub 950:if by<0 then return
565 t=by:gosub 950:if by<0 then return
570 s=1024+by*40+bx:if peek(s)=42 then by=-1:ay=-1:poke s,32:return
575 poke s,93:poke s+54272,1:return
600 fx=fx+dx:if fx>0 and fx<25 then gosub 800:return
605 fx=fx-dx:dx=-dx
610 gosub 750:fy=fy+1:gosub 800:return
700 if rnd(1)>.35 then return
705 j=int(rnd(1)*5)
710 i=2:if al(2,j)=1 then 725
715 i=1:if al(1,j)=1 then 725
720 i=0:if al(0,j)=0 then return
725 ax=fx+3*j:ay=fy+2*i+1:return
730 poke 1024+ay*40+ax,32
735 ay=ay+1:if ay>23 then ay=-1:return
740 if ay=23 and ax=px then 770
745 s=1024+ay*40+ax:if peek(s)=93 then ay=-1:by=-1:poke s,32:return
748 poke s,42:poke s+54272,10:return
750 print left$(d$,fy+1)left$(cr$,fx-1)bl$;
755 print left$(d$,fy+3)left$(cr$,fx-1)bl$;
760 print left$(d$,fy+5)left$(cr$,fx-1)bl$;
765 return
770 li=li-1:ay=-1:gosub 850
775 poke sd+11,128:poke sd+8,4:poke sd+11,129
780 for t=1 to 6:poke 1944+px,86:gosub 990:poke 1944+px,32:gosub 990:next
790 if li<1 then ov=1:return
795 poke 1944+px,30:return
800 print left$(d$,fy+1)left$(cr$,fx-1)" "r$(0)" ";
805 print left$(d$,fy+3)left$(cr$,fx-1)" "r$(1)" ";
810 print left$(d$,fy+5)left$(cr$,fx-1)" "r$(2)" ";
815 return
820 print left$(d$,fy+2*i+1)left$(cr$,fx-1)" "r$(i)" ";:return
850 print left$(d$,1)chr$(5)"score"sc"  lives"li;:return
900 r$(i)=chr$(co(i)):for q=0 to 4
905 if al(i,q)=1 then r$(i)=r$(i)+chr$(ac(i))+"  ":goto 915
910 r$(i)=r$(i)+"   "
915 next
920 return
950 if t<fy or t>fy+4 then return
955 i=t-fy:if i=1 or i=3 then return
960 i=i/2:c=bx-fx:if c<0 or c>12 then return
965 j=c/3:if j<>int(j) then return
970 if al(i,j)=0 then return
975 al(i,j)=0:na=na-1:sc=sc+pt(i):by=-1
980 poke sd+11,128:poke sd+8,30:poke sd+11,129
985 gosub 900:gosub 820:gosub 850:return
990 for q=1 to 25:next:return
1000 print left$(d$,10)left$(cr$,15)chr$(5)"you win"
1005 goto 1105
1100 print left$(d$,10)left$(cr$,15)chr$(5)"game over"
1105 print left$(d$,12)left$(cr$,15)"score"sc
1110 if sc>hs then hs=sc
1112 print left$(d$,14)left$(cr$,12)chr$(158)"high score"hs
1114 print left$(d$,16)left$(cr$,9)chr$(159)"press f to play again"
1115 poke 198,0
1120 get k$:if k$<>"f" then 1120
1125 goto 200
