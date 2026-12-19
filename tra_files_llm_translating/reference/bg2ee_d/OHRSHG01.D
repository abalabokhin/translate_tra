// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHG01.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHG01~

IF ~  GlobalLT("OHR_FINALE","GLOBAL",9)
~ THEN BEGIN 0 // from:
  SAY #83049 /* ~Protect Alorgoth! Defend the master!~ */
  IF ~~ THEN EXTERN ~OHRALOR2~ 1
END

IF ~  GlobalLT("OHR_FINALE","GLOBAL",9)
~ THEN BEGIN 1 // from:
  SAY #83049 /* ~Protect Alorgoth! Defend the master!~ */
  IF ~~ THEN EXTERN ~OHRALOR2~ 21
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #82558 /* ~Be off with you.~ */
  IF ~~ THEN EXIT
END
