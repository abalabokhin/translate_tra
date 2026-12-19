// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNSUB5.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNSUB5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #93143 /* ~Subject 5. Halfling male. Somehow uses wild magic in object creation. (Compare to Subject 42.) Sane but uncooperative.~ */
  IF ~  Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHNSUB5","OH6300",2)
TriggerActivation("KNOCKOTOR",FALSE)
~ EXIT
  IF ~  !Global("OHN_CAGE_ORDER","OH6300",4)
~ THEN REPLY #93149 /* ~Open cage.~ */ DO ~SetGlobal("OHN_CAGE_ORDER","OH6300",9)
SetGlobal("OHNSUB5","OH6300",0)
~ EXIT
  IF ~~ THEN REPLY #93150 /* ~Leave cage.~ */ DO ~SetGlobal("OHNSUB5","OH6300",0)
~ EXIT
END
