// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DANNOUN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DANNOUN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23104 /* ~[Proud]I announce Wylfdene[Wolf Dayne], blessed and guided by the spirit of Jerrod, once King of the Tribe of the Bear, now King of the Tribe of the Great Wyrm![Worm]~ [ANN001] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23105 /* ~[Proud]Son of Faynegar[Fayn gar] the Fearless, slayer of the dwarven spy in single combat with a single stroke of his blade; slayer of the great bear—~ [ANN002] */
  IF ~~ THEN EXTERN ~DWYLF~ 0
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 2 // from:
  SAY #23106 /* ~I have nothing to say to you, outlander. Be gone.~ [ANN003] */
  IF ~~ THEN REPLY #9150 /* ~Very well. Farewell.~ */ EXIT
END
