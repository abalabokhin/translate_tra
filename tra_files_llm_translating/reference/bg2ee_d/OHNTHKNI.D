// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNTHKNI.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNTHKNI~

IF ~~ THEN BEGIN 0 // from:
  SAY #93277 /* ~I'm sure we'll have plenty more chances to see bloody work.~ */
  IF ~~ THEN EXTERN ~OHNREDW3~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93279 /* ~Forgive me, my lord. I spoke out of turn. I did not mean to—~ */
  IF ~~ THEN EXTERN ~OHNREDW4~ 3
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #93281 /* ~You a mercenary? Get back to the lounge. Only Fadell has permission to go beyond.~ */
  IF ~~ THEN EXIT
END
