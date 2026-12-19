// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BGUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BGUARD1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #26303 /* ~I am an escort to the Lord Feveron and the Lady Diana... you will maintain your manners with them or suffer the consequences. Now off with you, citizen, before you make trouble.~ */
  IF ~~ THEN EXIT
END
