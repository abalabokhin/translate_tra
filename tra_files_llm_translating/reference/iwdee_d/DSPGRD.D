// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSPGRD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSPGRD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11440 /* ~Halt. I cannot allow you to proceed.~ */
  IF ~~ THEN EXIT
END
