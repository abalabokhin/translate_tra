// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNDAXUS.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNDAXUS~

IF ~  AreaCheck("OH6300")
GlobalLT("OHNSUB69","OH6300",2)
~ THEN BEGIN 0 // from:
  SAY #93122 /* ~I haven't been in a cage this long since... last month.~ [OH93122] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("OH6300")
Global("OHNSUB69","OH6300",2)
~ THEN BEGIN 1 // from:
  SAY #93131 /* ~Typical. They say they want to experiment, and then they leave you sitting in a cage. I suppose I'll head back to the Hidden Refuge now.~ [OH93131] */
  IF ~~ THEN DO ~IncrementGlobal("OHN_WM_FREED","GLOBAL",1)
AddexperienceParty(5000)
FadeFromColor([30.0],0)
MoveBetweenAreas("OH6200",[1479.965],SW)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 4.0
  SAY #88184 /* ~Wait, you're not coming? Is my whole life from now on going to consist of me getting thrown around by strangers?~ [OH88184] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #88185 /* ~On second thought, that sounds neither bad nor one jot different from my old life.~ [OH88185] */
  IF ~~ THEN REPLY #88186 /* ~You'll be fine. We tend to attract trouble. Hayes, can get you to the camp with little interference?~ */ GOTO 5
  IF ~~ THEN REPLY #88187 /* ~Good. Now go, before more Red Wizards show up.~ */ EXTERN ~OHNHAYES~ 8
END

IF ~~ THEN BEGIN 4 // from:
  SAY #88189 /* ~I think we'll get along—as a rule, escorts and muscles are two of my favorite things. Are you going to introduce us, <CHARNAME>?~ [OH88189] */
  IF ~~ THEN REPLY #88181 /* ~Daxus, this is Hayes. He'll get you to the camp safely.~ */ GOTO 2
  IF ~~ THEN REPLY #88190 /* ~No. Good riddance to you both.~ */ EXTERN ~OHNHAYES~ 6
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #88192 /* ~I'm sorry I was so reluctant to come, <CHARNAME>. I do appreciate what you've done for me.~ [OH88192] */
  IF ~~ THEN REPLY #88193 /* ~It was a pleasure.~ */ GOTO 6
  IF ~~ THEN REPLY #88194 /* ~Good. Now get going before more Red Wizards show up.~ */ EXTERN ~OHNHAYES~ 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #88195 /* ~Indeed. Thank you.~ [OH88195] */
  IF ~~ THEN EXTERN ~OHNHAYES~ 7
END

IF ~  AreaCheck("AR0513")
Global("OHN_TELANA_PLOT","GLOBAL",2)
!IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 7 // from:
  SAY #88157 /* ~You're early for my performance. Why don't you come back later? While you're at it, you might consider bringing... some different friends?~ [OH88157] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("AR0513")
Global("OHN_TELANA_PLOT","GLOBAL",2)
IfValidForPartyDialogue("NEERA")
~ THEN BEGIN 8 // from:
  SAY #88137 /* ~Hello, all. Come to gape, have you? Yes, it is I. Daxus, the famous Blue Elf of Athkatla. You know, every time I say that, it seems even less true than it was the last time I said it.~ [OH88137] */
  IF ~~ THEN DO ~SetGlobal("OHN_TELANA_PLOT","GLOBAL",3)
Face(S)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #88138 /* ~Listen, folks, if you expected a real entertainer, perhaps your garden variety megalomaniac of a mage, you're bound to be disappointed. And I know from experience that it's far better to be bound for gratification.~ [OH88138] */
  IF ~~ THEN EXTERN ~OHNDNOB1~ 1
END

IF ~~ THEN BEGIN 10 // from:
  SAY #88145 /* ~ONE of these days, I'm going to figure out why you people keep laughing. There are enough wonders in Faerûn to make bright blue skin seem ordinary, and there are chairs with more stage presence than I have. It's hard to stay so stiff pleasing the same people every night, but somehow I manage.~ [OH88145] */
  IF ~~ THEN EXTERN ~OHNDNOB1~ 2
END

IF ~~ THEN BEGIN 11 // from:
  SAY #88152 /* ~I'm glad. Really, I am. I'm so glad to see you all amused for whatever obscure reason. And whoever made that remark about me not leaving—you were right. It's not going to happen. Just the other day, a woman came by to convince me I ought to pack my bags for some "wild mage camp." I told her Delosar's Inn was camp enough for me.~ [OH88152] */
  IF ~~ THEN EXTERN ~OHNDNOB1~ 3
END

IF ~  AreaCheck("AR0513")
Global("OHN_TELANA_PLOT","GLOBAL",3)
~ THEN BEGIN 12 // from:
  SAY #88161 /* ~What? Who are you, and why are you interrupting my show? Let me guess, you'd like an autograph? Very well. It's fascinating what people will do to get me to spill a little ink.~ [OH88161] */
  IF ~~ THEN REPLY #88162 /* ~I WOULD like an autograph, actually, but that's not why I'm here.~ */ GOTO 13
  IF ~~ THEN REPLY #88163 /* ~No, I don't need an autograph. I want to talk to you about the wild mages' camp.~ */ GOTO 14
  IF ~~ THEN REPLY #88164 /* ~Stop the show now. We're getting you out of here.~ */ DO ~SetGlobal("OHN_TELANA_PLOT","GLOBAL",4)
SetGlobal("OHN_REFUGE_BURNED","GLOBAL",1)
HideAreaOnMap("OH6100")
RevealAreaOnMap("OH6200")
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT05")
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #88165 /* ~Here you are. Now let me get back to my performance.~ [OH88165] */
  IF ~~ THEN REPLY #88166 /* ~Thanks, but I can't let you do that. We're here to take you to the wild mages' camp.~ */ GOTO 14
  IF ~~ THEN REPLY #88167 /* ~No. Stop the show. We're going to get you out of here.~ */ DO ~SetGlobal("OHN_TELANA_PLOT","GLOBAL",4)
SetGlobal("OHN_REFUGE_BURNED","GLOBAL",1)
HideAreaOnMap("OH6100")
RevealAreaOnMap("OH6200")
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT05")
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1 13.0
  SAY #88168 /* ~Oh, that blasted camp! Why do people keep harassing me about it?~ [OH88168] */
  IF ~~ THEN EXTERN ~NEERAJ~ 121
END

IF ~~ THEN BEGIN 15 // from:
  SAY #88170 /* ~Well, listen here. I don't believe it. People call me the Famous Blue Elf of Athkatla and come to see me every night; if I disappeared, everyone would know. I have an income. I have a name. I've even overcome my stage fright; it may be hard to believe, but my performance anxiety used to make me shrivel right up. I can't let you take all this away.~ [OH88170] */
  IF ~~ THEN DO ~SetGlobal("OHN_TELANA_PLOT","GLOBAL",4)
SetGlobal("OHN_REFUGE_BURNED","GLOBAL",1)
HideAreaOnMap("OH6100")
RevealAreaOnMap("OH6200")
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT05")
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #88174 /* ~What? They ARE after me! I suppose you're right about all this. Very well. I should grip it tightly, you say? Easy enough.~ [OH88174] */
  IF ~~ THEN DO ~EraseJournalEntry(100040)
EraseJournalEntry(100041)
AddJournalEntry(100042,QUEST_DONE)
SetGlobal("OHN_DAXUS_ESCAPES","GLOBAL",1)
ChangeAIScript("OHNREFUG",OVERRIDE)
TakePartyItemNum("OHNAMUL1",1)
DestroyItem("OHNAMUL1")
DisplayStringHead(Myself,93669)
Face(S)
SetSequence(SEQ_CAST)
CreateVisualEffectObject("SPDIMNDR",Myself)
Wait(1)
MoveBetweenAreas("OH6300",[2194.707],SW)
~ EXTERN ~OHNREDW~ 1
END

IF ~~ THEN BEGIN 17 // from:
  SAY #88175 /* ~What? They ARE after me! I will do as you say—unless you need me to help? ~ [OH88175] */
  IF ~~ THEN REPLY #88176 /* ~Very well, but don't get yourself hurt.~ */ DO ~SetGlobal("OHN_DAXUS_FIGHTS","LOCALS",1)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
DialogueInterrupt(FALSE)
~ EXTERN ~OHNREDW~ 2
  IF ~~ THEN REPLY #88177 /* ~No. Stay put, and we'll handle it.~ */ DO ~ChangeEnemyAlly(Myself,GOODBUTBLUE)
DialogueInterrupt(FALSE)
~ EXTERN ~OHNREDW~ 2
END

IF ~  Global("OHN_DAXUS_EXIT_INN","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #90725 /* ~That was rather violent! W-what should we do now?~ [OH90725] */
  IF ~~ THEN REPLY #90726 /* ~Follow me outside. I know someone who'll take you to safety.~ */ DO ~SetGlobal("OHN_DAXUS_EXIT_INN","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT06")
~ EXIT
  IF ~~ THEN REPLY #90727 /* ~Stay here for now. I'll make sure the coast is clear.~ */ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_DAXUS_FINALE","LOCALS",0)
~ THEN BEGIN 19 // from:
  SAY #93381 /* ~Ah, camp life. Unlike the rest of my elven brothers and sisters, I've never been one for isolating myself in the middle of an impassable wood. But, well, this wood is growing on me.~ [OH93381] */
  IF ~~ THEN GOTO 21
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 123
END

IF ~~ THEN BEGIN 20 // from:
  SAY #93386 /* ~I'm not sure.~ [OH93386] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 19.0 20.0
  SAY #93387 /* ~Telana mentioned heading back to Athkatla, but she's afraid of the Cowled Wizards. Who knows? A part of me wants to return to Delosar's, as I doubt the Red Wizards will be coming back to town any time soon. Another part of me has always found anonymity liberating.~ [OH93387] */
  IF ~~ THEN REPLY #93388 /* ~I understand. Good luck with whatever you decide.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #93389 /* ~Thank you, <CHARNAME>. Farewell!~ [OH93389] */
  IF ~~ THEN DO ~SetGlobal("OHN_DAXUS_FINALE","LOCALS",1)
~ EXIT
END

IF ~  AreaCheck("OH6200")
Global("OHN_DAXUS_FINALE","LOCALS",1)
~ THEN BEGIN 23 // from:
  SAY #93390 /* ~It's always good to see you, but shouldn't you be slaying something?~ [OH93390] */
  IF ~~ THEN EXIT
END
