// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSGAYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSGAYL~

IF ~~ THEN BEGIN 0 // from:
  SAY #16789 /* ~We know of your treachery, Irenicus! Where have you taken our brethren?! ~ [GAELEN36] */
  IF ~~ THEN EXTERN ~CSIREN~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16794 /* ~Men! Kill 'im!~ [GAELEN37] */
  IF ~~ THEN DO ~StartCutScene("Cut01b")~ EXIT
END
