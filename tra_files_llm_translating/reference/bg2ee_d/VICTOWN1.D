// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICTOWN1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICTOWN1~

IF ~~ THEN BEGIN 0 // from:
  SAY #29404 /* ~Burn it!~ [VICTO101] */
  IF ~~ THEN EXTERN ~VICTOWN4~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29429 /* ~Run for it!~ [VICTO103] */
  IF ~~ THEN DO ~SetGlobal("ViconiaFight","AR1000",1)
SetGlobal("ViconiaFree","AR1000",2)
ActionOverride("Viconia",ForceSpell(Myself,CLERIC_FLAME_BLADE))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #29434 /* ~Justice be done!~ [VICTO102] */
  IF ~~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~VICONI~ 11
  IF ~  Allegiance("viconia",ENEMY)
~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXIT
  IF ~  Allegiance("viconia",ENEMY)
IfValidForPartyDialogue("Keldorn")
~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~KELDORJ~ 179
  IF ~  Allegiance("viconia",ENEMY)
IfValidForPartyDialogue("Aerie")
~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~AERIEJ~ 113
  IF ~  Allegiance("viconia",ENEMY)
IfValidForPartyDialogue("Minsc")
~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~MINSCJ~ 146
  IF ~  Allegiance("viconia",ENEMY)
IfValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("ViconiaDeath","AR1000",1)
~ EXTERN ~JAHEIRAJ~ 430
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #29458 /* ~This drow is just like all the rest, I reckon... if we don't burn her now, she'll murder any one of us soon enough!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #29477 /* ~Praise the righteous!~ */
  IF ~~ THEN EXTERN ~VICTOWN4~ 3
END
