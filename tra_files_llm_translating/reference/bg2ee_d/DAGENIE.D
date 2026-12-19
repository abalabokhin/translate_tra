// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAGENIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAGENIE~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57115 /* ~Do not torment me with your words, drow. You have no intent of releasing my spirit from this physical prison, I know.~ */
  IF ~~ THEN EXIT
END
