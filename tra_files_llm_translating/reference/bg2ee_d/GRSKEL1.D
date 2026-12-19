// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GRSKEL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GRSKEL1~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #27040 /* ~Ahhhh... fleshling! This is OUR land in the evening... this is no place for such as YOU!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27041 /* ~DESTROY THE FLESHLING!~ */
  IF ~~ THEN DO ~Enemy()
CreateCreature("grskel2",[995.3264],10)
CreateCreature("grskel2",[1057.3131],10)~ EXIT
END
