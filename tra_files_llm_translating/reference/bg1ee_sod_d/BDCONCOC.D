// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCONCOC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCONCOC~

IF ~~ THEN BEGIN 0 // from:
  SAY #41048 /* ~Маргл флрг флуг.~ */
  IF ~~ THEN EXTERN ~BDBELLOW~ 10
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41054 /* ~Флугар мб марг.~ */
  IF ~~ THEN EXTERN ~BDBELLOW~ 12
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41066 /* ~Фаргл фан оогар. Лск мрг оорхун. Тхуч дах. Дах дах дах дах хвун к'кончк. Нргл грлш; мвхаг оггсслукт б'тах. Гларгхл мдвах? Тсссшсшсшс. Чулк-та.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC08",LastTalkedToBy,1,0,0)
~ EXTERN ~BDBELLOW~ 16
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #51787 /* ~(Грибное существо бесшумно качается взад-вперёд.)~ */
  IF ~~ THEN EXIT
END
