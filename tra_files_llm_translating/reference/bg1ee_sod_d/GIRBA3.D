// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GIRBA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GIRBA3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8840 /* ~Я собираюсь использовать магию, когда вырасту. Это так красиво.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8841 /* ~Я чувствую себя в безопасности за огромными стенами, которые окружают город.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~  True()
~ THEN BEGIN 2 // from:
  SAY #8842 /* ~Стражники хорошие, но иногда они плохо поступают с плохими жителями.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9025 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #9026 /* ~Ты и вполовину так дурно не пахнешь, как большинство искателей приключений.~ */
  IF ~~ THEN EXIT
END
