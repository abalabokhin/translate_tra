// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DFLOZEM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFLOZEM~

IF ~  NumberOfTimesTalkedTo(0)
!Global("Flozem_Gone","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #7941 /* ~Greetings.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19343 /* ~I'm Flozem. Who are you?~ */
  IF ~~ THEN REPLY #19352 /* ~I'm <GABBER>.~ */ GOTO 2
  IF ~~ THEN REPLY #19373 /* ~What kind of a mother names her child "Flozem"?~ */ GOTO 3
  IF ~  Global("Flozem_Portrait","GLOBAL",1)
~ THEN REPLY #19374 /* ~You're the one who drew the portrait of Marketh, aren't you?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #19375 /* ~Hmm. Nice to meet you, <GABBER>. What are you doing in here?~ */
  IF ~~ THEN REPLY #19376 /* ~I'm looking for Marketh.~ */ GOTO 5
  IF ~~ THEN REPLY #19378 /* ~Nothing. I'll be leaving now. Farewell.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #19379 /* ~My mother didn't name me. I was named by the headmistress of an orphanage. I still hate that bitch. What are you doing in here?~ */
  IF ~  Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #9796 /* ~I'm looking for Marketh.~ */ GOTO 5
  IF ~~ THEN REPLY #19378 /* ~Nothing. I'll be leaving now. Farewell.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.2 9.0
  SAY #19382 /* ~Yeah... So what?~ */
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #19383 /* ~So, I think you should pursue it as a career. You have a lot of talent. Trust me, I'm a man of the art world.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,19342)
SetGlobal("Flozem_Gone","GLOBAL",1)
~ GOTO 7
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #19384 /* ~So, I think you should pursue it as a career. You have a lot of talent. Trust me, I'm a woman of the art world.~ */ DO ~AddXP2DA("Level_10_Easy")
DisplayStringNoNameDlg(Myself,19342)
SetGlobal("Flozem_Gone","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #19387 /* ~Uh, well. I just thought it was nice, that's all.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 8.0
  SAY #19385 /* ~Oh, sure. He's upstairs, in the bedroom to the north.~ */
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1 3.1 8.1
  SAY #19388 /* ~Sure. See you later.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0 4.1
  SAY #19389 /* ~Really? I've thought about it before, but... I never dreamed I could actually make money doing it. Tempus knows I'm never going to get anywhere by hanging out in the bowels of this mountain with Marketh and my idiot brother. That's it. You convinced me. I'm getting out of this place. Farewell.~ */
  IF ~~ THEN DO ~DropInventory()
Wait(1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.2
  SAY #19390 /* ~Thanks. What are you doing in here, anyway?~ */
  IF ~  Global("Know_Marketh","GLOBAL",1)
~ THEN REPLY #9796 /* ~I'm looking for Marketh.~ */ GOTO 5
  IF ~~ THEN REPLY #19378 /* ~Nothing. I'll be leaving now. Farewell.~ */ GOTO 6
END

IF ~  NumTimesTalkedToGT(0)
!Global("Flozem_Gone","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #19538 /* ~Again, greetings. Can I help you with something?~ */
  IF ~  Global("Flozem_Portrait","GLOBAL",1)
~ THEN REPLY #19539 /* ~You're the one who drew the portrait of Marketh, aren't you?~ */ GOTO 4
  IF ~~ THEN REPLY #19540 /* ~No, not right now. Farewell, Flozem.~ */ EXIT
END
