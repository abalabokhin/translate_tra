// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOPDUR1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOPDUR1~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20808 /* ~Ах, Фурнебол, сын мой. Смени свой лук на лютню и сыграй что-нибудь траурное для своего отца, а?~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
Face(NE)
Wait(3)
ForceSpellPoint([1029.897],QUICK_TELEPORT)
Face(E)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur1",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #20809 /* ~Почему ты колеблешься, дитя мое? За этой бородой лицо твоего отца.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
SetGlobal("dopdur1","GLOBAL",1)
Wait(3)
ForceSpellPoint([1145.850],QUICK_TELEPORT)
Face(NE)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur1",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #20810 /* ~Тьфу! Хочешь поразить собственного отца, да, дворфское отродье? Тс-с-с, не смеши меня!~ */
  IF ~~ THEN DO ~ReallyForceSpellPoint([1145.850],WIZARD_STINKING_CLOUD)
ReallyForceSpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
ChangeAIScript("MoveP1",OVERRIDE)
~ EXIT
END
