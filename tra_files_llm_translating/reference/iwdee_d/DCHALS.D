// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCHALS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCHALS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27523 /* ~Strength of arms is a virtue shared by all true heroes. For combat is the crucible from which heroic deeds are forged. It is time to test *your* mettle.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("nwSpwnT1")
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #27524 /* ~Excellent! You have proven your strength. Here is the reward you seek.~ */
  IF ~~ THEN DO ~GiveItemCreate("Tale3",LastTalkedToBy,1,0,0)
AddXP2DA("Level_10_Hard")
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END
