// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDNOOB.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDNOOB~

IF ~  Global("OHD_inscribed_noober","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #92987 /* ~Heya! It is I, Noober!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #92988 /* ~You ignored me once. But no longer!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #92989 /* ~This is Noober's day now.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_inscribed_noober","GLOBAL",4)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohdnoob1")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #92990 /* ~It has? Neat!~ */
  IF ~~ THEN EXTERN ~OHDPLANJ~ 3
END
