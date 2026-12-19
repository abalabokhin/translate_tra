// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TTMINSC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TTMINSC~

IF ~~ THEN BEGIN 0 // from:
  SAY #39338 /* ~Minsc and Boo! You FORGOT Boo!~ [TTMINS91] */
  IF ~~ THEN EXTERN ~TTJAHEIR~ 2
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #39340 /* ~Boo has many pointers on how to adventure. He is a very wise hamster.~ */
  IF ~~ THEN DO ~SetGlobalTimer("TutorialWait","GLOBAL",3)
JoinParty()
~ EXIT
END
