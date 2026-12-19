// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARGRL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARGRL01~

IF ~Global("Girltalk","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #64278 /* ~Shush! Momma says I'm not to talk to strangers. ~ */
  IF ~~ THEN DO ~SetGlobal("Girltalk","GLOBAL",1)~ EXIT
END

IF ~Global("Girltalk","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #64279 /* ~Gromnir's mean. My momma said so.~ */
  IF ~~ THEN DO ~SetGlobal("Girltalk","GLOBAL",2)~ EXIT
END

IF ~Global("Girltalk","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #64280 /* ~My momma says I should run away if strangers talk to me. ~ */
  IF ~~ THEN DO ~SetGlobal("Girltalk","GLOBAL",0)~ EXIT
END
