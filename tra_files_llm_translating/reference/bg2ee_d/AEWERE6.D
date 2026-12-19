// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE6~

IF ~~ THEN BEGIN 0 // from:
  SAY #41020 /* ~You would. Anything he says is perfectly acceptable to you. We all know where your loyalties lie.~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41033 /* ~You are one to talk. Smell yourself in the morning lately?~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41045 /* ~I'm not eating a thing you touch.~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41047 /* ~Yes, actually, I do.~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 6
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41053 /* ~Like a good little puppy, hmmm?~ */
  IF ~~ THEN EXTERN ~AEWERE5~ 5
END
