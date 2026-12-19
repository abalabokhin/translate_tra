// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB42.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB42~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93135 /* ~Subject 42. Elf male. Alchemist. Wild magic infuses concoctions. (Compare to Subject 5.) Delusional, unusual speech patterns, expresses desire to see "Wilson," perhaps an imaginary friend.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",3)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",4)
SetGlobal("OHNSUB42","OH6300",2)
TriggerActivation("ZAVIAK",FALSE)
DisplayStringNoNameHead(LastTalkedToBy(Myself),93602)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",3)
!Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB42","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB42","OH6300",0)
~ EXIT
END
