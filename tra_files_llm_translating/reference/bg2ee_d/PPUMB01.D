// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPUMB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPUMB01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #47559 /* ~The Bitch Queen of the Deeps welcomes you to her house, mortals. Do you seek her favor in your travels?~ */
  IF ~~ THEN REPLY #47560 /* ~I do. What services have you available?~ */ DO ~StartStore("ppumb01",LastTalkedToBy())~ EXIT
  IF ~~ THEN REPLY #47561 /* ~I do not have need of your services.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #47564 /* ~You would be foolish to spurn her gifts, but it is your life to take in your hands as you see fit. ~ */
  IF ~~ THEN EXIT
END
