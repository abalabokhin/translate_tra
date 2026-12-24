// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TOURIST.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TOURIST~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22918 /* ~Ух ты, какое потрясающее место.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #22919 /* ~Этот парень Айк любит поговорить, да?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 2 // from:
  SAY #22921 /* ~Мне наплевать, что говорит Айк, я хочу сам здесь всё осмотреть.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Dead("Tourist1")
~ THEN BEGIN 3 // from:
  SAY #22922 /* ~О боги! Что это за адское место?! Френсиса зажарили, словно поросенка на вертеле!~ */
  IF ~~ THEN EXIT
END
