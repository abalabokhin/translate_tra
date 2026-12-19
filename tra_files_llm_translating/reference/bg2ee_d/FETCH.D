// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FETCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FETCH~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #36577 /* ~Your chambers are as you wished, mistress. Master Antenos has bid me visit you as requested, mistress. Is there anything else you require, mistress?~ */
  IF ~~ THEN REPLY #36578 /* ~What is your name that I might acknowledge you with respect?~ */ GOTO 1
  IF ~~ THEN REPLY #36579 /* ~What is your purpose here? ~ */ GOTO 1
  IF ~~ THEN REPLY #36580 /* ~You have mistaken me for someone else. Are you well?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #36583 /* ~I will get your notes when you require them, mistress. I am at your call at all times, mistress. Might I serve you, mistress?~ */
  IF ~~ THEN EXIT
END
