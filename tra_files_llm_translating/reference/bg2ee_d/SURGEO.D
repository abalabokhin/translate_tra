// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SURGEO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SURGEO~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #824 /* ~Guard Captain~ */
  IF ~~ THEN GOTO 2
END

IF ~False()
~ THEN BEGIN 1 // from:
  SAY #825 /* ~Waukeen's Temple~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #826 /* ~Guard Captain~ */
  IF ~HPPercentLT(MostDamagedOf(),100)
~ THEN REPLY #830 /* ~Never shout for help~ */ GOTO 4
  IF ~~ THEN REPLY #831 /* ~Shout for help at three-quarter Hit Points~ */ GOTO 3
  IF ~Global("SurgeonStory","GLOBAL",0)
~ THEN REPLY #832 /* ~Shout for help at half Hit Points~ */ DO ~SetGlobal("SurgeonStory","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #827 /* ~Ruffian Captain~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 5.0
  SAY #828 /* ~Ruffian Captain~ */
  IF ~~ THEN DO ~ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #829 /* ~Blade Barrier~ */
  IF ~~ THEN DO ~GiveItem("POTN34",LastTalkedToBy)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
Wait(1)
ForceSpell(MostDamagedOf(),CLERIC_CURE_LIGHT_WOUNDS)
EscapeArea()
~ GOTO 4
END
