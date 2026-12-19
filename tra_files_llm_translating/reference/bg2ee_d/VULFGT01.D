// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VULFGT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VULFGT01~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #35082 /* ~Senior Vulova does not want to talk to anybody at this time. If you would like to speak with him, I suggest you return at a later time. He does not, however, deal with common street merchants or customers that do not buy in volume.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #35083 /* ~Remove yourselves, and do not return without due purpose.~ */
  IF ~~ THEN EXIT
END
