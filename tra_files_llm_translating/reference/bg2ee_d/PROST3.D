// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PROST3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PROST3~

IF ~Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 0 // from:
  SAY #8233 /* ~It would be both a privilege and an honor to join you, <CHARNAME>. What say you to my proposal?~ */
  IF ~~ THEN EXIT
END

IF ~Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #8234 /* ~Certainly. I trust you'll be a worthy addition to our cause.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8235 /* ~Not at the moment, Viconia. Perhaps later.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9103 /* ~Nalia~ */
  IF ~~ THEN EXIT
END
