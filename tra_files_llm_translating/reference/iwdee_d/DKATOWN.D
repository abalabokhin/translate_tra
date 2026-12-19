// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DKATOWN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DKATOWN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8496 /* ~Thanks for your help, stranger. These beasts came out of nowhere. Watch your backs... there are more of them about.~ */
  IF ~~ THEN REPLY #8497 /* ~Glad to be of help. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #8498 /* ~You'd best hurry. Even as we speak, innocent folk are dying. These creatures must be stopped!~ */
  IF ~~ THEN REPLY #8499 /* ~Farewell.~ */ EXIT
END
