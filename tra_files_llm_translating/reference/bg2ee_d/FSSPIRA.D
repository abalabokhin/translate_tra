// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FSSPIRA.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FSSPIRA~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #63460 /* ~Your stamina is great, your perseverance admirable. You have survived the horde and completed this challenge.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
DialogInterrupt(FALSE)
IncrementGlobal("FSChallenge","GLOBAL",1)
AddXP2DA("PLOT7H")
SetGlobal("DeactivateTran3025","GLOBAL",1)
EndCutSceneMode()
DestroySelf()
~ EXIT
END
