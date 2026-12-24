// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SERWEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SERWEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8325 /* ~Эй, зачем ты беспокоишь меня? Мне и так есть чем заняться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8326 /* ~Если будешь лапать меня своими руками, клянусь, я их тебе поотрываю! Заказывай у барной стойки.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SpokeToAreana","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #8328 /* ~Эй, зачем ты беспокоишь меня? Мне и так есть чем заняться. Этот ублюдок Сирдемак лакает бухло ведрами. Глупый контрабандист, должно быть, тратит здесь половину всех своих денег.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8329 /* ~Я каждый день слышу столько всего, что потом с трудом вспоминаю из этого хоть что-то.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9086 /* ~Проваливай, дурья башка!~ */
  IF ~~ THEN EXIT
END
