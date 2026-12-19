// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOBE4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOBE4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8090 /* ~No, you were wise to seek council when tempted. You would not have lived to see the dawn. Forgive my repetition, but we must get back to the business at hand.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8091 /* ~Ring of Lock Picks~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8092 /* ~Ring of Air Control~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8093 /* ~No, I have no room for you at this time. I will just observe.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 4 // from:
  SAY #9064 /* ~Besides, perhaps she took her own life. Maybe she pined for her beloved to return. "Oh where oh where is Cernd?" whom I do not see even now.~ */
  IF ~~ THEN EXIT
END
