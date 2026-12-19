// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTALLU.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTALLU~

IF ~  Global("ohr_meems_tunnel_boom","global",1)
HasItem("ohrgrog",Myself)
~ THEN BEGIN 0 // from:
  SAY #84702 /* ~Huh? Who—who're you then?~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #84703 /* ~You can call me <CHARNAME>. I believe you have something I need.~ */ GOTO 7
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #84703 /* ~You can call me <CHARNAME>. I believe you have something I need.~ */ GOTO 8
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84704 /* ~Never you mind who I am, you pathetic drunkard. If you want to keep your job—if you want to keep your life—hand over the grog. NOW.~ */ GOTO 1
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84704 /* ~Never you mind who I am, you pathetic drunkard. If you want to keep your job—if you want to keep your life—hand over the grog. NOW.~ */ GOTO 2
  IF ~~ THEN REPLY #84705 /* ~Someone you wouldn't want to see singular, much less double.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #84706 /* ~Sure, sure, okay. Right away, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~GiveItem("ohrgrog",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #84707 /* ~Now—now hold, just hold on a... a second there. You want my grog?~ */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #84708 /* ~Please.~ */ GOTO 3
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #84708 /* ~Please.~ */ GOTO 4
  IF ~~ THEN REPLY #84709 /* ~I want your head on a pike, you insolent worm. But for now, I'll settle for taking your poison away from you.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,11,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #84710 /* ~I'll settle for it.~ */ GOTO 6
  IF ~  OR(2)
CheckStatLT(Player1,12,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #84710 /* ~I'll settle for it.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #84711 /* ~All right, all right. See. Nothin' lost bein' p'lite.~ */
  IF ~~ THEN DO ~GiveItem("ohrgrog",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.4
  SAY #84712 /* ~ 'S gonna take more 'n "please" t' get me to part wi' this magical elix—elix—eliquor.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4 2.2
  SAY #84713 /* ~I'll show YOU a—a head on a pike. You'll see, you'll ALL see...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #84714 /* ~Yeah'll right. Take it. Choke on it. Choke on it b'fore y'drink it, y'lousy bassert.~ */
  IF ~~ THEN DO ~GiveItem("ohrgrog",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #84715 /* ~Oh, aye. I've got what you need all right.~ */
  IF ~~ THEN REPLY #84716 /* ~The grog. Hand it over.~ */ GOTO 9
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84717 /* ~And I've got what you need right here...~ */ EXTERN ~RASAA25J~ 190
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84717 /* ~And I've got what you need right here...~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 0.1
  SAY #84719 /* ~Are you with the Shar-Sharrans? I don't rec'nize you.~ */
  IF ~~ THEN REPLY #84720 /* ~Of course I'm with the Sharrans, you idiot. Who else would be wandering around? Now, Alorgoth needs the grog to perform some sort of spell, so hand it over.~ */ GOTO 12
  IF ~~ THEN REPLY #84721 /* ~No, I'm actually with the dwarves. You know, the ones you helped drive from their home?~ */ GOTO 14
  IF ~~ THEN REPLY #84722 /* ~I know. If you did, you'd never have let me get this close.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #84701 /* ~Y'want some o' my drink, huh? An' what's that worth t' you? Be—*hic*—creative, now. Th' grog's reeeal good.~ */
  IF ~  Gender(Player1,FEMALE)
IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84723 /* ~Give me the grog, and you'll not find me unappreciative.~ */ EXTERN ~HEXXA25J~ 3
  IF ~  Gender(Player1,FEMALE)
!IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84723 /* ~Give me the grog, and you'll not find me unappreciative.~ */ GOTO 15
  IF ~~ THEN REPLY #84724 /* ~Oh, I'll get creative, all right. When this is done, they won't even recognize you.~ */ GOTO 11
  IF ~~ THEN REPLY #84725 /* ~It's worth more than your wretched life.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.3
  SAY #84726 /* ~See now, thass what we—what we call a mistake. You could've been—been friendly. 'N now I gotta be UNfriendly.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2 9.2
  SAY #84727 /* ~Awwww, crap! Ye're—ye're—ye're a whadjacallit, a one of those things... On your guard, intruder!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.0
  SAY #84728 /* ~Al'rgoth needs it. Whyncha say so? Here, take it, take it! Tell—tell'm Tallus kept it safe for'm.~ */
  IF ~~ THEN DO ~GiveItem("ohrgrog",Player1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 7.2
  SAY #84729 /* ~Thass not—not what I had in mind. Havatcha!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 8.1
  SAY #84730 /* ~Oho! So thass the way 'tis. Well, you just made—madejer first error. On your guardian!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 9.1
  SAY #84731 /* ~Seriously, <CHARNAME>? Have you no shame?~ */
  IF ~~ THEN DO ~GiveItem("ohrgrog",Player1)
Wait(1)
PlayDead(24000)
~ EXIT
END

IF ~  Global("ohr_meems_tunnel_boom","global",0)
HasItem("ohrgrog",Myself)
~ THEN BEGIN 16 // from:
  SAY #84733 /* ~Huh? Who—who're you then?~ */
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #84734 /* ~You can call me <CHARNAME>.~ */ GOTO 18
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #84734 /* ~You can call me <CHARNAME>.~ */ GOTO 17
  IF ~~ THEN REPLY #84735 /* ~Never you mind who I am, you pathetic drunkard.~ */ GOTO 17
  IF ~~ THEN REPLY #84736 /* ~Someone you wouldn't want to see singular, much less double.~ */ GOTO 22
END

IF ~~ THEN BEGIN 17 // from: 16.1 16.2
  SAY #84737 /* ~Are you with the Shar-Sharrans? I don't rec'nize you.~ */
  IF ~~ THEN REPLY #84738 /* ~Of course I'm with the Sharrans, you idiot. Who else would be wandering around here?~ */ GOTO 22
  IF ~~ THEN REPLY #84739 /* ~No, I'm actually with the dwarves. You know, the ones you helped drive from their home?~ */ GOTO 23
  IF ~~ THEN REPLY #84740 /* ~I know. If you did, you'd never have let me get this close.~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #84741 /* ~That—that—that *hic* that is SPECTACULAR. I'm—m'name is Tallus.~ */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84742 /* ~It's good to meet you, Tallus.~ */ EXTERN ~RASAA25J~ 191
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #84742 /* ~It's good to meet you, Tallus.~ */ GOTO 19
  IF ~~ THEN REPLY #84743 /* ~I've heard of you, Tallus. And by heard, I meant smelled, from fifty feet away.~ */ GOTO 20
  IF ~~ THEN REPLY #84744 /* ~Farewell, Tallus.~ */ GOTO 24
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #84746 /* ~Hey. Y'wanna go somewhere a l'il more... private? We can, I dunno. Talk 'bout things.~ */
  IF ~~ THEN REPLY #84747 /* ~I don't think so.~ */ GOTO 20
  IF ~~ THEN REPLY #84748 /* ~Talking doesn't really seem like something you've a gift for.~ */ GOTO 20
  IF ~~ THEN REPLY #84749 /* ~I'm afraid I can't at the moment. I've got to slaughter some Sharran mercenaries. Maybe later?~ */ GOTO 24
END

IF ~~ THEN BEGIN 20 // from: 18.2 19.0 19.1 24.0
  SAY #84750 /* ~See now, thass what we—what we call a mistake. You could've been—been friendly. 'N now I gotta be UNfriendly.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 17.2
  SAY #84751 /* ~Awwww, crap! Ye're—ye're—ye're a whadjacallit, a one of those things... On your guard, intruder!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 16.3 17.0
  SAY #84752 /* ~ 'S a good point. Pass, friend!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 17.1
  SAY #84753 /* ~Oho! So thass the way 'tis. Well, you just made—madejer first error. On your guardian!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 18.3 19.2
  SAY #84754 /* ~Hold on now. Where'dja think ye're goin'?~ */
  IF ~~ THEN GOTO 20
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 191
END

IF ~  !HasItem("ohrgrog",Myself)
RandomNum(3,1)
~ THEN BEGIN 25 // from:
  SAY #84698 /* ~*hic*~ */
  IF ~~ THEN EXIT
END

IF ~  !HasItem("ohrgrog",Myself)
RandomNum(3,2)
~ THEN BEGIN 26 // from:
  SAY #84699 /* ~Tellin' me... can't drink on the job. Buncha... don't... *hic*~ */
  IF ~~ THEN EXIT
END

IF ~  !HasItem("ohrgrog",Myself)
RandomNum(3,3)
~ THEN BEGIN 27 // from:
  SAY #84700 /* ~An' they're all dead!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
