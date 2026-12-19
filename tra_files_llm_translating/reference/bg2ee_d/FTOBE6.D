// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOBE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOBE6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8176 /* ~You bastard! I have slaved away for you all of these years and this is the thanks that I get? I spit at your feet, you fool!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~True()
~ THEN BEGIN 1 // from:
  SAY #8177 /* ~As I shall! You are the one who is unworthy. Come, <CHARNAME>. It is time to exit this viper pit. I've no taste for these petty politics any longer! Dogs, one and all!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8178 /* ~Do as the prelate suggests, Anomen. You have worn out your welcome and must no longer taint this place with your presence. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 3 // from:
  SAY #9062 /* ~I will make noise, so much that no matter your bribe, the guards will have to investigate you, your history, your company...~ */
  IF ~~ THEN EXIT
END
