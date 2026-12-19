// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJORN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJORN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23658 /* ~I welcome you, humbly, in the knowledge we have wronged you. I am Jorn, shaman of the Bear Tribe. Please accept our apologies.~ */
  IF ~~ THEN REPLY #23663 /* ~What did you know about Wylfdene?~ */ GOTO 1
  IF ~~ THEN REPLY #23665 /* ~Thank you for your apology. Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #23659 /* ~In life, Wylfdene was my friend and cousin. He was a truly noble man. Stubborn and proud at times, but never like that... thing that sat among us. I was a fool for believing he was my kin.~ */
  IF ~~ THEN REPLY #23668 /* ~He fooled many people. Why should you have been different?~ */ GOTO 2
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 3
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23660 /* ~I am blood of his blood. I should have known. I suspected at first, but I was so proud to see all of our people gathered... all for one cause. We were united, at last. I was blinded by pride.~ */
  IF ~~ THEN REPLY #23661 /* ~Perhaps someday you will find another reason to unite.~ */ GOTO 4
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 3
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 4.0
  SAY #23672 /* ~Whatever spirit is trapped within that body, it is not Wylfdene. I am sorry I cannot be of more help. Perhaps one of the others here may have seen where the coward fled.~ */
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #23673 /* ~If so, my heart will sing again on that day. For now, I will have to hope that Uthgar and Tempos will fill my sleep with visions of a glorious future.~ */
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 3
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 5 // from:
  SAY #23679 /* ~I welcome you back. How can I help you?~ */
  IF ~~ THEN REPLY #23680 /* ~What did you know about Wylfdene?~ */ GOTO 1
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF WEIGHT #0 ~  Global("AR9600_Visited","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #25799 /* ~I welcome you. How can I help you?~ */
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25785 /* ~What can you tell me of Icasaracht?~ */ GOTO 7
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #25802 /* ~She is a creature of legend. It is said that she once ruled all the northern lands. If there is any truth in that, then she is not to be trifled with. I know nothing more.~ */
  IF ~~ THEN REPLY #23670 /* ~Can you provide me with healing?~ */ DO ~StartStore("DJorn",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #23667 /* ~Farewell, Jorn.~ */ EXIT
END
