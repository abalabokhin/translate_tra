// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRWLF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRWLF02~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33562 /* ~Falik at your service. My companion, Grancor, needs help with finding a... a I can't remember what, but if you talk to him, he'll tell you.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #33563 /* ~Have you spoken with Grancor, huh?~ */
  IF ~~ THEN EXIT
END
