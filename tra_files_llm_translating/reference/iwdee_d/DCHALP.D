// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCHALP.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCHALP~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27521 /* ~Despair is an enemy as terrible as any foe met upon the battlefield. "Hero" is the title we bestow upon those who endure and survive where most men would not. Let us see if perseverance is counted among your heroic virtues.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("seSpwnH")
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #27522 /* ~Excellent! You have earned your reward.~ */
  IF ~~ THEN DO ~GiveItemCreate("Tale4",LastTalkedToBy,1,0,0)
AddXP2DA("Level_10_Hard")
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END
