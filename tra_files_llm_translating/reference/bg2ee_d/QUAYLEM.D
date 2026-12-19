// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : QUAYLEM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~QUAYLEM~

IF ~~ THEN BEGIN 0 // from:
  SAY #20303 /* ~Little Aerie, is that you? I have no eyes, no eyes! ~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~AERIEJ~ 0
END

IF ~!InParty("Aerie")
NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #20304 /* ~You there! I am not what I seem to be! It is me... Quayle.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #20305 /* ~Some of these beasts are illusions, and some are real. Don't attack the illusions!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #20306 /* ~If you attack the illusions, you'll have acknowledged them, and then their damage will become real to you.~ */
  IF ~~ THEN EXIT
END
