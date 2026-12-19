// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THRALL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THRALL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #39751 /* ~You have our thanks for destroying our collars. If you are in search of the newest captives, you can find them in the northwest part of the complex. Perhaps they will have a way to save us from this forsaken prison.~ */
  IF ~~ THEN EXIT
END
