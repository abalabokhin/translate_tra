// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMARCH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMARCH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18894 /* ~AHHH! Get back you damned snake fiends! Back! BACK! I'll kill you all!~ */
  IF ~~ THEN REPLY #18906 /* ~Wait! What are you talking about?~ */ DO ~SetGlobal("Yuanti_Inferno","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18895 /* ~Huh? You can't trick me like you tricked the caravan guards! Oh no! This time, you're dead! AHHH!~ */
  IF ~~ THEN REPLY #18907 /* ~What caravan? What are you talking about? We've come here from Kuldahar. What are you doing in here?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18897 /* ~Uh... you're from Kuldahar? I suppose you don't look like those white robed imposters. Listen, it'll only be a matter of time before the snake people come in here and try to kill us all. They thought we were dead...~ */
  IF ~  !GlobalGT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",14)
~ THEN REPLY #18908 /* ~What's going on? What are you talking about?~ */ DO ~SetGlobal("Marchon_Free","GLOBAL",1)
~ GOTO 3
  IF ~  GlobalGT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",14)
~ THEN REPLY #18909 /* ~Hold on. Just calm down. We already killed them.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #18898 /* ~Don't you get it? The people in the white robes—they're not *human*. They're serpents in the form of men. There's no time to explain now! Just get out of the way or help us kill them. We're fighting our way out—NOW! CHAAAAAAAAAARGE!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #18899 /* ~CHAARR-huh? Really? You killed them? Well... thanks, I guess. My name's Marchon... Marchon of Waterdeep. My group was sleeping in the back of a caravan cart when the whole area started swarming with these, these... snake people.~ */
  IF ~~ THEN REPLY #18910 /* ~Go on.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 9.0
  SAY #18900 /* ~We played dead. Hey, I know it sounds bad, but there was no way we would have won the battle in our state. They threw us in here with all of the slaughtered caravan merchants and guards—weapons and all. I don't know how long we've been in here. Thank Tymora you came along!~ */
  IF ~~ THEN REPLY #18911 /* ~No problem. Can you watch over us while we rest? It's a long hike up to the mountainside.~ */ GOTO 6
  IF ~~ THEN REPLY #18912 /* ~Farewell, Marchon.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #18901 /* ~Sure thing! I'll wait here until you find whatever is causing this mess. I owe you my thanks as well as my life. Sleep well.~ */
  IF ~~ THEN REPLY #18913 /* ~Thanks.~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #18902 /* ~Farewell to you. I'll wait here until you find whatever is causing this mess. If you need someone to watch over you while you rest, I'm your man.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Marchon_Free","GLOBAL",1)
GlobalGT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",14)
~ THEN BEGIN 8 // from:
  SAY #18903 /* ~I'm glad as hell that we won that battle. I was afraid we were done for sure. Thanks.~ */
  IF ~~ THEN REPLY #18914 /* ~How did you wind up here?~ */ DO ~SetGlobal("Marchon_Free","GLOBAL",0)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #18904 /* ~My name's Marchon... Marchon of Waterdeep. My group was sleeping in the back of a caravan cart when the whole area started swarming with these, these... snake people.~ */
  IF ~~ THEN REPLY #18915 /* ~Go on.~ */ GOTO 5
END

IF ~  NumTimesTalkedToGT(0)
!Global("Marchon_Free","GLOBAL",1)
GlobalGT("SPRITE_IS_DEADYUAN_CULTIST","GLOBAL",14)
~ THEN BEGIN 10 // from:
  SAY #18905 /* ~Welcome back, friend. Need someone to watch over you while you rest?~ */
  IF ~~ THEN REPLY #18916 /* ~Yes, thanks.~ */ DO ~RestPartyEx(0,0,FALSE)
~ EXIT
  IF ~~ THEN REPLY #18917 /* ~No. I'm fine. Farewell, Marchon.~ */ EXIT
END
