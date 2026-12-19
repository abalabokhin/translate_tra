// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDTRAP04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDTRAP04~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #50607 /* ~Release! The living shall pay for the undeath of this prison! I walk again!~ */
  IF ~~ THEN REPLY #50611 /* ~Yes, you are free. Have you kind words or a reward for your savior?~ */ GOTO 1
  IF ~~ THEN REPLY #50612 /* ~What manner of beast are you?~ */ GOTO 1
  IF ~~ THEN REPLY #50613 /* ~Vile creature! Back! Back to your prison!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #50614 /* ~The living prattle to Alchra. Ah, it has been long since I heard their screams. I will not waste time with these simian creatures.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #50615 /* ~Come to your deaths quickly, meat-children. I have treacherous drow to deal with.~ */
  IF ~~ THEN DO ~Enemy()
EraseJournalEntry(57553)~ SOLVED_JOURNAL #57554 /* ~Victims of imprisonment

A lich?! I will have to be on my guard if I dare to release any more beings from the crystal.~ */ EXIT
END
