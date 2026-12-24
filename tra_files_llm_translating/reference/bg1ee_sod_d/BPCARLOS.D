// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BPCARLOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BPCARLOS~

IF ~~ THEN BEGIN 0 // from:
  SAY #29389 /* ~По крайней мере, <HESHE> не в клетке.~ [BP_29389] */
  IF ~~ THEN EXTERN ~BPCIRIL~ 0
END
