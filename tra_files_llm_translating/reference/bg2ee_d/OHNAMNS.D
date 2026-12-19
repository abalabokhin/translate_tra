// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNAMNS.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNAMNS~

IF ~  Global("ohn_amnish","oh6300",0)
Global("ohn_rws_lann_dead","oh6300",1)
!Detect([ENEMY])
~ THEN BEGIN 0 // from:
  SAY #93169 /* ~You did well, stranger. The enclave was licensed to trade goods, not slaves. Take whatever you can carry; the city of Athkatla will seize the rest of the property to pay the Thayans' fines.~ */
  IF ~~ THEN GOTO 1
  IF ~  Dead("ohnlanne")
~ THEN DO ~SetGlobal("ohn_amnish","oh6300",1)
ClearAllActions()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #93170 /* ~You look more than capable of handling that last Red Wizard. We must go inform the captain what's happened here.~ */
  IF ~~ THEN DO ~SetGlobal("ohn_amnish","oh6300",1)
ClearAllActions()
~ EXIT
END
