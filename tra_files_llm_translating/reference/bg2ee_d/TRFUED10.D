// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRFUED10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRFUED10~

IF ~~ THEN BEGIN 0 // from:
  SAY #45217 /* ~Do not flatter yourself, Lurraxol pig. If I were to touch you, it would be to throw you out and that is all!~ */
  IF ~~ THEN EXTERN ~TRFUED09~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #45219 /* ~The Lurraxols are nothing more than peasants! I laugh at your ignorance, fool!~ */
  IF ~~ THEN EXTERN ~TRFUED09~ 2
END

IF ~Dead("trfued09")~ THEN BEGIN 2 // from:
  SAY #45222 /* ~The fool! He should have known better than to take on an Alibakkar better! I spit upon his foul body! Ptoo!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
