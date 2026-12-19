// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRACOLY.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRACOLY~

IF ~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #87228 /* ~Praise the goddess!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #87228 /* ~Praise the goddess!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #87230 /* ~Rasaad stands true in the light and the shadows.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,4)
~ THEN BEGIN 3 // from:
  SAY #87231 /* ~A new day dawns for the Trust.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #87232 /* ~May the goddess smile twice upon you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #87233 /* ~ 'Twixt light and darkness, there lies the truth.~ */
  IF ~~ THEN EXIT
END
