// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CUSTOM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CUSTOM~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #16759 /* ~Oh... er... well, that is, I...~ */
  IF ~!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("Yoshimo")~ THEN DO ~SetGlobal("MadamUpset","GLOBAL",1)
EscapeArea()~ EXIT
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 40
  IF ~!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 31
END

IF ~~ THEN BEGIN 1 // from:
  SAY #39173 /* ~Ah! Er... no, no, no... that's not me... or him... or... er...~ */
  IF ~~ THEN DO ~SetGlobal("MadamUpset","GLOBAL",1)
EscapeArea()~ EXIT
END
