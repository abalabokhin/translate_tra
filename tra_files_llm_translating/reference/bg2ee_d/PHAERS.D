// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PHAERS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PHAERS~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18766 /* ~That does not concern you. Simply answer my questions and you shall not come to harm.~ */
  IF ~~ THEN REPLY #18767 /* ~Perhaps... this will be for the best. I will try to find assistance from my fellow druids, southwest of Trademeet. They will be able to help, I am sure.~ */ GOTO 1
  IF ~~ THEN REPLY #18768 /* ~A friend of the master's? Oh dear, he has been gone for quite some time. No, I'm afraid I haven't heard from him since those awful wizards came to see him.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18769 /* ~Some wizards came to see him? When was this?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18771 /* ~Well, he did murder two of them, didn't he? I don't expect anyone could do that to the Cowled Wizards and expect to get away with it.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
