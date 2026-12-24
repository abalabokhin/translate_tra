// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDZIATAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDZIATAR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #63996 /* ~Я не знаю, как ты зашёл так далеко, но твой путь, и твоя жизнь, закончится здесь.~ */
  IF ~  Dead("bdmorent")
~ THEN REPLY #63997 /* ~Ты, похоже, драконий отпрыск. А ты случайно никак не связана с драконом наверху, которого я убил?~ */ DO ~SetGlobal("bd_ziatar_plot","bd7230",1)
~ GOTO 4
  IF ~  !PartyHasItem("bdmisc51")
Global("bd_bf_wardstone_plot","global",1)
~ THEN REPLY #63998 /* ~Дай мне Охранный Камень Бриджфорта, и никто больше не умрёт. У вас здесь и так полно проблем без лишней резни.~ */ DO ~SetGlobal("bd_ziatar_plot","bd7230",1)
~ GOTO 1
  IF ~  !PartyHasItem("bdmisc51")
Global("bd_bf_wardstone_plot","global",1)
~ THEN REPLY #63999 /* ~Мы можем поговорить об этом? Я ищу Охранный камень. Ты его не видела?~ */ DO ~SetGlobal("bd_ziatar_plot","bd7230",1)
~ GOTO 1
  IF ~~ THEN REPLY #64000 /* ~Отважные слова. Подкрепи их делом.~ */ DO ~SetGlobal("bd_ziatar_plot","bd7230",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #64001 /* ~Наша верховная жрица носит камень, который ты ищешь, но ты никогда до неё не доберешься.~ */
  IF ~~ THEN REPLY #69724 /* ~Потому что она заперлась, по крайней мере, так я слышал. Что именно здесь происходит?~ */ GOTO 2
  IF ~~ THEN REPLY #69725 /* ~Я бы не был так уверен в этом. Похоже, что она сумасшедшая и её не трудно победить.~ */ GOTO 2
  IF ~~ THEN REPLY #69726 /* ~Мы этим займёмся. Теперь умри.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #69727 /* ~Голос в темноте - только шепот нашего Безумного Бога. Он ДОЛЖЕН существовать. Цирик говорит с нашей жрицей, и независимо от того, что она делает, ритуальные двери хранят его тёмные деяния.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.3 1.2 2.0 4.2
  SAY #64002 /* ~Охрана! Защитить меня!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ALERT)
Unlock("Door07")
OpenDoor("Door07")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0
  SAY #64003 /* ~Нет! Это не может быть правдой. Ты не мог убить мою сестру!~ */
  IF ~  PartyHasItem("bdscaleg")
~ THEN REPLY #64004 /* ~Эта чешуя подтвердит мои слова.~ */ GOTO 5
  IF ~  PartyHasItem("bdscaleg")
~ THEN REPLY #64005 /* ~Но я это сделал. Правда. Видишь, у меня чешуя с её тела.~ */ GOTO 5
  IF ~~ THEN REPLY #64006 /* ~Хватит слов. Время сражаться.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #64007 /* ~Я убью тебя за то, что ты сделал!~ */
  IF ~~ THEN DO ~Enemy()
Unlock("Door07")
~ EXIT
END
