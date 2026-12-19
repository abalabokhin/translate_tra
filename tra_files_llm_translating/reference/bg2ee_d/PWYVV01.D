// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PWYVV01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PWYVV01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #37030 /* ~Hmmm... vermin, I see. Come, my pretty thralls. These are no escaped prisoners... these are invaders! We must destroy them for my master!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
~ EXIT
END
