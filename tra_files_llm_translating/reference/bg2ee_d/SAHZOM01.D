// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAHZOM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAHZOM01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #46763 /* ~Yoou shhhalll nnot esssscape thisss place, mmmmortalsss! Preeepare tooo join ussss!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
