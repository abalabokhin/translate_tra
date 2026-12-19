// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MONKTU 8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKTU 8~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17624 /* ~It's not as much as the fiend had, but it's plenty, and it's at a significant discount for you. Just speak to Bernard... I still have him handling the store.~ */
  IF ~~ THEN EXIT
END
