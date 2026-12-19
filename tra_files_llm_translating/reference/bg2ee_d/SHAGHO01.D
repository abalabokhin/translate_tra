// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHAGHO01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHAGHO01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
!PartyHasItem("misc6q")~ THEN BEGIN 0 // from:
  SAY #33334 /* ~Amaunator be blessed! After so long, finally we have visitors from the sun-caressed world! Please, good <PRO_MANWOMAN>... we beg you for aid! We plead to you in the name of the light!~ */
  IF ~~ THEN REPLY #33336 /* ~I do not believe you, spirits! I will destroy you!~ */ DO ~SetNumTimesTalkedTo(1)~ GOTO 1
  IF ~~ THEN REPLY #33338 /* ~How can I aid one who is already dead?~ */ DO ~SetNumTimesTalkedTo(1)~ GOTO 2
  IF ~~ THEN REPLY #33339 /* ~Begone, spirit. I do not converse with the dead.~ */ DO ~SetNumTimesTalkedTo(1)~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #41516 /* ~If only that were possible, good <PRO_MANWOMAN>. I would accept the release from my long duty gratefully.~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 0
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #41520 /* ~You must aid our lady! Our lady whom we have failed so horribly... and for whom we have waited here for so long for one to aid us...~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 1
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #41526 /* ~We... we have waited so long for one who can possibly aid us! I beg it of you! You must assist our sweet Amuana! You must help her where we failed!~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 2
END

IF ~~ THEN BEGIN 4 // from: 10.0 15.0
  SAY #41542 /* ~Amuana was the young prophetess of our people, Child of Light and servant to our lord Amaunator...~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41544 /* ~The Yellow God set up temples here... and wards to keep the darkness forever at bay. Once, there were priests who shouted his names to the heavens and kept the wards strong!~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41546 /* ~Amuana was born to our people a child prophetess... the Child of Light who would fight against the darkness that was once more beginning to spill into these lands.~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #41549 /* ~Amuana was overwhelmed by the Shade Lord. We could... could not protect her as he took her body and... threw her bones to his dark wolves...~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41551 /* ~Please, I beg of you... retrieve Amuana's bones from the wolves... save her from the contempt of the Shade Lord! Bring the bones to us so that at last she may be at peace!~ */
  IF ~~ THEN REPLY #41552 /* ~Very well. I will retrieve the bones of your Amuana if I can.~ */ GOTO 11
  IF ~~ THEN REPLY #41553 /* ~Why should I do this for you?~ */ GOTO 12
  IF ~~ THEN REPLY #41554 /* ~I have no time for such a task.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41556 /* ~But our beloved Amuana may be able to assist you. We know that the shadows once again rule here... the magic of the Child of Light may yet help you from beyond the veil.~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 9
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41561 /* ~You will have to pass the dread guardian, the shadow dragon... and without the aid of Amuana, how will you do this? Please, we beg you! Help us! Help Amuana!~ */
  IF ~~ THEN REPLY #41562 /* ~Very well. Tell me of this Amuana, then, and how I can help.~ */ GOTO 4
  IF ~~ THEN REPLY #41563 /* ~I said I had no time, and I meant it. Begone!~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 8.0 15.1
  SAY #41564 /* ~We are most grateful for your kindness! Go, then, and help our poor Amuana!~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 11
END

IF ~~ THEN BEGIN 12 // from: 8.1
  SAY #41566 /* ~We have nothing to offer you. No gold or silver, nothing that the living would desire... we possess nothing but our lost duty...~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 12
END

IF ~~ THEN BEGIN 13 // from: 8.2 10.1
  SAY #41570 /* ~No, no... it cannot be! You will not aid us?~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 13
END

IF WEIGHT #2 /* Triggers after states #: 21 even though they appear after this state */
~!PartyHasItem("misc6q")
Global("amuanajob","GLOBAL",1)~ THEN BEGIN 14 // from:
  SAY #41572 /* ~You do not have our beloved Amuana's remains?~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 14
END

IF WEIGHT #3 /* Triggers after states #: 21 even though they appear after this state */
~!PartyHasItem("misc6q")
Global("amuanajob","GLOBAL",0)~ THEN BEGIN 15 // from:
  SAY #41574 /* ~You come to us once more! Does... does this mean that you have changed your mind, good <MANWOMAN>? Will you aid our poor Amuana?~ */
  IF ~~ THEN REPLY #41575 /* ~Perhaps. Tell me of this Amuana and how I may assist.~ */ GOTO 4
  IF ~~ THEN REPLY #41576 /* ~Yes, I will help you if I can.~ */ GOTO 11
  IF ~~ THEN REPLY #41577 /* ~No, I do not have the time to assist you.~ */ EXTERN ~SHAGHO02~ 10
END

IF WEIGHT #4 /* Triggers after states #: 21 even though they appear after this state */
~PartyHasItem("misc6q")~ THEN BEGIN 16 // from:
  SAY #41578 /* ~Ahhh! Amaunator's blessing! You have the bones of Amuana with you, the remains of our beloved Child of Light!~ */
  IF ~~ THEN DO ~TakePartyItem("misc6q")
DestroyItem("misc6q")
~ EXTERN ~SHAGHO02~ 15
END

IF ~~ THEN BEGIN 17 // from:
  SAY #43843 /* ~The Yellow God set up temples here... and wards to keep the darkness forever at bay. Once, there were priests who shouted his names to the heavens and kept the wards strong!~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 22
END

IF ~~ THEN BEGIN 18 // from:
  SAY #43846 /* ~Amuana was born to our people a child prophetess... the Child of Light who would fight against the darkness that was once more beginning to spill into these lands.~ */
  IF ~~ THEN EXTERN ~SHAGHO02~ 23
END

IF ~~ THEN BEGIN 19 // from:
  SAY #43848 /* ~Amuana was overwhelmed by the Shade Lord. We could... could not protect her as he took her body and... threw her bones to his dark wolves...~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #43850 /* ~The bones of the child you have brought to us!~ */
  IF ~~ THEN DO ~TakePartyItem("misc6q")
DestroyItem("misc6q")
~ EXTERN ~SHAGHO02~ 15
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
PartyHasItem("misc6q")~ THEN BEGIN 21 // from:
  SAY #43854 /* ~Oh, Light! Can it be? You come, <MANWOMAN>, bearing the bones of the Child Prophetess Amuana! Her defilement is at an end.~ */
  IF ~~ THEN REPLY #43855 /* ~These old bones? I found them being gnawed upon in a room full of shade wolves. You may have them if you wish.~ */ EXTERN ~SHAGHO02~ 21
  IF ~~ THEN REPLY #43856 /* ~Explain yourselves. Who are you, spirits, and who is this Amuana whose bones you say I possess?~ */ EXTERN ~SHAGHO02~ 21
END
