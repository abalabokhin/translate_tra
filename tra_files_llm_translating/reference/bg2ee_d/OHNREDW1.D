// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW1~

IF ~  Global("OHN_DUKEEM_PLOT","OH6300",1)
~ THEN BEGIN 0 // from:
  SAY #91682 /* ~What in the Hells? Gul Dukeem, this <PRO_MANWOMAN> is aiding the wild mages against us! Why did you let <PRO_HIMHER> in?~ */
  IF ~~ THEN DO ~SetGlobal("OHN_DUKEEM_PLOT","OH6300",2)
~ EXTERN ~OHNGDUKE~ 22
END

IF ~~ THEN BEGIN 1 // from:
  SAY #91684 /* ~Well, don't just stand there! Kill <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~SetGlobal("ohn_agressive_rw","OH6300",1)
Enemy()
~ EXIT
END
