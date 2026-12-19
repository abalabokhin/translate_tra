// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEAD5.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEAD5~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #63946 /* ~~ */
  IF ~False()~ THEN REPLY #63947 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63948 /* ~~ */ GOTO 1
  IF ~False()~ THEN REPLY #63952 /* ~~ */ GOTO 1
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #63949 /* ~~ */
  IF ~~ THEN DO ~SetGlobalTimer("IllaseraSpawnTimer","GLOBAL",30)
AddXP2DA("Heads")
StartCutSceneMode()
StartCutScene("Cut204g")~ EXIT
END
