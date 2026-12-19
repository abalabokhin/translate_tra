// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELF9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELF9~

IF ~NumTimesTalkedTo(0)
Global("ElvenAvatar","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #57790 /* ~I... I barely made it to the gates here, my friend. I was part of the small garrison that remained after the army left to combat the dark ones...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #57791 /* ~We saw the Exile fly in astride a terrible black dragon... Its acid breath rained down even as elementals, golems, and demons appeared inside the walls!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #57792 /* ~I fought... as long as I could... against a creature made of fire. I was forced to retreat here with many others. You must stop them! Save my people!~ */
  IF ~~ THEN EXIT
END

IF ~Global("ElvenAvatar","GLOBAL",0)~ THEN BEGIN 3 // from:
  SAY #57793 /* ~Please... help my people. We are being slaughtered by the Exile's dark magics, and we cannot fight against it! Please!~ */
  IF ~~ THEN EXIT
END

IF ~Global("ElvenAvatar","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #57794 /* ~Thank Rillifane... you have summoned the old guardians to help us. We are saved! Saved!~ */
  IF ~~ THEN EXIT
END
