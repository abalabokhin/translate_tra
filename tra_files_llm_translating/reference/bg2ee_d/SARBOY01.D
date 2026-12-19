// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARBOY01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARBOY01~

IF ~Global("Boytalk","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #64275 /* ~Are you a Bhaalspawn? You don't look so scary to me.~ */
  IF ~~ THEN DO ~SetGlobal("Boytalk","GLOBAL",0)~ EXIT
END

IF ~Global("Boytalk","GLOBAL",0)
!Dead("gromnir")
~ THEN BEGIN 1 // from:
  SAY #64276 /* ~Gromnir has a big army. When I grow up, I want a big army.~ */
  IF ~~ THEN DO ~SetGlobal("Boytalk","GLOBAL",1)~ EXIT
END

IF ~Global("Boytalk","GLOBAL",0)
Dead("gromnir")
~ THEN BEGIN 2 // from:
  SAY #64277 /* ~I want to go play in the fields, but Momma won't let me go outside the walls.~ */
  IF ~~ THEN DO ~SetGlobal("Boytalk","GLOBAL",1)~ EXIT
END
