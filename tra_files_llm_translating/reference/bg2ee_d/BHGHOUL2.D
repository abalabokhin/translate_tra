// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHGHOUL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHGHOUL2~

IF ~~ THEN BEGIN 0 // from:
  SAY #23283 /* ~No, brother! You mussst resissst!~ */
  IF ~~ THEN EXTERN ~BHGHOUL1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #23285 /* ~They are alive, brother! Alive! We mussst ssstrive to be ssscivilized!~ */
  IF ~~ THEN EXTERN ~BHGHOUL1~ 2
END
