// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BEGGNA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BEGGNA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #354 /* ~Нехватка руды лишила меня работы. Одолжишь монетку, пока я не встану на ноги?~ */
  IF ~~ THEN JOURNAL #26869 /* ~Неприятности в регионе
Один повстречавшийся мне нищий, как оказалось, когда-то был торговцем, пока нехватка железа не разрушила весь его бизнес. Думаю, он не единственный, кто пострадал от этого странного явления.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #355 /* ~Подайте, подайте на пропитание...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #356 /* ~У меня нет ничего ценного... п-пожалуйста, оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #5798 /* ~Похоже, у меня какое-то расстройство желудка, но это всё, что я знаю.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(4,4)
~ THEN BEGIN 4 // from:
  SAY #8939 /* ~Пожалуйста, не нужно надо мной смеяться. Я всего лишь жалкий нищий, которому требуется сочувствие, а не насмешки.~ */
  IF ~~ THEN EXIT
END
