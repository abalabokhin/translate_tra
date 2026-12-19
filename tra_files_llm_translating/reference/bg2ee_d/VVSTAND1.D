// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVSTAND1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVSTAND1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #43099 /* ~I tell you it's only going to get worse!~ */
  IF ~~ THEN EXTERN ~VVSTAND2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43102 /* ~Got his own trouble anyway, without you helping. Have to refuse half the city if you bar Shadow Thieves. Probably end up dead, too.~ */
  IF ~~ THEN EXTERN ~VVSTAND2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43105 /* ~If this is a guild war like they say, it's just going to get worse. ~ */
  IF ~~ THEN EXTERN ~VVSTAND2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #43108 /* ~We'll see. Guild wars just mean trouble. Lots of trouble.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_INTRO_SCENE","AR0500",1)
ActionOverride("vvstand2",EscapeArea())
ActionOverride("vvstand3",EscapeArea())
EscapeArea()
~ EXIT
END
