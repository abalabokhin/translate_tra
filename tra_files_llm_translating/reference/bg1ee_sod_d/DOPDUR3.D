// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DOPDUR3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DOPDUR3~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20814 /* ~Кил, мой первенец, почему ты так суров всё время? Сойди со своего трона и повеселись немного со своей семьей.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
Face(NE)
CreateCreature("islann",[2045.953],S)
CreateCreature("fuerne",[1461.597],S)
SetGlobal("dopdur3","GLOBAL",1)
ActionOverride("FUERNEBOL",MoveToPoint([1638.749]))
ActionOverride("FUERNEBOL",ProtectPoint([1638.749],3))
ActionOverride("ISLANNE",MoveToPoint([1806.895]))
ActionOverride("ISLANNE",ProtectPoint([1806.895],3))
Wait(3)
ForceSpellPoint([1900.714],QUICK_TELEPORT)
Face(NE)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur3",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #20815 /* ~Мы вместе с тобой построили здесь крепость, сын. Сокровище лежит в безопасности, а клан набирает силу, так что ослабь свою бдительность, глупец...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetDialogue("")
SetGlobal("dopdur3","GLOBAL",2)
Wait(3)
ForceSpellPoint([2082.580],QUICK_TELEPORT)
Face(NE)
Wait(2)
DialogueInterrupt(TRUE)
StartDialogue("dopdur3",Player1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #20816 /* ~Тс-с-с, дворфское мясо, если хочешь драться, дерись, и покончим с тобой!~ */
  IF ~~ THEN DO ~ActionOverride("ISLANNE",ReallyForceSpellPoint([1797.953],WIZARD_CLOUDKILL))
ActionOverride("ISLANNE",ReallyForceSpell("ISLANNE",DOPPLEGANGER_CHANGE_DEFAULT))
ActionOverride("FUERNEBOL",ReallyForceSpellPoint([1656.762],WIZARD_STINKING_CLOUD))
ActionOverride("FUERNEBOL",ReallyForceSpell("FUERNEBOL",DOPPLEGANGER_CHANGE_DEFAULT))
ReallyForceSpellPoint([2065.595],WIZARD_STINKING_CLOUD)
ReallyForceSpell(Myself,DOPPLEGANGER_CHANGE_DEFAULT)
~ EXIT
END
