20 poke53280,0:poke53281,0:gosub2700:printchr$(147):goto1260
40 pokerow,x:pokecol,y:printchr$(145);:return
60 pokerow,a:pokecol,b:printchr$(145);:return
80 pokerow,z:pokecol,b:printchr$(145);:return
100 gosub40:printg1$;
120 goto480
140 forrp=1torc:printchr$(rv);:next:return
160 tt=tt+1:r=1+int(rnd(1)*10):iftt>tdthenifr=10goto540
180 ifpeek(197)=6then340
200 ifpeek(197)=5then260
220 ifpeek(197)=3then300
240 goto160
260 x=x-1:ifx<1thenx=1
280 gosub40:printg1$;:goto160
300 x=x+1:ifx>21thenx=21
320 gosub40:printg2$;:goto160
340 gosub2660
360 x=x+1:y=3:gosub40:fori=1to185step5:printchr$(156);">";:next::
361 gosub40
380 fori=1to37:print" ";:next:x=x-1:y=0
400 ifx+1=athen820
420 ifx+1=a+1then820
440 ifx+1=a+2then820
460 goto160
480 a=1+int(rnd(1)*21):ifa<3thena=3
500 ifa>19thena=19
520 gosub60:printin$:goto160
540 gosub2620:z=a+1:b=b-1:gosub80:fori=1to72step2:
541 printchr$(28);chr$(95);chr$(157);chr$(157);:next
560 printchr$(29);chr$(145);chr$(206);chr$(17);chr$(17);chr$(157);
561 printchr$(205):gosub80:fori=1to36:printchr$(157);:next:
562 printchr$(29);chr$(145);chr$(17);chr$(17);chr$(157):b=b+1
580 ht=sr+((z-1)*40):rd=peek(ht)
600 ifrd=160thenrn=1:goto780
620 ifrd=231thenrn=2:goto780
640 ifrd=234thenrn=3:goto780
660 ifrd=246thenrn=4:goto780
680 ifrd=97thenrn=5:goto780
700 ifrd=117thenrn=6:goto780
720 ifrd=116thenrn=7:goto780
740 ifrd=101thenrn=8:goto780
760 ifrd=32thenrn=8:goto940
780 fori=1torn:readfe:next:pokeht,fe:restore:goto160
800 data 231,234,246,97,117,116,101,32
820 gosub60:
821 printchr$(28);chr$(157);chr$(157);chr$(60);chr$(145);chr$(158);
822 print"+";chr$(17);chr$(17);chr$(157);chr$(157);chr$(157);chr$(92);
823 print"*3";chr$(17);chr$(18);chr$(92)
840 fori=1to20:next:gosub60:
841 printchr$(157);chr$(157);chr$(145);chr$(17);chr$(17);chr$(157);
842 printchr$(157);chr$(157);chr$(17);" "
860 gosub60:
861 printchr$(145);chr$(145);chr$(157);chr$(92);chr$(17);chr$(17);
862 printchr$(157);chr$(157);chr$(157);chr$(28);"m";chr$(158);
863 printchr$(94);chr$(17);chr$(17);chr$(157);chr$(157);chr$(157);
864 printchr$(158);chr$(60);chr$(17);chr$(157);chr$(17)
880 fori=1to20:next:gosub60:
881 printchr$(145);chr$(145);chr$(157);chr$(157);chr$(157);chr$(157);
882 print"  ";chr$(17);chr$(17);chr$(157);chr$(157);chr$(157);
883 printchr$(17);chr$(157);chr$(17);" ":gosub2580
900 fori=1to20:next
920 gosub60:
921 print" ";chr$(157);chr$(17);" ";chr$(157);chr$(17);" ";chr$(157);
922 printchr$(17);" ":gosub1100
940 sc=sc+1:tt=0:goto480
960 printchr$(147);chr$(5);chr$(17);chr$(17);chr$(17);
961 print"          you hit";sc;"invaders":gosub2620:gosub2620:
962 gosub2580
980 gosub2580:gosub2580:gosub2580:
981 printchr$(17);chr$(17);chr$(17);"              try again?   "
1000 gosub2620:getc$:ifc$=""then1000
1020 ifc$<>"y"andc$<>"n"then1000
1040 ifc$="n"thenprintchr$(147):end
1060 sc=0:goto2040
1080 rem------generate stars------------
1100 sr=sr-2:p=46
1120 pokesr+15,p:pokesr+28,p:pokesr+127,p:pokesr+158,p:pokesr+175,p:
1121 pokesr+226,p
1140 pokesr+330,p:pokesr+460,p:pokesr+474,p:pokesr+390,p:pokesr+575,p
1160 pokesr+605,p:pokesr+628,p:pokesr+703,p:pokesr+715,p:pokesr+730,p
1180 pokesr+806,p:pokesr+819,p:pokesr+837,p:pokesr+868,p:pokesr+883,p
1200 pokesr+904,p:pokesr+928,p:pokesr+947,p:pokesr+964,p:pokesr+992,p
1220 sr=sr+2:return
1240 rem-------set variables-------------
1260 row=214:col=211:x=5:y=.:
1261 in$=chr$(158)+chr$(18)+chr$(169)+chr$(17)+chr$(157)+chr$(18)
1262 in$=in$+chr$(60)+chr$(146)+chr$(17)+chr$(157)+chr$(92)+"*3"
1263 in$=in$+chr$(5):b=39
1280 g1$=chr$(159)+chr$(18)+"v"+chr$(146)+chr$(17)+chr$(157)+"+"
1281 g1$=g1$+chr$(17)+chr$(157)+chr$(18)+"v"+chr$(146)+chr$(17)
1282 g1$=g1$+chr$(157)+" "
1300 g2$=chr$(159)+chr$(145)+"  "+chr$(17)+chr$(157)+chr$(18)
1301 g2$=g2$+chr$(214)+chr$(146)+chr$(17)+chr$(157)+"+"+chr$(17)
1302 g2$=g2$+chr$(157)+chr$(18)+chr$(214)+chr$(146)+chr$(17)+chr$(157)
1303 g2$=g2$+" ":sr=1026:m=21:i=rnd(-ti)
1320 gosub1100:goto1400
1340 rem-------location routine--------
1360 pokerow,m:pokecol,y:printchr$(145);:return
1380 rem-------titles to 118----------
1400 m=m-1:gosub1360:printg1$;
1420 ifm>7then1400
1440 fori=1to200:next:gosub1360
1460 printchr$(17);chr$(29);chr$(29);:fori=1to110step10:
1461 printchr$(30);">";:next:printchr$(18);" laser gunner ";chr$(146);
1480 gosub2660:fori=1to120step10:print">";:next
1500 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to11:print" ";:
1501 next:rv=29:rc=14:gosub140
1520 fori=1to12:print" ";:next:gosub2580
1540 gosub1360:m=m+1:printchr$(17);g2$;
1560 ifm<12then1540
1580 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to200:next
1600 fori=1to170step10:printchr$(28);">";:next:gosub2620:
1601 printchr$(156);"an";
1620 fori=1to170step10:printchr$(28);">";:next:gosub2620
1640 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to17:print" ";:
1641 next:printchr$(29);chr$(29);:fori=1to17
1660 print" ";:next
1680 gosub1360:m=m+1:printchr$(17);g2$;
1700 ifm<16then1680
1720 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to200:next
1740 fori=1to112step10:printchr$(156);">";:next:gosub2620:
1741 printchr$(158);"action game";
1760 fori=1to110step10:printchr$(156);">";:next:gosub2620
1780 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to12:print" ";:
1781 next:rv=29:rc=11:gosub140
1800 fori=1to13:print" ";:next
1820 gosub1360:m=m+1:printchr$(17);g2$;
1840 ifm<22then1820
1860 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to200:next
1880 fori=1to90step10:printchr$(28);">";:next:gosub2660:
1881 printchr$(159);chr$(18);" want instructions?";chr$(146);
1900 fori=1to100step10:printchr$(28);">";:next:gosub2580
1920 gosub1360:printchr$(17);chr$(29);chr$(29);:fori=1to9:print" ";:
1921 next:rv=29:rc=19:gosub140:print
1940 fori=1to10:print" ";:next
1960 rem-----want instructions-------
1980 getc$:ifc$=""thengosub2620:gosub2620:gosub2620:gosub2580:goto1860
2000 ifc$="y"then2260
2020 rem------pick skill level---------
2040 printchr$(147);chr$(158);chr$(17);chr$(17);chr$(17);chr$(17);
2041 printchr$(17);chr$(17);"     ";chr$(18);
2042 print"  pick skill level     (1-3)";chr$(146)
2060 gosub2620:getc:ifc=0then2060
2080 ifc>3then2060
2100 printchr$(147);chr$(158);chr$(17);chr$(17);chr$(17);chr$(17);
2101 printchr$(17);chr$(17);"        ";chr$(18);" press   to begin ";
2102 printchr$(146)
2120 gosub2580:getc$:ifc$=""then2120
2140 ifc=1thentd=15
2160 ifc=2thentd=8
2180 ifc=3thentd=0
2200 rem-----build force field---------
2220 printchr$(147):gosub1100:printchr$(19);:fori=0to23:
2221 printtab(2)chr$(18);chr$(30);" ";chr$(146):next:goto100
2240 rem--------instructions----------
2260 printchr$(147);chr$(17);"  ";chr$(18);chr$(159);
2261 print" you are laser gunner on a starship "
2280 printchr$(17);" you are under attack by alien invaders"
2300 printchr$(17);"     you must move your laser into"
2320 print"    position, and fire it to destroy"
2340 print"           the alien ship"
2360 printchr$(17);chr$(17);"   you are protected by a force field"
2380 print"    but the force field is weakened"
2400 print"     with every hit by an invader"
2420 printchr$(17);chr$(17);"     a hit in a hole ends the game"
2440 printchr$(17);chr$(17);"       to move up----hit ";chr$(18);
2441 print" f3 ";chr$(146);" key"
2460 print"       to fire-------hit ";chr$(18);" f5 ";chr$(146);" key"
2480 print"       to move down--hit ";chr$(18);" f7 ";chr$(146);" key"
2500 printchr$(17);chr$(17);"        ";chr$(18);
2501 print"press space to continue";chr$(146)
2520 getc$:ifc$=""then2520
2540 goto2040
2560 rem--------sound subroutines-------
2580 pokew1,21:pokew2,129:forz=20to1step-2:pokeh1,z:pokel1,z
2600 pokeh2,int(rnd(1)*70)+3:pokel2,z:next:pokew1,0:pokew2,0:return
2620 pokew1,17:pokew2,129:forz=35to0step-7:pokeh1,z:pokel1,z:pokel2,z
2640 pokeh2,int(rnd(1)*70):next:pokew1,0:pokew2,0:return
2660 pokew1,21:forz=1to3:forzx=0to100step15:pokeh1,zx:pokel1,zx:next:
2661 next
2680 pokew1,0:return
2700 poke54296,15:poke54277,15:poke54291,65:w1=54276:w2=54290:h1=54273:
2701 l1=54272
2720 h2=54287:l2=54286:return
