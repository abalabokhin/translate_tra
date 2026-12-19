// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB9.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB9~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93136 /* ~Subject 9. Half-orc male. Strong evocation, tied to temperament? Violent, terse.~ */
  IF ~~ THEN GOTO 2
  IF ~  GlobalGT("ohn_regi_plot","GLOBAL",5)
~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #93137 /* ~Subject was in violent rage. Struggled. Heeded our warnings about prison and desisted. Rage tied to surges? Investigate.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB9","OH6300",2)
TriggerActivation("REGINALD",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB9","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB9","OH6300",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #93138 /* ~Subject struggled violently against prison despite our warnings. Killed by magical ward. Rage tied to surges? Investigate what remains of brain tissue.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB9","OH6300",2)
TriggerActivation("REGINALD",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB9","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB9","OH6300",0)
~ EXIT
END
