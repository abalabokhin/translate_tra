// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REPMAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REPMAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11029 /* ~Я создаю репутацию! Ты хочешь, чтобы твоя репутация повысилась или понизилась?~ */
  IF ~~ THEN REPLY #11030 /* ~Хочу понизить ее на единицу.~ */ DO ~ReputationInc(-1)
~ EXIT
  IF ~~ THEN REPLY #11031 /* ~Хочу повысить ее на единицу.~ */ DO ~ReputationInc(1)
~ EXIT
END
