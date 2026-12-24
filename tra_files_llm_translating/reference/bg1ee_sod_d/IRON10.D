// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON10~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4347 /* ~Эй, ты! Тебе нельзя здесь находиться! Сдавайся немедленно.~ */
  IF ~~ THEN REPLY #808 /* ~Готовься к смерти, ничтожный стражник.~ */ GOTO 1
  IF ~~ THEN REPLY #812 /* ~Я сдаюсь.~ */ GOTO 2
  IF ~~ THEN REPLY #4348 /* ~Я так не думаю.~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4349 /* ~Ты ведь не убьешь мужчину, у которого есть жена и десяток детишек, правда?~ */
  IF ~~ THEN REPLY #4350 /* ~Еще как убью.~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #4351 /* ~Конечно, нет, тебе и так уготована участь похуже смерти.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4353 /* ~Подожди здесь, пока не прибудут остальные стражники.~ */
  IF ~~ THEN DO ~SetGlobal("iron10talk","AR1801",1)
CreateCreature("IRONGU01",[140.1555],NNE)
CreateCreature("IRONGU02",[141.1646],NNE)
CreateCreature("IRONGU03",[186.1729],NNE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #14383 /* ~Большое спасибо за проявленное милосердие!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
