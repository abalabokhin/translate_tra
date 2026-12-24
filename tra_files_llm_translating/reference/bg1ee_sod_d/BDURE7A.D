// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE7A.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE7A~

IF ~  Global("BD_URE7","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #69899 /* ~Прошу прощения, можно тебя спросить, <PRO_SIRMAAM>?~ */
  IF ~~ THEN REPLY #69900 /* ~Рад встрече, друг. Чем я могу помочь?~ */ GOTO 2
  IF ~~ THEN REPLY #69901 /* ~Спроси - и получишь. Хотя должен предупредить тебя, что прощение - это скорее всего всё, что ты получишь...~ */ GOTO 3
  IF ~~ THEN REPLY #69902 /* ~Прочь, негодяй.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #69903 /* ~Приношу искренние извинения, милорд. Мы просто пойдём своей дорогой.~ */
  IF ~~ THEN DO ~SetGlobal("BD_URE7","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #69905 /* ~Мы были в дороге много дней, милорд. Я не знаю, как много.~ */
  IF ~~ THEN EXTERN ~BDURE7B~ 0
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #69907 /* ~Мы держим наш путь во Врата Балдура. Я интересуюсь, можешь ли ты сказать, как далеко нам ещё идти?~ */
  IF ~  PartyGoldGT(9)
~ THEN REPLY #69908 /* ~Боюсь, в таком состоянии вы туда не дойдёте. Вот 10 золотых монет. Потратьте их на приличную еду и ночлег в лагере, что дальше по дороге.~ */ DO ~TakePartyGold(10)
~ EXTERN ~BDURE7B~ 1
  IF ~  !PartyGoldGT(9)
~ THEN REPLY #69909 /* ~Боюсь, в таком состоянии вы туда не дойдёте. Вы можете найти еду и ночлег в лагере, что дальше по дороге.~ */ EXTERN ~BDURE7B~ 1
  IF ~~ THEN REPLY #69910 /* ~Очень далеко. Для вас будет лучше продолжить путешествие, пока вы ещё в состоянии.~ */ DO ~SetGlobal("BD_URE7","GLOBAL",3)
~ EXIT
END
