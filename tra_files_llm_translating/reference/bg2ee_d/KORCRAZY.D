// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORCRAZY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORCRAZY~

IF ~~ THEN BEGIN 0 // from:
  SAY #30599 /* ~Uh... killin' then?~ */
  IF ~~ THEN EXTERN ~KORSHAG~ 11
END

IF ~Global("KorganTomb","GLOBAL",1)
//Dead("Pimlico")
!See("Korgan")
!Dead("korshag")
!StateCheck("korshag",STATE_SLEEPING)~ THEN BEGIN 1 // from:
  SAY #30604 /* ~Take a leap. I'm no for talking. Chew your leg I will! Munch munch!~ */
  IF ~~ THEN EXTERN ~KORSHAG~ 5
END
