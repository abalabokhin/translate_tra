// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDHRT1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDHRT1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #99822 /* ~I'm sorry, <PRO_SIRMAAM>, but the Order is temporarily closed for... repairs. There was an incident here recently, and we'd like to sort it out before we allow anyone in.~ */
  IF ~~ THEN EXIT
END
