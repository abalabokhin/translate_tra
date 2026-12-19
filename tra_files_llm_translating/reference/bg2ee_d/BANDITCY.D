// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BANDITCY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BANDITCY~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10089 /* ~Deep Drow is inelegant when discussing beauty, but has seventy words for cruel. Few of my sisters prized the sights of our dark world, but I ache for them each night.~ */
  IF ~~ THEN EXIT
END
