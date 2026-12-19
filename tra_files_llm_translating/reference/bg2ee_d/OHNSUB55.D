// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB55.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB55~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93139 /* ~Subject 55. Human Calishite female. Deep but untapped well of magical talent. Surprising mastery of surges. ~ */
  IF ~~ THEN GOTO 1
  IF ~  GlobalLT("ohn_amanis_plot","GLOBAL",5)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93140 /* ~Morose, stubborn. Does not yield to experiments. May have to use more severe measures.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",0)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",1)
SetGlobal("OHNSUB55","OH6300",2)
TriggerActivation("AMANIS",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",0)
!Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB55","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB55","OH6300",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #93141 /* ~Desperate, morose. Little will. Died after first experiment.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",0)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",1)
SetGlobal("OHNSUB55","OH6300",2)
TriggerActivation("AMANIS",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",0)
!Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB55","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB55","OH6300",0)
~ EXIT
END
