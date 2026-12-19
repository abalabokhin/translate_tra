// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VAMPJAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VAMPJAH~

IF ~~ THEN BEGIN 0 // from:
  SAY #56561 /* ~W-what do you wish of me, mistress? I am your s-servant in all things.~ */
  IF ~~ THEN EXTERN ~C6BODHI~ 7
END
