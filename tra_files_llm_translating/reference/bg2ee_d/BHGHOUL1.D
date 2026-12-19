// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGHOUL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGHOUL1~

IF ~NumTimesTalkedTo(0)
!Dead("bhghoul2")
!StateCheck("bhghoul2",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #23282 /* ~Meat! It isss meat I sssee!~ */
  IF ~~ THEN EXTERN ~BHGHOUL2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #23284 /* ~I... I cannot! The meat callsss to me!~ */
  IF ~~ THEN EXTERN ~BHGHOUL2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #23286 /* ~Nnnooo! The meat callsss! It callsss! HsssSSS!~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("bhghoul2",EscapeArea())~ EXIT
END
