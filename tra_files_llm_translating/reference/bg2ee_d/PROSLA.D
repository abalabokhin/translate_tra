// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PROSLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PROSLA~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8228 /* ~Your skills in conversation are matched only by your inability to be friendly. So be it. I shall speak of this another time.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #9105 /* ~Mazzy~ */
  IF ~~ THEN EXIT
END
