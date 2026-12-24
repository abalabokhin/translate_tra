// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTYLE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTYLE~

IF ~~ THEN BEGIN 0 // from:
  SAY #44577 /* ~Да, и я разочарован, увидев вас вовлечённым в этот грязный заговор, милорд.~ */
  IF ~~ THEN EXTERN ~BDTHERTO~ 18
END

IF ~~ THEN BEGIN 1 // from:
  SAY #44581 /* ~Магистрат разберётся в этом. Что касается тебя, <CHARNAME>, ты нам очень помог. Возьми это, и благодарность города.~ */
  IF ~~ THEN REPLY #44582 /* ~Для меня было честью служить интересам Врат Балдура.~ */ DO ~GiveItem("MISC43",Player1)
~ EXTERN ~BDSCHAEL~ 192
  IF ~~ THEN REPLY #44583 /* ~Пока город будет продолжать вознаграждать меня, я буду продолжать служить ему.~ */ DO ~GiveItem("MISC43",Player1)
~ EXTERN ~BDSCHAEL~ 192
  IF ~~ THEN REPLY #44584 /* ~У меня не было выбора, кроме как вмешаться. Никто другой не обладал достаточной компетенцией, чтобы разобраться с этим заговором.~ */ DO ~GiveItem("MISC43",Player1)
~ EXTERN ~BDSCHAEL~ 191
END
