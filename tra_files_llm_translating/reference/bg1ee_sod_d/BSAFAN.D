// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BSAFAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BSAFAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #14480 /* ~Полагаю, Коран, ты думаешь, что твое эльфийское обаяние несравненно. Позволь разочаровать тебя, это не так.~ [SAFAN27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14481 /* ~Ты так же привлекателен, как совомедведь в брачный период.~ [SAFAN28] */
  IF ~~ THEN EXTERN ~BCORAN~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14482 /* ~Думаешь, я отдамся кому-то вроде тебя? Не смеши.~ [SAFAN29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14483 /* ~Думай, что говоришь, эльф.~ [SAFAN30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14484 /* ~Ты был бы весьма привлекателен, Коран, если бы не раздражал меня.~ [SAFAN31] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14521 /* ~Ты был бы весьма привлекателен, Коран, если бы не раздражал меня.~ [SAFAN31] */
  IF ~~ THEN EXTERN ~BCORAN~ 0
END
