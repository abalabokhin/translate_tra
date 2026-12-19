// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBL2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #3340 /* ~I was distraught. My mother had always warned me to be wary of outsiders... but I did not heed her warnings this time. I flew down to aid the child, swooping to carry him away.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6320 /* ~Don't throw your life away over minor political documents from the Night Knives. Mae'Var is entitled to them; the Knives are apparently his secretive allies.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9140 /* ~In time, Keldorn. In time. But for the time being, we have more important things to do.~ */
  IF ~~ THEN EXIT
END
