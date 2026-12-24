// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1002.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1002~

IF ~  OR(2)
GlobalGT("bd_plot","global",28)
Dead("bdkorlas")
AreaCheck("bd0120")
~ THEN BEGIN 0 // from:
  SAY #64142 /* ~Дело сделано. Мы можем вернуться к герцогам с высоко поднятой головой.~ */
  IF ~~ THEN REPLY #69731 /* ~Работа не закончена. В этом месте я хочу сделать больше.~ */ GOTO 1
  IF ~~ THEN REPLY #69732 /* ~Я уже готов<PRO_HIMHER> вернуться в Дворец Герцогов и доложить о нашем успехе.~ */ EXTERN ~BDIMOEN~ 35
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69733 /* ~Просто скажи одному из нас, когда ты будешь готов уйти.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #64272 /* ~Кажется, всё идет хорошо.~ [BD64272] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #64809 /* ~Когда выпустят из Пламенного Кулака, разумеется. Скажем, к концу месяца. Говорят, освободителям платят вдвое больше, чем предлагает герцог Эльтан.~ */
  IF ~~ THEN REPLY #64810 /* ~Остерегайся присоединяться к любым «священным походам». Знай, с кем ты сражаешься, за что сражаешься и почему.~ */ GOTO 4
  IF ~~ THEN REPLY #64811 /* ~Больше золота, говоришь? Может, я и сам присоединюсь.~ */ GOTO 4
  IF ~~ THEN REPLY #64812 /* ~Дело твоё. Поступай, как хочешь, и отстань от меня со своими глупостями.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #64813 /* ~Понимаю. Понимаю. Спасибо за потраченное время, милорд.~ */
  IF ~~ THEN EXIT
END
