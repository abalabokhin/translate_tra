// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WPWENCH1.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WPWENCH1~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71116 /* ~I'll get your order when I have time. See the bartender if you can't wait.~ */
  IF ~~ THEN EXIT
END
