// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TTSER1.DLG
// source   : data/Tutorial.Bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TTSER1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #30141 /* ~Привет! Всё просто, верно? А теперь я собираюсь проявить враждебность. Мой круг станет красным, и тогда ты можешь щелкнуть по мне левой кнопкой мыши, чтобы напасть.~ [TTSER101] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30143 /* ~Ну же! Давай... ударь меня, если сможешь!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  Global("Hit","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #30144 /* ~Отлично, это был хороший удар. Продолжи разговор с Белтом.~ [TTSER102] */
  IF ~~ THEN DO ~SetGlobal("Hit","LOCALS",0)
SetGlobal("TutorialLesson","GLOBAL",3)
EscapeArea()
~ EXIT
END
