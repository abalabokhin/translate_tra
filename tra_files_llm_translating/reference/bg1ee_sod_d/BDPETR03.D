// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPETR03.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPETR03~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #56614 /* ~Куда она делась? Эта трусливая волшебница превратила меня в камень! МЕНЯ! Попадись она мне, я отправлю её в загробную жизнь.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
IncrementGlobal("BD_PET_SAVED","MYAREA",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #56615 /* ~Этой волшебнице лучше умереть, и я имею в виду умереть ПО НАСТОЯЩЕМУ.~ */
  IF ~~ THEN EXIT
END
