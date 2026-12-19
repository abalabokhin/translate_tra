// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CLDAD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CLDAD~

IF ~~ THEN BEGIN 0 // from:
  SAY #27769 /* ~Er... yes... yes, I am. Why do you ask?~ */
  IF ~~ THEN EXTERN ~CLMOM~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #27772 /* ~Ack! I... are you sure? I mean... I have no memory...~ */
  IF ~~ THEN EXTERN ~CLMOM~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #27774 /* ~I... I see. What is it exactly that you want?~ */
  IF ~~ THEN EXTERN ~CLMOM~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #27777 /* ~What's this?!~ */
  IF ~~ THEN EXTERN ~CLMOM~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #27780 /* ~I see. Talos's blessing on you, then, and... er... good day.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([2176.2468])
Face(14)
~ EXIT
END

IF ~RandomNum(3,1)
~ THEN BEGIN 5 // from:
  SAY #27781 /* ~*ahem* It is... not against my vows to drink the cups or sample the flesh of a willing woman. We Talassans favor pleasure in the face of the destruction of the Stormlord.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 6 // from:
  SAY #27782 /* ~Whew! I am certainly glad that situation was not what it seemed! There are many... ah... celebrations I have but hazy memories of!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 7 // from:
  SAY #27783 /* ~What are... what are you looking at? Nothing to see here.~ */
  IF ~~ THEN EXIT
END
