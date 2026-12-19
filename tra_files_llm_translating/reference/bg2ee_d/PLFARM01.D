// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLFARM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLFARM01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #37592 /* ~I am only Lanka's assistant. If you wish something, best you speak to her or the baron directly. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37657 /* ~Lanka? Is this true? ~ */
  IF ~~ THEN EXTERN ~PLFARM02~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37661 /* ~My... my father was injured in one of those fires. You did this? He did this?!~ */
  IF ~~ THEN EXTERN ~PLMETR01~ 22
END
