// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE9~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #8129 /* ~Кто ты? О, пожалуйста, только не создавай проблем в нашем доме. Девис и так сильно взволнован, и ни к чему, чтобы его еще донимали всякие проходимцы. Пожалуйста, уходи.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #8130 /* ~Извини, если кажусь немного обеспокоенной, но мой муж расстроен, и я не хочу, чтобы кто-нибудь расстроил его еще сильнее. Пожалуйста, уходи.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8131 /* ~Находиться рядом с великими героями — это всегда большая честь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9059 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
