// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DURSWORD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DURSWORD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #24093 /* ~Благодаря тебе слава о моих деяниях возродилась, и теперь мой меч сияет от гордости.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27026 /* ~Башня Дурлага
Похоже, заставив меч светиться, мне удалось выполнить какое-то задание.~ */ EXIT
END
