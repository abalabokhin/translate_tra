// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSETH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSETH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7957 /* ~Papers, please.~ */
  IF ~~ THEN REPLY #11484 /* ~Uh... what?~ */ DO ~SetGlobal("Know_Seth","GLOBAL",1)
AddJournalEntry(34244,INFO)
~ GOTO 1
  IF ~~ THEN REPLY #11485 /* ~We don't have the papers you're looking for.~ */ DO ~SetGlobal("Know_Seth","GLOBAL",1)
Enemy()
AddJournalEntry(34243,INFO)
~ GOTO 2
  IF ~~ THEN REPLY #11486 /* ~Sorry. I must have left them at home. Farewell.~ */ DO ~SetGlobal("Know_Seth","GLOBAL",1)
Enemy()
AddJournalEntry(34243,INFO)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11492 /* ~Hmm. I don't suppose you were *told* to come here by someone in the Kraken Society, were you?~ */
  IF ~~ THEN REPLY #11493 /* ~Nope. I don't know what you're talking about.~ */ DO ~Enemy()
~ GOTO 2
  IF ~  Race(LastTalkedToBy,HALFLING)
~ THEN REPLY #11496 /* ~No, brother. I heard that one of my fellows was up in the big time down here and I came a lookin'. Sorry for the intrusion. How's about giving a distant kinsman some work?~ */ GOTO 13
  IF ~~ THEN REPLY #11497 /* ~Yep. That's right. Me and the Kraken Society... we go way back. Ahh... the good old "Kraken Days."~ */ DO ~Enemy()
AddJournalEntry(34240,INFO)
~ GOTO 4
  IF ~  CheckStatGT(LastTalkedToBy,12,INT)
CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #11498 /* ~Yes. I have connections with the Kraken Society. I've done some jobs for them in the past, so they thought they could trust me with a job here.~ */ DO ~AddJournalEntry(34239,INFO)
~ GOTO 5
  IF ~~ THEN REPLY #11499 /* ~Er... I think I should go now. Farewell.~ */ DO ~Enemy()
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #11500 /* ~How unfortunate for you. If you will excuse me...~ */
  IF ~~ THEN DO ~SetGlobal("AREA_VARBit23","MYAREA",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.4
  SAY #11501 /* ~Not so fast, chum. If you don't have the proper papers, I'm afraid you'll have to be killed. Sorry about this. I'm sure you understand.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #11502 /* ~Sure. For some reason, I just don't believe you. Sorry, old <GIRLBOY>, but we're going to have to kill you. Good day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #11503 /* ~But they didn't give you the proper papers. I suppose that's not so surprising. Very well. What's the color of the kraken?~ */
  IF ~~ THEN REPLY #11504 /* ~I don't know.~ */ DO ~Enemy()
~ GOTO 6
  IF ~~ THEN REPLY #11505 /* ~Blue.~ */ GOTO 7
  IF ~~ THEN REPLY #11506 /* ~Yellow.~ */ GOTO 7
  IF ~~ THEN REPLY #11507 /* ~Red.~ */ GOTO 7
  IF ~~ THEN REPLY #11508 /* ~White.~ */ GOTO 7
  IF ~~ THEN REPLY #11509 /* ~Green.~ */ GOTO 7
  IF ~~ THEN REPLY #11510 /* ~Purple.~ */ GOTO 8
  IF ~~ THEN REPLY #11511 /* ~Black.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #11512 /* ~I like it when a person can admit their own ignorance. I'm impressed. Now, if you'll excuse me...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 5.2 5.3 5.4 5.5 5.7
  SAY #11513 /* ~Who did you come here to work for?~ */
  IF ~~ THEN REPLY #11514 /* ~Yxunomei.~ */ GOTO 9
  IF ~~ THEN REPLY #11515 /* ~Bane.~ */ GOTO 9
  IF ~~ THEN REPLY #11516 /* ~Ilmater.~ */ GOTO 9
  IF ~~ THEN REPLY #11517 /* ~Marketh.~ */ GOTO 9
  IF ~~ THEN REPLY #11518 /* ~Tempus.~ */ GOTO 9
  IF ~~ THEN REPLY #11519 /* ~Dorn.~ */ GOTO 9
  IF ~~ THEN REPLY #11520 /* ~Hrothgar.~ */ GOTO 9
  IF ~~ THEN REPLY #11521 /* ~Presio.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.6
  SAY #11522 /* ~Who did you come here to work for?~ */
  IF ~~ THEN REPLY #11523 /* ~Yxunomei.~ */ GOTO 9
  IF ~~ THEN REPLY #11524 /* ~Bane.~ */ GOTO 9
  IF ~~ THEN REPLY #11525 /* ~Ilmater.~ */ GOTO 9
  IF ~~ THEN REPLY #11526 /* ~Marketh.~ */ GOTO 10
  IF ~~ THEN REPLY #11527 /* ~Tempus.~ */ GOTO 9
  IF ~~ THEN REPLY #11528 /* ~Dorn.~ */ GOTO 9
  IF ~~ THEN REPLY #11529 /* ~Hrothgar.~ */ GOTO 9
  IF ~~ THEN REPLY #11530 /* ~Presio.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.0 7.1 7.2 7.3 7.4 7.5 7.6 7.7 8.0 8.1 8.2 8.4 8.5 8.6 8.7
  SAY #11531 /* ~Under whose banner do we fight?~ */
  IF ~~ THEN REPLY #11532 /* ~Yxunomei.~ */ GOTO 11
  IF ~~ THEN REPLY #11533 /* ~Bane.~ */ GOTO 11
  IF ~~ THEN REPLY #11534 /* ~Ilmater.~ */ GOTO 11
  IF ~~ THEN REPLY #11535 /* ~Marketh.~ */ GOTO 11
  IF ~~ THEN REPLY #11536 /* ~Tempus.~ */ GOTO 11
  IF ~~ THEN REPLY #11537 /* ~Dorn.~ */ GOTO 11
  IF ~~ THEN REPLY #11538 /* ~Hrothgar.~ */ GOTO 11
  IF ~~ THEN REPLY #11548 /* ~Presio.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 8.3
  SAY #11531 /* ~Under whose banner do we fight?~ */
  IF ~~ THEN REPLY #11514 /* ~Yxunomei.~ */ GOTO 11
  IF ~~ THEN REPLY #11515 /* ~Bane.~ */ GOTO 11
  IF ~~ THEN REPLY #11516 /* ~Ilmater.~ */ GOTO 12
  IF ~~ THEN REPLY #11517 /* ~Marketh.~ */ GOTO 11
  IF ~~ THEN REPLY #11518 /* ~Tempus.~ */ GOTO 11
  IF ~~ THEN REPLY #11519 /* ~Dorn.~ */ GOTO 11
  IF ~~ THEN REPLY #11520 /* ~Hrothgar.~ */ GOTO 11
  IF ~~ THEN REPLY #11521 /* ~Presio.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.0 9.1 9.2 9.3 9.4 9.5 9.6 9.7 10.0 10.1 10.3 10.4 10.5 10.6 10.7
  SAY #11560 /* ~Hmm. Nice try.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.2
  SAY #11561 /* ~Excellent. Marketh will want to see you as soon as possible. It's a busy time around here.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.1
  SAY #11571 /* ~Our blood isn't *that* thick, old chum. Oh... I suppose you can't cause much harm just to give Marketh a visit. Go on inside, but mind you, kinsman or not, I'll cut you down if you try anything... funny.~ */
  IF ~~ THEN REPLY #11579 /* ~Good morning and good day after that! Farewell.~ */ DO ~EscapeArea()
~ EXIT
END
