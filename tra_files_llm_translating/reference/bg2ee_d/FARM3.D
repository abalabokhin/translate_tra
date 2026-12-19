// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FARM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FARM3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 1 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3315 /* ~Kundane +2~ */
  IF ~~ THEN DO ~SetGlobalTimer("Farmer","GLOBAL",20)
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6142 /* ~Bladesinger Chain +4~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~GlobalTimerExpired("Farmer","GLOBAL")
~ THEN BEGIN 2 // from:
  SAY #6893 /* ~Lose the scroll, Edwin. Evil begets evil and can only lead to ruin and despair.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Farmer2","GLOBAL",40)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~GlobalTimerExpired("Farmer2","GLOBAL")
~ THEN BEGIN 3 // from:
  SAY #6894 /* ~I'll wait no longer! I have studied enough! This will be mine! Life eternal and unlimited power!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #8985 /* ~Ah, she is long since gone. If I began ignoring her while she was still here, why can't you release yourself after years? Best you learn to control yourself.~ */
  IF ~~ THEN EXIT
END
