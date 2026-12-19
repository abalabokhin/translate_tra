// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DWKNGHT.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DWKNGHT~

IF ~  Global("Spirits_Freed","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #27541 /* ~My honor is restored. Farewell... heroes.~ */
  IF ~~ THEN DO ~SetGlobal("Spirits_Freed","GLOBAL",1)
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END

IF ~  Global("Spirits_Freed","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #27542 /* ~At last I may rest. Remember me...~ */
  IF ~~ THEN DO ~SetGlobal("Spirits_Freed","GLOBAL",2)
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END

IF ~  Global("Spirits_Freed","GLOBAL",2)
~ THEN BEGIN 2 // from:
  SAY #27543 /* ~May Helm watch over you. Farewell...~ */
  IF ~~ THEN DO ~SetGlobal("Spirits_Freed","GLOBAL",3)
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END

IF ~  Global("Spirits_Freed","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #27544 /* ~My brothers know peace. Now, I too shall join them. Go forth, heroes. The way is now open to you. And may your deeds bring honor and peace to the one who has penned this tragedy with his own blood. Farewell...~ */
  IF ~~ THEN DO ~SetGlobal("Spirits_Freed","GLOBAL",4)
SetGlobal("Master_Quest","GLOBAL",3)
AddXP2DA("Level_12_Hard")
StartCutSceneMode()
StartCutScene("csGBrdEx")
~ EXIT
END
