// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DDGUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGUARD1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #40967 /* ~I am the gatekeeper. Here is the fallen king, laid low by his enemies as the Year of the Burning Sky fell to the Year of the Harvest of Scales. My eyes see all to guard as I should.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #40990 /* ~You are not of the scale, but you are also not of the family. You have passed the door, but shall not go further. Down, down to the ground in reverence for the dead.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
