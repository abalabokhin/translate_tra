// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGENMOND.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGENMOND~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #16906 /* ~Eyes filled with hatred and bloodlust gaze upon you steadily. There is no other reaction from the creature.~ */
  IF ~~ THEN EXIT
END
