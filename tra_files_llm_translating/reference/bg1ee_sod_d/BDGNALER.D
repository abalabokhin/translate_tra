// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGNALER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGNALER~

IF ~  Global("BD_URE13","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #70263 /* ~Мы в поиске!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #70265 /* ~Мы любим поиски. Большой босс Фарагрим рассказывает великолепные истории о героях и чудовищах.~ */
  IF ~~ THEN EXTERN ~BDKAMBAL~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #70267 /* ~Камболдер записывает события, я рисую картины. Хочешь одну?~ */
  IF ~~ THEN REPLY #70268 /* ~Конечно, мне понравилась одна из ваших картин.~ */ GOTO 3
  IF ~~ THEN REPLY #70269 /* ~Нет, мне нужно идти.~ */ EXTERN ~BDKAMBAL~ 2
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #70270 /* ~Вот, возьмите этот рисунок, мы вдвоем его рисовали. Это мой лучший.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdmisc67",LastTalkedToBy,0,0,0)
~ EXTERN ~BDKAMBAL~ 2
END
