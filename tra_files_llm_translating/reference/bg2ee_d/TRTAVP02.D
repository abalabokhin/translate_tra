// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRTAVP02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRTAVP02~

IF ~!Dead("cefald01")
CheckStatLT(LastTalkedToBy,14,CHR)~ THEN BEGIN 0 // from:
  SAY #44373 /* ~Begone with you, rabble. There are enough problems in this town without you ruffians adding to things, do you not agree?~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("cefald01")
CheckStatGT(LastTalkedToBy,13,CHR)~ THEN BEGIN 1 // from:
  SAY #44375 /* ~You seem like an agreeable enough sort of <MANWOMAN>... but with these attacks on the town, one can never be sure. I would rather we did not speak.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")
Global("feudplot","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #44376 /* ~My name is Lady Merana, and I am awaiting a gentleman here. I am sure that is no business of yours, however.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("feudplot","GLOBAL",0)
Gender(LastTalkedToBy,MALE)
CheckStatGT(LastTalkedToBy,15,CHR)~ THEN BEGIN 3 // from:
  SAY #44377 /* ~Hmmm... I am waiting for a particular gentleman friend, but if you are so inclined, I would be more than willing to spend the evening with such a handsome man as yourself...~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("feudplot","GLOBAL",0)
Gender(LastTalkedToBy,MALE)
CheckStatLT(LastTalkedToBy,16,CHR)
CheckStatGT(LastTalkedToBy,8,CHR)~ THEN BEGIN 4 // from:
  SAY #44378 /* ~I already have company, sir, which I am waiting for. Please do not embarrass yourself by making overtures which will only certainly be rebuffed. Hmph.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("feudplot","GLOBAL",0)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 5 // from:
  SAY #44379 /* ~Oh, how do you do, miss? I understand you and your companions are some kind of heroes, yes? That is all very... interesting, I suppose.~ */
  IF ~~ THEN EXIT
END

IF ~GlobalGT("feudplot","GLOBAL",0)
Gender(LastTalkedToBy,MALE)
CheckStatLT(LastTalkedToBy,9,CHR)~ THEN BEGIN 6 // from:
  SAY #44380 /* ~What cheek! How dare a disgusting ruffian like yourself make advances on a noblewoman! Oo!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
