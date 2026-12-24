// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : THIEFG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~THIEFG~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #752 /* ~Эй! Что ты здесь делаешь? Лучше убирайся отсюда, если, конечно, ты не знаешь пароль.~ */
  IF ~~ THEN REPLY #756 /* ~Пароль? Зачем мне пароль? О чём, во имя Девяти Кругов Ада, ты говоришь?~ */ GOTO 1
  IF ~~ THEN REPLY #758 /* ~Ага, я знаю пароль.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2433 /* ~Похоже, тебя занесло не туда, <GIRLBOY>. Вали-ка ты отсюда, пока руки-ноги целы. Я-то сам, конечно, не соперник всяким там вооруженным до зубов искателям приключений, но если ты набедокуришь в гильдии, тебе крышка, так и знай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #2434 /* ~Ну, так назови его, коли знаешь.~ */
  IF ~~ THEN REPLY #16655 /* ~Темный Колодец.~ */ GOTO 3
  IF ~~ THEN REPLY #16656 /* ~Воронов Шрам.~ */ GOTO 3
  IF ~~ THEN REPLY #16657 /* ~Маска.~ */ GOTO 3
  IF ~~ THEN REPLY #16658 /* ~Фафхрд.~ */ GOTO 4
  IF ~~ THEN REPLY #16659 /* ~Боди.~ */ GOTO 3
  IF ~~ THEN REPLY #16660 /* ~Ртуть.~ */ GOTO 3
  IF ~~ THEN REPLY #16661 /* ~Тень.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 2.4 2.5 2.6
  SAY #2776 /* ~Неправильно. Вали-ка ты отсюда, пока руки-ноги целы. Я-то сам, конечно, не соперник всяким там вооруженным до зубов искателям приключений, но если ты набедокуришь в гильдии, тебе крышка, так и знай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #2777 /* ~Точно, <GIRLBOY>. Теперь можешь войти.~ */
  IF ~~ THEN DO ~SetGlobal("ThiefSecretQuestion","GLOBAL",1)
~ EXIT
END
