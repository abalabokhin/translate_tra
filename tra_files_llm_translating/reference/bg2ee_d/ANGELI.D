// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANGELI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANGELI~

IF ~~ THEN BEGIN 0 // from:
  SAY #20454 /* ~The dead are gone. The names of people I barely remember cause me no pain.~ */
  IF ~~ THEN REPLY #20455 /* ~I do not remember Gorion with sadness, despite his end.~ */ GOTO 1
  IF ~~ THEN REPLY #20462 /* ~Yes, and when it was over, you felt like it was yours.~ */ GOTO 2
  IF ~~ THEN REPLY #20464 /* ~I... I see. That attitude will not make you popular among the living that do remember. The dead leave their tendrils behind, for good or bad.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20456 /* ~Hmm... seems I cannot help but speak of the dead lately. I did not wish to cause you any distress if I have.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20463 /* ~They were my window, because we could not travel in safety.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #20465 /* ~This I know all too well. ~ */
  IF ~~ THEN EXIT
END
