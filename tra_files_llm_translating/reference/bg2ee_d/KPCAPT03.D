// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPCAPT03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPCAPT03~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #61079 /* ~Good work in opening the bridge. My people will continue to engage them for as long as possible. I truly hope that we will draw enough of them out. Destroy the troll's leader for us, we beg of you!~ */
  IF ~~ THEN EXIT
END
