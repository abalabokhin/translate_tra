// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHALAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHALAS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19605 /* ~I can always spare a coin for one who is suffering.~ */
  IF ~~ THEN REPLY #19606 /* ~I'm sorry, I can spare nothing.~ */ GOTO 1
  IF ~~ THEN REPLY #19607 /* ~A likely story, beggar. Find yourself a more gullible target.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19608 /* ~Ach, ye're a kind one, ye are. Lathander's praises upon ye.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19609 /* ~Oy, it's th' same all over, ain't it?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
