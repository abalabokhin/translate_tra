// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFEN~

IF ~~ THEN BEGIN 0 // from:
  SAY #7414 /* ~Mauler's Arm +2~ */
  IF ~~ THEN REPLY #7416 /* ~I mean, if I say how the great cycle fells the mighty oak, yielding to the furrows and valleys of a more subtle landscape, is it my fault if you take offense?~ */ GOTO 1
  IF ~~ THEN REPLY #7417 /* ~I do believe that you are correct. We should make our way there now. He said that is was just north of the battlefield, did he not?~ */ GOTO 1
  IF ~~ THEN REPLY #7418 /* ~I see, I see. I shall let the slight pass and...~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #7415 /* ~Very well then. I will let your comment pass and...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7419 /* ~Your opinion is noted. Let us travel onward, for I am ever willing to take my chances.~ */
  IF ~~ THEN EXIT
END
