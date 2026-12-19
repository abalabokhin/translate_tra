// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TOBPAR01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TOBPAR01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #72779 /* ~<CHARNAME>. You've led us on a merry chase. I am Eler Had and this is my crew.~ */
  IF ~~ THEN REPLY #72780 /* ~What do you want?~ */ GOTO 1
  IF ~~ THEN REPLY #72782 /* ~Get out of my way or die.~ */ GOTO 1
  IF ~~ THEN REPLY #72783 /* ~How do you know of me?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #72781 /* ~There's a fair bounty on your head, <CHARNAME>, and I intend to collect it.~ */
  IF ~~ THEN DO ~ActionOverride("tobpar02",Enemy())
ActionOverride("tobpar03",Enemy())
ActionOverride("tobpar04",Enemy())
ActionOverride("tobpar05",Enemy())
ActionOverride("tobpar06",Enemy())
Enemy()~ EXIT
END
