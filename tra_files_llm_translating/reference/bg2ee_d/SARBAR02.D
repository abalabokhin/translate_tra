// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARBAR02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARBAR02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #71120 /* ~Welcome to the Tankard Tree. Would you like to see our services?~ */
  IF ~~ THEN REPLY #71121 /* ~Yes, I would.~ */ GOTO 2
  IF ~~ THEN REPLY #71122 /* ~Not at this time.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #71123 /* ~Thank you. Come again and be sure to talk to our owner, Pyrgam Aleson.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #71124 /* ~The siege has somewhat depleted my larders, but you are welcome to whatever I have in stock. Unlike most folks here, I don't blame you outsiders for all the troubles.~ */
  IF ~~ THEN DO ~StartStore("Sarbar01",LastTalkedToBy())~ EXIT
END
