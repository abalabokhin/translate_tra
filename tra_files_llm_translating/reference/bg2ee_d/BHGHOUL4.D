// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGHOUL4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGHOUL4~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #23293 /* ~...n-no... I will resissst the sssmell! Ssstand away, pleassse!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #23294 /* ~We... we triesss to be good... we triesss to be human...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #23296 /* ~The mayor leadsss usss... he tellsss usss to be ssscivilized...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #23297 /* ~...no, no! The sssmell! I cannot resissst!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #23309 /* ~Pleassse! Do not hurt usss!~ */
  IF ~~ THEN EXIT
END
