// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGENMONI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGENMONI~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #16900 /* ~Nothing to you I say. Go away...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #16901 /* ~Hsssssss. Hate this place. Want to leave... Want you to leave. Hssssss.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #16902 /* ~I not bother you. You not bother me.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #16903 /* ~What in Nine Hells is this place...? Bah, you not know either...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #16904 /* ~You no touch me, warm blood. Heat of your body offend... hurt... Go away! Hssssss!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #16905 /* ~Leave. Me have nothing to say to you.~ */
  IF ~~ THEN EXIT
END
