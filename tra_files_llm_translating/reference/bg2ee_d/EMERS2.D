// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EMERS2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EMERS2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #10139 /* ~You are not responsible for everything the drow do, Viconia. ~ */
  IF ~~ THEN JOURNAL #10140 /* ~Escaping the asylum

It seems I have collected the hand of the creator and the crystal that the door needed. The way is open... hopefully for me to escape, although somehow I doubt it is this easy.~ */ EXIT
END
