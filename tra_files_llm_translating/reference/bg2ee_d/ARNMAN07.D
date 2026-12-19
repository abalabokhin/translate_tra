// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ARNMAN07.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ARNMAN07~

IF ~NumTimesTalkedTo(0)
!Dead("Arnboy01")
!Dead("Booter")~ THEN BEGIN 0 // from:
  SAY #39099 /* ~...uhhhh... UHHH... n-n-noOOOO, PLEASE!...~ */
  IF ~~ THEN EXTERN ~BOOTER~ 11
END

IF ~~ THEN BEGIN 1 // from:
  SAY #39101 /* ~NO! NO, PLEASE! I'M BEGGING YOU! DON'T DO THIS!~ */
  IF ~~ THEN EXTERN ~BOOTER~ 12
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39103 /* ~*gasp* N-nooOOOO... Gggh... ngh... uuuhhhHHHAAAIIIIIEEE!~ */
  IF ~~ THEN EXTERN ~BOOTER~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #39112 /* ~AYYYYYAHHHHHHhhhh... hhnh... nn...~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXTERN ~BOOTER~ 17
END

IF ~True()~ THEN BEGIN 4 // from:
  SAY #61161 /* ~...uhhhh... *groan*~ */
  IF ~~ THEN EXIT
END
