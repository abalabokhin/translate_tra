// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFENSTE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFENSTE~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #65494 /* ~Твоей подруге нужен отдых. Сомневаюсь, что у тебя получится разбудить её, даже если ты попытаешься. И будет лучше для всех, если ты пытаться не будешь. Оставь нас сейчас.~ */
  IF ~~ THEN EXIT
END
