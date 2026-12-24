// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPETR02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPETR02~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #56611 /* ~В последние минуты свободы я пытался дать отпор, но магия овладела моими конечностями. Если бы не ты, я бы окаменел навсегда. Возьми это, пожалуйста, в знак моей благодарности.~ */
  IF ~~ THEN DO ~GivePartyAllEquipment()
IncrementGlobal("BD_PET_SAVED","MYAREA",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #56612 /* ~Я думал, у меня мало шансов спастись. Я искренне тебе благодарен.~ */
  IF ~~ THEN EXIT
END
