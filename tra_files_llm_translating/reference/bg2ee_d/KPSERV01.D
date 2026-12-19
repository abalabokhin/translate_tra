// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPSERV01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPSERV01~

IF ~Global("ServantAttack","AR1302",0)~ THEN BEGIN 0 // from:
  SAY #49225 /* ~No! Please! Don't punish me anymore!~ */
  IF ~~ THEN DO ~ActionOverride("kptrol04",Attack("kpserv01"))
SetGlobal("ServantAttack","AR1302",1)~ EXIT
END

IF ~Global("ServantAttack","AR1302",1)~ THEN BEGIN 1 // from:
  SAY #49226 /* ~Help me! Please!~ */
  IF ~~ THEN DO ~ActionOverride("kptrol05",Attack("kpserv02"))~ EXIT
END
