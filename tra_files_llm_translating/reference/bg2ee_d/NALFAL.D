// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NALFAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NALFAL~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #46252 /* ~Mourners in search of the Lord de'Arnise ceremony? If you are, please enter the door behind me. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #46253 /* ~Lord de'Arnise was quite important, and his service is to be held on the upper partition of the tombs.~ */
  IF ~~ THEN EXIT
END
