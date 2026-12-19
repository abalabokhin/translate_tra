// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STGUARD1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STGUARD1~

IF ~Global("ShadowWork","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21324 /* ~Move on, you. This here be no place to concern ye.~ */
  IF ~~ THEN EXIT
END

IF ~Global("WorkingForBodhi","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #21325 /* ~Ye've made quite th' mistake, showin' yer face around here!~ */
  IF ~~ THEN DO ~CreateCreature("DASSIN",[667.1583],0)
CreateCreature("DASSIN",[759.1206],0)
CreateCreature("DASSIN",[500.1246],0)
CreateCreature("DASSIN",[1435.1156],0)
CreateCreature("DASSIN",[1127.1457],0)
SetGlobal("StGuardAttack","AR0300",1)~ EXIT
END

IF ~Global("ShadowWork","GLOBAL",1)
Global("HQEntry","GLOBAL",0)
Global("GuardsSpeaksOnce","GLOBAL",0)~ THEN BEGIN 2 // from:
  SAY #21326 /* ~Aye now. You there! You a friend of Gaelan's? Me boss says ye're welcome to enter, if ye likes.~ */
  IF ~~ THEN DO ~SetGlobal("HQEntry","GLOBAL",1)
Unlock("DOOR0305")
Unlock("DOOR0306")
~ EXIT
END

IF ~Global("ShadowWork","GLOBAL",1)
Global("HQEntry","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #21327 /* ~Ye're welcome to enter th' guild, as ye wishes. Go on in.~ */
  IF ~~ THEN EXIT
END
