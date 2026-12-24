// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDAPPSU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDAPPSU~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #28886 /* ~Благодарю тебя за спасение, незнаком<MALEFEMALE>. Чем отплатить тебе за это?~ [RSI101] */
  IF ~~ THEN REPLY #28887 /* ~Отвергни поклонение Шар и больше не оступайся.~ */ EXTERN ~RASAADJ~ 22
  IF ~~ THEN REPLY #28888 /* ~Забудь об этом. Мне нужно было размяться.~ */ GOTO 1
  IF ~~ THEN REPLY #28889 /* ~Можешь начинать выворачивать карманы.~ */ GOTO 2
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #28890 /* ~Мне нужна помощь в нападении на святилище Культа Темной Луны.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #28891 /* ~Еще раз спасибо! Теперь у меня есть второй шанс, и я не стану тратить его впустую, поклоняясь шептанию тьмы.~ [RSI103] */
  IF ~~ THEN REPLY #28892 /* ~Приятно слышать. А сейчас беги домой и держись подальше от этих плохих личностей.~ */ DO ~GiveItemCreate("POTN13",Player1,0,0,0)
SetGlobal("APPLICANTS_ESCAPE","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #28893 /* ~Хорошо. А сейчас уходи и предоставь остальное мне.~ */ DO ~GiveItemCreate("POTN13",Player1,0,0,0)
SetGlobal("APPLICANTS_ESCAPE","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #28894 /* ~Берегись ледяных троллей по дороге домой.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #28895 /* ~Ну... конечно. Всё, что у меня есть, твое. А кроме этого, у меня больше ничего ценного нет.~ [RSI104] */
  IF ~~ THEN REPLY #28896 /* ~Так-то лучше. Можешь идти.~ */ DO ~GiveItemCreate("POTN13",Player1,0,0,0)
GiveGoldForce(500)
SetGlobal("APPLICANTS_ESCAPE","GLOBAL",1)
~ EXIT
  IF ~~ THEN REPLY #28897 /* ~Спасибо. Думаю, этому самое место будет... в ломбарде.~ */ DO ~GiveItemCreate("POTN13",Player1,0,0,0)
GiveGoldForce(500)
SetGlobal("APPLICANTS_ESCAPE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #28898 /* ~Ледяных троллей? О... нет...~ [RSI105] */
  IF ~~ THEN DO ~GiveItemCreate("POTN13",Player1,0,0,0)
SetGlobal("APPLICANTS_ESCAPE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #28899 /* ~Но... но я еще не умею сражаться! Вот почему они хотели избавиться от меня!~ [RSI106] */
  IF ~~ THEN REPLY #28900 /* ~Так и есть. И теперь твой черед им за это отплатить.~ */ EXTERN ~RASAADJ~ 23
  IF ~~ THEN REPLY #28901 /* ~Тебе следует больше беспокоиться насчет меня, чем о них.~ */ GOTO 5
  IF ~~ THEN REPLY #28902 /* ~Нечего было пытаться вступить в этот скверный культ. Единственный способ загладить свою вину — помочь мне покончить с ними.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #28903 /* ~*сглатывает* Ну раз так... вперед!~ [RSI108] */
  IF ~~ THEN DO ~SetGlobal("APPLICANTS_CHARGE","GLOBAL",1)
CreateCreature("rsdmnk09",[2232.3302],W)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #28904 /* ~Думаю, так будет справедливо. Ты пойдешь прямо за нами, да?.. Да?.. Пожалуйста? Ох, добром это не кончится. Вперед!~ [RSI109] */
  IF ~~ THEN DO ~SetGlobal("APPLICANTS_CHARGE","GLOBAL",1)
CreateCreature("rsdmnk09",[2232.3302],W)
~ EXIT
END
