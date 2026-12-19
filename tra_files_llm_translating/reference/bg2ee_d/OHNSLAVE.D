// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSLAVE.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSLAVE~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #4889 /* ~Help us... please.~ [SLAVE02] */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #4891 /* ~Get me out of this hellhole.~ [SLAVE04] */
  IF ~~ THEN EXIT
END
