// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB34.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB34~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93144 /* ~Subject 34. Human Chondathan male. Moderate magical talent. Idiosyncratic tendencies consistent with other wild mages. One of our first casualties. Induced surge activity too quickly.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB34","OH6300",2)
TriggerActivation("TRWMC34",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB34","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB34","OH6300",0)
~ EXIT
END
