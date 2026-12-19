// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JARDAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JARDAK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18810 /* ~In Amn... a mage is a criminal and a gnome is a spectacle. In this tent... in my world... Kalah was the master, where none would dare to laugh...~ */
  IF ~~ THEN REPLY #18812 /* ~I... I see. What did you wish to know?~ */ GOTO 1
  IF ~~ THEN REPLY #18813 /* ~I want to be absolutely certain that you know nothing of Valygar's whereabouts.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #18814 /* ~Tell me about Valygar... does he have any friends?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
