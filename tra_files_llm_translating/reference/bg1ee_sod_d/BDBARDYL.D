// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBARDYL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBARDYL~

IF ~  Global("SDD705_PANIC","GLOBAL",1)
AreaCheck("bd5100")
~ THEN BEGIN 0 // from:
  SAY #40845 /* ~БЕГИТЕ!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("BDSDD705",TRUE)
~ EXIT
END

IF ~  NumTimesTalkedTo(0)
AreaCheck("bd5100")
~ THEN BEGIN 1 // from:
  SAY #40778 /* ~У нас гости.~ */
  IF ~~ THEN EXTERN ~BDSPENSS~ 1
  IF ~  GlobalGT("BD_SDD705_TURIN","GLOBAL",0)
~ THEN EXTERN ~BDSPENSS~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40823 /* ~Боги, Спенс. Я рассказывал тебе, что произошло в последний раз, когда один из наемников присоединился к нам.~ */
  IF ~~ THEN EXTERN ~BDSPENSS~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40834 /* ~Ты слышал об этом, да?~ */
  IF ~~ THEN EXTERN ~BDANJI~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40837 /* ~Вдохни глубже. Даже сейчас можно учуять запах.~ */
  IF ~~ THEN EXTERN ~BDSPENSS~ 5
END

IF ~  True()
AreaCheck("bd5100")
~ THEN BEGIN 5 // from:
  SAY #40841 /* ~Двигайся дальше, наемн<PRO_MANWOMAN>. У меня достаточно неприятностей из-за вас.~ */
  IF ~~ THEN EXIT
END
