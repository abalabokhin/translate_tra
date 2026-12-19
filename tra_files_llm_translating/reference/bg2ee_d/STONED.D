// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STONED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STONED~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~Global("DurStatue","GLOBAL",1)
Global("DurStatx","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #23288 /* ~You bear the mark of one and the same. Here you are welcome and may rest in safety.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("viking","GLOBAL",1)
Global("vikingx","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #23292 /* ~Again our words are yours to hear for the listening.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("Durtomb","GLOBAL",1)
Global("Durtombx","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #23322 /* ~I could not do it, despite my hunt of all things evil. I don't think anyone suspects, but... but I am not the smartest person.~ */
  IF ~~ THEN EXIT
END
