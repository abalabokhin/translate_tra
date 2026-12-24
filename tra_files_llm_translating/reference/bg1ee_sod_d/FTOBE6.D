// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8176 /* ~О-о, маме наверняка не понравится, что ты суешь сюда свой нос. Незнаком<MALEFEMALE> на ее кухне? Вряд ли она это так просто оставит.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #8177 /* ~На твоем месте я бы не стала тут не околачиваться. Мама бывает весьма скандальной, если ее разозлить.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8178 /* ~Знаешь ли, я не замужем. Я как раз ищу хорошего парня, который согласится взять меня в жены.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9062 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
