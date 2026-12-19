// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENGUA02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENGUA02~

IF ~Global("SendaiCutScene1","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #67448 /* ~Forgive me, mistress. A-an intruder has entered our underground complex, and the sentries have not yet reported back.~ [SENGUA07] */
  IF ~~ THEN DO ~SetGlobal("SendaiCutScene1","GLOBAL",2)~ EXTERN ~SENDAI~ 3
END

IF ~Global("SendaiCutScene2","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #67451 /* ~Mistress! Your plan has failed... your servants have been slaughtered, and the invader continues to advance!~ [SENGUA09] */
  IF ~~ THEN DO ~SetGlobal("SendaiCutScene2","GLOBAL",2)~ EXTERN ~SENDAI~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67453 /* ~I swear it is true, mistress. A-and... forgive me, mistress, but... there is something else...~ [SENGUA10] */
  IF ~~ THEN EXTERN ~SENDAI~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #67455 /* ~I have learned that the intruder is a B... Bhaalspawn! We are under assault from Gorion's ward!~ [SENGUA11] */
  IF ~~ THEN EXTERN ~SENDAI~ 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #67457 /* ~Y-y-yes, mistress. W-what are your orders?~ [SENGUA12] */
  IF ~~ THEN EXTERN ~SENDAI~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #67463 /* ~Yes, Mistress Sendai! It shall be as you command.~ [SENGUA08] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut236c")~ EXIT
END
