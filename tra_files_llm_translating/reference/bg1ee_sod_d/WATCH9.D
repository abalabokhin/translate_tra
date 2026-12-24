// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WATCH9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WATCH9~

IF ~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #20494 /* ~Хм. Хамло подросло, я гляжу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #20495 /* ~<CHARNAME>, где тебя носило всё это время? Здесь всё развалилось без тебя, ведь поручения некому выполнять.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #20496 /* ~Не лучшее время для возвращения, <CHARNAME>. Тут кругом одни неприятности.~ */
  IF ~~ THEN REPLY #20497 /* ~Неприятности? Какие?~ */ GOTO 3
  IF ~~ THEN REPLY #20498 /* ~Меня это не удивляет, дружище. Говорят, здесь Железный Трон, а куда бы они ни пришли, везде появляются проблемы.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #20499 /* ~Очень странные. Я больше не чувствую себя уютно в казарме. В последнее время многие наблюдатели как-то непонятно себя ведут.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #20500 /* ~Да, Брунос и Риелтар... В том-то и беда этого места, ведь любой проходимец может войти сюда, если у него есть подходящая книга, которую он может преподнести. Присматривай за ними. От них того и гляди будут проблемы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,4)
~ THEN BEGIN 5 // from:
  SAY #20501 /* ~Хм. Ни одного нового лица не было целый месяц, а теперь все как нахлынули.~ */
  IF ~~ THEN REPLY #20502 /* ~Я не из их числа, наблюдатель. А теперь обуздай свой язык, не то сообщу Смотрителю Врат.~ */ GOTO 6
  IF ~~ THEN REPLY #20503 /* ~Нахлынули, говоришь? А из Железного Трона есть кто-нибудь?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #20504 /* ~Будет сделано.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #20505 /* ~Из Железного Трона? Да, их зовут Риелтар и Брунос. Они в центральной крепости, встречаются с Тутом и Кестором, Рыцарями Щита.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,5)
~ THEN BEGIN 8 // from:
  SAY #20506 /* ~Халлу пора уже запретить проведение этих медовых попоек. Моя голова меня доканает!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,6)
~ THEN BEGIN 9 // from:
  SAY #20507 /* ~Добро пожаловать домой, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
