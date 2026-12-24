// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL8~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7984 /* ~У тебя есть какая-либо причина врываться сюда? Если ты здесь не для того, чтобы заправить кровати, то тебе лучше убраться отсюда.~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #7990 /* ~Извиняюсь за вторжение. Я больше не побеспокою тебя.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #7991 /* ~Извиняюсь за вторжение. Я больше не побеспокою тебя.~ */ GOTO 2
  IF ~~ THEN REPLY #7992 /* ~Я что, смахиваю на прислугу?~ */ GOTO 3
  IF ~~ THEN REPLY #7993 /* ~Прошу прощения за вмешательство, но что за дела у тебя здесь в гостинице?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7985 /* ~Да уж, сделай одолжение. Уйди.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7986 /* ~Смотри, чтобы в следующий раз этого не произошло, иначе тобой займется стража.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7987 /* ~Нет, думаю, нет. Ты скорее выглядишь, как разбойн<MANWOMAN>, что разнюхивает в моей комнате, нет ли тут ценных вещей или золота. Пожалуй, тебе стоило бы подумать о своей карьере в области домашнего хозяйства. У прислуги гораздо меньше шансов окончить свои дни на острие копья, чем у представителей того ремесла, которым занимаешься ты. Просто намек. Надеюсь, ты уже уходишь?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7988 /* ~Мои дела — это только МОИ дела. Если этот ответ тебя не устраивает, могу предложить тебе пожаловаться Бентли в баре. Расскажи ему, как ты, вломившись в мою комнату, требуешь поведать тебе о моих личных делах. Уверен, он выразит тебе свое сочувствие, когда стража будет «выдворять» тебя за пределы его собственности. Надеюсь, ты уже уходишь? Всего тебе хорошего.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #7989 /* ~Опять ты меня беспокоишь? Ты, определенно, нарываешься на неприятности, да? К счастью для тебя, я совершенно не намерен обращать на тебя внимание.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7994 /* ~Как твой хороший друг, я хотел бы доверить тебе это ценное кольцо. Это семейная реликвия, и я боюсь, что его могут украсть. Со всеми этими ворами и бандитами, шатающимися в округе, не трудно предположить, что они могут быть и здесь, в гостинице.~ */
  IF ~~ THEN DO ~GiveItem("RING17",LastTalkedToBy(Myself))
~ EXIT
END
