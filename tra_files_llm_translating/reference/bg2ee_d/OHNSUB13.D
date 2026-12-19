// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB13.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB13~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93145 /* ~Subject 13. Human Chondathan female. Minor magical talent, good potential for growth. Normal temperament. Strong, healthy candidate for advanced experimentation.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",1)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",2)
SetGlobal("OHNSUB13","OH6300",2)
TriggerActivation("TRWMC13",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",1)
!Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB13","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB13","OH6300",0)
~ EXIT
END
