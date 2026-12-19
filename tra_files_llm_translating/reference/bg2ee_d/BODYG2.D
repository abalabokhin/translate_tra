// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BODYG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BODYG2~

IF ~CheckStatGT(LastTalkedToBy(),13,42)~ THEN BEGIN 0 // from:
  SAY #29711 /* ~Any business you wish to conduct, you shall have to conduct with Lord Ketlaar.~ */
  IF ~~ THEN EXIT
END

IF ~CheckStatLT(LastTalkedToBy(),14,42)~ THEN BEGIN 1 // from:
  SAY #29712 /* ~Stand back, peasant! You are in the presence of the Lord of the Argrim family, and you will keep your distance!~ */
  IF ~~ THEN EXIT
END
