// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDM01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDM01~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50193 /* ~Ты готов повиноваться воле господина?~ */
  IF ~~ THEN EXTERN ~BDSAC01~ 0
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #50202 /* ~Братья! Херруин! Мы не одни!~ [BD50202] */
  IF ~~ THEN EXTERN ~BDDM02~ 3
  IF ~  NumInPartyGT(1)
~ THEN EXTERN ~BDDM02~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #50208 /* ~Искупавшаяся в водах Непенфа,
Потерявшая себя душа из растерзанного тела.
Служи воле Речного короля и промолви...~ [BD50208] */
  IF ~~ THEN DO ~StartCutSceneMode()
FaceObject("bdsac01")
SetGlobal("BDSDD350_SACRIFICE","GLOBAL",1)
SetGlobal("bd_sdd350_cutscene_interject","bd5300",1)
SetSequence(SEQ_CONJURE)
SmallWait(25)
SetSequence(SEQ_CAST)
SmallWait(7)
CreateVisualEffectObject("spfinger","bdsac01")
ActionOverride("bdsac01",Polymorph(ZOMBIE))
ActionOverride("bdsac01",SetSequence(SEQ_AWAKE))
SmallWait(35)
ActionOverride("bdsac01",StartDialogNoSet(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #50212 /* ~Приведите мне следующую жертву.~ [BD50212] */
  IF ~~ THEN DO ~ChangeSpecifics("bdsac02",NONE)
ActionOverride("bdsac02",SetGlobalTimer("BD_WAIT","LOCALS",ONE_ROUND))
ActionOverride("bdsac01",ChangeAnimation("BDSAC03"))
~ EXIT
END
