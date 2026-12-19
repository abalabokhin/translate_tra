// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB11.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB11~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93142 /* ~Subject 11. Gnome male. Wild magic discovered late in life. Erratic surges. Cantankerous, obsessive. Drugged. When not drugged, talks about cats incessantly.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",2)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",3)
SetGlobal("OHNSUB11","OH6300",2)
TriggerActivation("BARAD",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",2)
!Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB11","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB11","OH6300",0)
~ EXIT
END
