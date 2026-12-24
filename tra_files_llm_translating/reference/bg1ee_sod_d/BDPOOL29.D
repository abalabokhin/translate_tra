// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL29.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL29~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62985 /* ~Агрх... моя нога...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62986 /* ~Я пытался разведать позиции освободителей. Получил арбалетный болт в плечо за беспокойство.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62987 /* ~Я хочу сражаться, а не валяться в койке целыми днями.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62988 /* ~Ооох... Слишком много рябины.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62989 /* ~Мне плохо. Где ведро? Нет, другое ведро.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62990 /* ~По крайней мере я жив. Повезло больше, чем другим.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62991 /* ~Священник говорит, что будет чудом, если я снова смогу ходить без палки. Чудеса - это то, что делают священники, верно?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62992 /* ~Я весь в огне! Пожалуйста воды!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62993 /* ~Приветствую, герой. Хорошо, что ты заглянул к нам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62994 /* ~Проваливай с глаз моих.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62995 /* ~Продолжается ли осада? Я застрял застрял здесь на несколько дней.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62996 /* ~Я был искателем приключений, как и ты. Потом лошадь пнула меня в голову. Я всё ещё искатель приключений. Только зубов стало меньше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62997 /* ~Я хочу выздороветь, чтобы вернуться в бой!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62998 /* ~Если нам повезет, осада вскоре закончится.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62999 /* ~Мама? Это ты, мама?~ */
  IF ~~ THEN EXIT
END
