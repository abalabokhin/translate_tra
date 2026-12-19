// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #41004 /* ~I am a guardian. Pulled was the Scale and deep fled the foe, but mourned did a people for their fallen king. Victory's cost was the end of a rule.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #60930 /* ~Flames did take the leader, because others could not see what he did. If only they had the eyes of a king.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
