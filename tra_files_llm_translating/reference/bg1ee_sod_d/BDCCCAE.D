// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCCAE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCCAE~

IF ~  Global("bd_ddd4_scene","BD0072",1)
~ THEN BEGIN 0 // from:
  SAY #67242 /* ~Так много смерти. И с какой целью?~ [BD67242] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67243 /* ~Я должна всё исправить. Я должна спасти их... спасти его. Чего бы это ни стоило.~ [BD67243] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd4b",TRUE)
~ EXIT
END
