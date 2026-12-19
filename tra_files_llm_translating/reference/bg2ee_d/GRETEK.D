// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GRETEK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GRETEK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19561 /* ~Ooooh, it's goin' t' be a cold winter this year, an' I ha' not even a wee roof over me head.~ */
  IF ~~ THEN REPLY #19562 /* ~Ach, me stomach is growlin' somethin' fierce. I've had na' but a slight bit o' bread yesterday.~ */ GOTO 1
  IF ~~ THEN REPLY #19563 /* ~Me kiddies are cryin' for food, they are. It makes me tear jus' t' think of the wee lil ones.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19564 /* ~Ah, wot I wouldn't give for a bit o' the spirits to wash aways me shivers...~ */
  IF ~~ THEN DO ~ActionOverride("PARGUS",Enemy())
ActionOverride("WILF",Enemy())
ActionOverride("NADER",Enemy())
ActionOverride("ARLIN",Enemy())
ActionOverride("CATURAK",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19565 /* ~Aye now, could ye spares a gold coin, me <LADYLORD>?~ */
  IF ~~ THEN DO ~ActionOverride("PARGUS",Enemy())
ActionOverride("WILF",Enemy())
ActionOverride("NADER",Enemy())
ActionOverride("ARLIN",Enemy())
ActionOverride("CATURAK",Enemy())
Enemy()
~ EXIT
END
