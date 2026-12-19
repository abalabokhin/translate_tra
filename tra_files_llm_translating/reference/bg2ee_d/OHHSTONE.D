// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHSTONE.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHSTONE~

IF ~  Global("OHH_stoneface","OH7200",0)
~ THEN BEGIN 0 // from:
  SAY #84495 /* ~Who would enter the Tomb of the Prophet Unproved?~ */
  IF ~~ THEN GOTO 1
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN2J~ 64
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #84522 /* ~Answer now or return from whence you came.~ */
  IF ~~ THEN REPLY #84523 /* ~I am <GABBER>.~ */ DO ~SetGlobal("OHH_stoneface","OH7200",1)
SetGlobal("OHH_charname","LOCALS",1)
~ GOTO 4
  IF ~~ THEN REPLY #84524 /* ~Why do you ask?~ */ GOTO 2
  IF ~~ THEN REPLY #84789 /* ~That is no concern of yours.~ */ DO ~SetGlobal("OHH_stoneface","OH7200",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1 1.2 2.1 2.3
  SAY #84522 /* ~Answer now or return from whence you came.~ */
  IF ~~ THEN REPLY #84525 /* ~That is no concern of yours.~ */ GOTO 4
  IF ~~ THEN REPLY #84526 /* ~And if I don't want to answer?~ */ GOTO 2
  IF ~~ THEN REPLY #84527 /* ~I am Killen of the Shining Plains.~ */ DO ~SetGlobal("OHH_stoneface","OH7200",1)
SetGlobal("OHH_killen","LOCALS",1)
~ GOTO 3
  IF ~~ THEN REPLY #84528 /* ~I will not.~ */ GOTO 2
END

IF ~  Global("OHH_stoneface","OH7200",1)
Global("OHH_killen","LOCALS",1)
~ THEN BEGIN 3 // from: 2.2
  SAY #84529 /* ~Answer my questions, Killen of the Shining Plains, and prove yourself worthy. Four hakima predicted the birth of the Great Prophet. What were their names?~ */
  IF ~  Global("OHH_hakimanames","GLOBAL",1)
~ THEN REPLY #84530 /* ~Rabi'ah, Aminah, Bilqis, and Sukayna.~ */ GOTO 7
  IF ~~ THEN REPLY #84531 /* ~Heddrin, Geddrin, Ceddrin, and Malau.~ */ GOTO 5
  IF ~~ THEN REPLY #84533 /* ~Tariqqa, Malika, Tsuraya, and Alima.~ */ GOTO 5
  IF ~~ THEN REPLY #84534 /* ~I had a fruitful discussion with the ladies in question, but I cannot recall their names.~ */ GOTO 5
  IF ~~ THEN REPLY #84535 /* ~I do not know.~ */ GOTO 5
  IF ~~ THEN REPLY #84536 /* ~You already know their names.~ */ GOTO 5
END

IF ~  Global("OHH_stoneface","OH7200",1)
Global("OHH_charname","LOCALS",1)
~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #84537 /* ~Answer my questions, <GABBER>, and prove yourself worthy. Four hakima predicted the birth of the Great Prophet. What are their names?~ */
  IF ~  Global("OHH_hakimanames","GLOBAL",1)
~ THEN REPLY #84530 /* ~Rabi'ah, Aminah, Bilqis, and Sukayna.~ */ GOTO 7
  IF ~~ THEN REPLY #84531 /* ~Heddrin, Geddrin, Ceddrin, and Malau.~ */ GOTO 5
  IF ~~ THEN REPLY #84533 /* ~Tariqqa, Malika, Tsuraya, and Alima.~ */ GOTO 5
  IF ~~ THEN REPLY #84534 /* ~I had a fruitful discussion with the ladies in question, but I cannot recall their names.~ */ GOTO 5
  IF ~~ THEN REPLY #84535 /* ~I do not know.~ */ GOTO 5
  IF ~~ THEN REPLY #84536 /* ~You already know their names.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2 3.3 3.4 3.5 4.1 4.2 4.3 4.4 4.5
  SAY #84538 /* ~You do not know the names. Place your hand within my mouth.~ */
  IF ~~ THEN REPLY #84539 /* ~As you wish. (Place hand in mouth.)~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~~ THEN REPLY #84540 /* ~That's a little forward, don't you think?~ */ GOTO 6
  IF ~~ THEN REPLY #84541 /* ~You'll crumble to dust and blow in the wind before that happens.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2 8.1 8.2 10.1 10.2 12.1
  SAY #84542 /* ~Place your hand within my mouth.~ */
  IF ~~ THEN REPLY #84543 /* ~Very well.~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~~ THEN REPLY #84544 /* ~At least buy me a drink first.~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~  OR(2)
!IfValidForPartyDialogue("neera")
!Global("OHH_stoneneera","OH7200",0)
~ THEN REPLY #84545 /* ~No. Never.~ */ EXIT
  IF ~  IfValidForPartyDialogue("neera")
Global("OHH_stoneneera","OH7200",0)
~ THEN REPLY #84545 /* ~No. Never.~ */ EXTERN ~NEERAJ~ 23
END

IF ~~ THEN BEGIN 7 // from: 3.0 4.0
  SAY #84547 /* ~The Prophet Unproved died before he left his mother's womb. Who killed him?~ */
  IF ~~ THEN REPLY #84548 /* ~Asima, first wife of the caliph of Halwa.~ */ GOTO 8
  IF ~  Global("OHH_raffiyahname","GLOBAL",1)
~ THEN REPLY #84549 /* ~The caliph's first wife, Raffiyah.~ */ GOTO 9
  IF ~~ THEN REPLY #84550 /* ~Well, that's a bit of a thorny question, isn't it? I mean, he was never born, so can one truly claim he died? This is something great philosophical minds could debate for decades or longer. I'm really not qualified to make the judgment, and with respect, giant stone faces aren't really in a position to make that call either, wouldn't you agree?~ */ GOTO 8
  IF ~~ THEN REPLY #84551 /* ~That, I do not know.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.2 7.3
  SAY #84552 /* ~You do not know who murdered the Unproved. Place your hand within my mouth.~ */
  IF ~~ THEN REPLY #84553 /* ~All right.~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~~ THEN REPLY #84554 /* ~Are you sure you want me to do that? You don't know where my hand's been.~ */ GOTO 6
  IF ~~ THEN REPLY #84555 /* ~In your dreams, rocky.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #84556 /* ~Who is the father of the Prophet Unproved?~ */
  IF ~  Global("OHH_muharrname","OH7200",1)
~ THEN REPLY #84557 /* ~Muharr.~ */ GOTO 11
  IF ~~ THEN REPLY #84558 /* ~The caliph of Halwa.~ */ GOTO 10
  IF ~~ THEN REPLY #84559 /* ~I know not.~ */ GOTO 10
  IF ~~ THEN REPLY #84560 /* ~I am.~ */ GOTO 10
  IF ~~ THEN REPLY #84561 /* ~It's hard to say with one hundred percent certainty. We have only the mother's word, after all.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1 9.2 9.3 9.4
  SAY #84562 /* ~You do no know the father of the Unproved. Place your hand within my mouth.~ */
  IF ~~ THEN REPLY #84563 /* ~If I must.~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~~ THEN REPLY #84564 /* ~I'd really rather not.~ */ GOTO 6
  IF ~~ THEN REPLY #84565 /* ~Suck your own thumb, you perverted piece of brick.~ */ GOTO 6
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #84566 /* ~What is the name of the mother of the Unproved, who was stolen from us before her time?~ */
  IF ~~ THEN REPLY #84567 /* ~Badiat.~ */ GOTO 13
  IF ~~ THEN REPLY #84568 /* ~Babiat.~ */ GOTO 12
  IF ~~ THEN REPLY #84569 /* ~Dabiat.~ */ GOTO 12
  IF ~~ THEN REPLY #84570 /* ~Is someone who never actually gave birth actually considered a mother?~ */ GOTO 12
  IF ~~ THEN REPLY #84571 /* ~I do not know.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1 11.2 11.3 11.4
  SAY #84572 /* ~You know not the name of the mother of the Unproved. Place your hand within my mouth.~ */
  IF ~~ THEN REPLY #84573 /* ~Fine.~ */ DO ~AddJournalEntry(85187,INFO)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhsmove")
~ EXIT
  IF ~~ THEN REPLY #84575 /* ~Never.~ */ GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #84576 /* ~What is the Unproved's name?~ */
  IF ~~ THEN REPLY #84577 /* ~I don't know that.~ */ GOTO 14
  IF ~~ THEN REPLY #84578 /* ~The Unproved had a name?~ */ GOTO 15
  IF ~~ THEN REPLY #84579 /* ~Diya al-Hafiz.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #84580 /* ~And you never shall. This is the great tragedy of the Unproved.~ */
  IF ~~ THEN DO ~Unlock("DOOR04")
OpenDoor("DOOR04")
SetGlobal("OHH_stoneface","OH7200",2)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1 13.2
  SAY #84581 /* ~The prophet never had the chance to have a name. This is the great tragedy of the Unproved.~ */
  IF ~~ THEN DO ~Unlock("DOOR04")
OpenDoor("DOOR04")
SetGlobal("OHH_stoneface","OH7200",2)
~ EXIT
END
