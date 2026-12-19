// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEATH1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEATH1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #22901 /* ~What kind of service was it you wanted, then?~ */
  IF ~~ THEN JOURNAL #23225 /* ~A spectator and his chest are rarely parted

I convinced the spectator beholder to let me open the chest, and I retrieved Sekolah's Tooth from inside. The beholder decided there is no point in guarding an empty box, so he has wandered off, pleased. Not a bad guy overall.~ */ EXIT
END
