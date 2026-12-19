// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR11~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #48076 /* ~Fer 'e's a jolly good fellow,
Fer 'e's a jolly good fellow,
Fer 'e's a jolly good felloooow... 
Dat nobody can deny!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #48077 /* ~Dat nobody can deny!
Dat nobody can deny!
Ooohhh...~ */
  IF ~~ THEN EXIT
END
