// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMIA~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #36453 /* ~I... I am sorry, m'<LADYLORD>. All of the Delryns are dead an' gone, I fear... Lord Cor was killed by 'is son, that failed knight. Then 'is son went an' killed himself. Pity, that. Tsk.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
