// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOPDUR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOPDUR2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20811 /* ~М-м, Исланн. Твои волосы распустились, любовь моя...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
Face(NNE)
Wait(3)
ForceSpellPoint([1630.1224],QUICK_TELEPORT)
Face(NEE)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur2",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #20812 /* ~Факелы угасают, и наступает тьма. На этот раз мы заснули, моя дорогая...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
SetGlobal("dopdur2","GLOBAL",1)
Wait(3)
ForceSpellPoint([1793.1126],QUICK_TELEPORT)
Face(SE)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur2",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #20813 /* ~Исланн, моя любовь, моя любовь, моя любовь, моя тс-с, моя тс-с-с...~ */
  IF ~~ THEN DO ~ReallyForceSpellPoint([1793.1126],WIZARD_FIREBALL)
ReallyForceSpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
~ EXIT
END
