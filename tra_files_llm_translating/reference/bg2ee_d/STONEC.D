// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STONEC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STONEC~

IF ~Global("DurStatue","GLOBAL",1)
Global("DurStatx","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #23297 /* ~...no, no! The sssmell! I cannot resissst!~ */
  IF ~~ THEN EXIT
END

IF ~Global("viking","GLOBAL",1)
Global("vikingx","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #23290 /* ~What isss thisss? What isss thisss? Living onesss? Here? I mussst tell the mayor!~ */
  IF ~~ THEN EXIT
END

IF ~Global("Durtomb","GLOBAL",1)
Global("Durtombx","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #23323 /* ~Boo is small, but is more than people believe. Evil will see you the same as Boo, and that will help you. You will make fine paladin, and I am proud to fight alongside. ~ */
  IF ~~ THEN EXIT
END
