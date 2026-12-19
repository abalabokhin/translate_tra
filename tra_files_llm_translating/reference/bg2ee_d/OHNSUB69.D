// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB69.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB69~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93146 /* ~Subject 69. Blue-skinned elf male. Erratic surges, moderate talent. Like many other wild mages, shows inclination toward performance. Unclear if wild magic manifests in speech pattern and/or coloration.~ */
  IF ~~ THEN GOTO 1
  IF ~  Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93147 /* ~Died soon after delivery by Hayes. Rigorous but fruitless series of experiments.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB69","OH6300",2)
TriggerActivation("DAXUS",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB69","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB69","OH6300",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #93148 /* ~Very promising subject. Skin and brain tissue both hold clues.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB69","OH6300",2)
TriggerActivation("DAXUS",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB69","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB69","OH6300",0)
~ EXIT
END
