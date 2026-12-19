// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BURCH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BURCH1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 6 5 4 even though they appear after this state */
~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #25802 /* ~Tttthhhpppppfffttt!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 4 even though they appear after this state */
~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #25803 /* ~I got your nose! No, really, <SIRMAAM>... it's here, in this bag...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 4 even though they appear after this state */
~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #25804 /* ~You're a killer. Me ma says so. I wanna grow up to be just like you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 4 even though they appear after this state */
~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #25805 /* ~Wanna play with me?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("InteractMinsc","LOCALS",0)
IsValidForPartyDialog("Minsc")
RandomNum(2,1)~ THEN BEGIN 4 // from:
  SAY #25806 /* ~Gosh, you're so big an' tall... when I grow up, I want to be just like you!~ */
  IF ~~ THEN DO ~SetGlobal("InteractMinsc","LOCALS",1)
~ EXTERN ~MINSCJ~ 52
END

IF WEIGHT #1 ~Global("InteractEdwin","LOCALS",0)
IsValidForPartyDialog("Edwin")
RandomNum(2,1)~ THEN BEGIN 5 // from:
  SAY #25808 /* ~Gee, mister... your robe is so colorful... can I be like you when I grow up? Pleeeeaaaasssse?~ */
  IF ~~ THEN DO ~SetGlobal("InteractEdwin","LOCALS",1)
~ EXTERN ~EDWINJ~ 26
END

IF WEIGHT #2 ~Global("InteractJaheira","LOCALS",0)
IsValidForPartyDialog("Jaheira")
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #48761 /* ~Um... you're an elven lady, aren't you? Why are you always frowning?~ */
  IF ~~ THEN DO ~SetGlobal("InteractJaheira","LOCALS",0)~ EXTERN ~JAHEIRAJ~ 367
END
