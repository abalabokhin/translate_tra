// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FSSPIRC.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FSSPIRC~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #63463 /* ~Your wisdom has allowed you to triumph over the cunning and trickery of the imp! I hope it will be so when you face the Imprisoned One. ~ */
  IF ~~ THEN DO ~StartCutSceneMode()
DialogInterrupt(FALSE)
IncrementGlobal("FSChallenge","GLOBAL",1)
AddXP2DA("PLOT7H")
SetGlobal("DeactivateTran3026","GLOBAL",1)
TriggerActivation("Tran3019",TRUE)
EndCutSceneMode()
DestroySelf()
~ EXIT
END
