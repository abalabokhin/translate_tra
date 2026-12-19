// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHPR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHPR3~

IF ~~ THEN BEGIN 0 // from:
  SAY #46346 /* ~The surface creatures are not sent by Sekolah, most exalted Ixilthetocal. They are not the ones spoken of in the Shark-Father's prophecy.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #46348 /* ~They are nothing more than spurious beasts that have fallen into our lap. We should sacrifice them and feast upon their meat!~ */
  IF ~~ THEN EXTERN ~SAHKNG01~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46350 /* ~Not ALL the signs have come, Senityili.~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 36
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46353 /* ~I do, most honorable one.~ */
  IF ~~ THEN EXTERN ~SAHBAR03~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #46405 /* ~Most certainly not!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 38
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46439 /* ~I... I see. Of course, most exalted Ixilthetocal.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut41v")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46598 /* ~NOOOoooo!~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPSTRENH",Myself)
PlaySound("EFF_P88")
Wait(1)
Kill(Myself)
~ EXIT
END
