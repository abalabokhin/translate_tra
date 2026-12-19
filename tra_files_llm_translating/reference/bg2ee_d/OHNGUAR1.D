// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNGUAR1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNGUAR1~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #91685 /* ~Off limits, stranger. Talk to Dukeem if you want through.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #91686 /* ~No one passes without Dukeem's permission.~ */
  IF ~~ THEN EXIT
END
