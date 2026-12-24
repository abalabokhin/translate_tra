// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPETR01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPETR01~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #56608 /* ~Последнее, что я помню, это прогулка с Телерией. А потом... о, это было ужасно! Спасибо, что освободил меня, спасибо. Мне надо вернуться в лагерь.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
IncrementGlobal("BD_PET_SAVED","MYAREA",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #56609 /* ~Ещё раз спасибо за моё спасение. Приятно знать, что в этом мире всё ещё есть герои.~ */
  IF ~~ THEN EXIT
END
