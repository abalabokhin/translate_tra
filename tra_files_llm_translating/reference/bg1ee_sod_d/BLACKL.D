// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BLACKL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BLACKL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #2842 /* ~Раньше солнце выгорит дотла, чем у меня не окажется того, что тебе нужно. За соответствующую цену, конечно же.~ */
  IF ~  !Global("Chapter","GLOBAL",7)
~ THEN GOTO 1
  IF ~  Global("Chapter","GLOBAL",7)
~ THEN DO ~StartStore("stoblack",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #2843 /* ~Что тебе нужно сейчас? Запомни, или платишь наличными, или уходишь ни с чем. Я не даю в долг, особенно новеньким.~ */
  IF ~~ THEN DO ~StartStore("stoblack",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2844 /* ~А теперь оставь меня! Мне нужно вернуться к подсчетам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2845 /* ~Тревога! Тревога! Предате<SONDAUGHTER> в гильдии! Схватите <HISHER> живьем, чтобы мы могли убить <HISHER> медленно!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #6393 /* ~Как твоя хорошая подруга, я должна предупредить тебя, что здесь не любят магию, особенно ту, которая используется против представителей гильдии. Скорее всего, мне придется убить тебя, как только это дешевое колдовство развеется.~ */
  IF ~~ THEN EXIT
END
