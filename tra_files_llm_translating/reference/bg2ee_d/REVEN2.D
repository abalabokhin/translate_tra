// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REVEN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REVEN2~

IF ~PartyHasItem("DAGG03")
Global("TalkedToRevenant","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #8702 /* ~Oh, to taste the airs of home... It has been a long time since I have passed this way.~ [KELDOR85] */
  IF ~~ THEN DO ~SetGlobal("TalkedToRevenant","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~PartyHasItem("DAGG03")
Global("TalkedToRevenant","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #8703 /* ~Reti~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToRevenant","GLOBAL",2)
~ EXIT
END

IF ~!PartyHasItem("DAGG03")
~ THEN BEGIN 2 // from:
  SAY #8704 /* ~Reti~ */
  IF ~~ THEN EXIT
END
