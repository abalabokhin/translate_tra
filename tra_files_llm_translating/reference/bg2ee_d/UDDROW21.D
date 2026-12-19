// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW21.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW21~

IF ~Global("aware","AR2201",1)~ THEN BEGIN 0 // from:
  SAY #52848 /* ~The sanctuary of Lolth is only open to those she wishes! Light will take all others! Light will take you!~ */
  IF ~~ THEN DO ~SetGlobal("aware","AR2201",2)
SetGlobal("DrowCityHostile","GLOBAL",1)~ EXIT
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #61180 /* ~I am not permitted to speak with you.~ */
  IF ~~ THEN EXIT
END
