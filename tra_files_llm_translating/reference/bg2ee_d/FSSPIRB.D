// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FSSPIRB.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FSSPIRB~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #63461 /* ~A truly fearsome foe defeated, brave <CHARNAME>. Your courage is without question. You have completed this challenge.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
DialogInterrupt(FALSE)
IncrementGlobal("FSChallenge","GLOBAL",1)
AddXP2DA("PLOT7H")
SetGlobal("DeactivateTran3024","GLOBAL",1)
EndCutSceneMode()
DestroySelf()
~ EXIT
END
