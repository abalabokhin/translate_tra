// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUFPAL2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUFPAL2~

IF ~Global("PitFight","AR0406",0)
~ THEN BEGIN 0 // from:
  SAY #16404 /* ~I don't like the bleedin' look of ye either. Think mighty highly o' yerself, does ye?~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Amalas")
~ THEN BEGIN 1 // from:
  SAY #16405 /* ~You killed Amalas! What am I gonna tell my mom?~ */
  IF ~~ THEN DO ~SetGlobal("PitFight","AR0406",3)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16407 /* ~You knows it, Amalas! You knows it!~ */
  IF ~~ THEN EXIT
  IF ~IsValidForPartyDialog("Minsc")
~ THEN EXTERN ~MINSCJ~ 83
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Anomen")
~ THEN EXTERN ~ANOMENJ~ 169
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16409 /* ~Oh, you is askin' fer it now, you is! Ha ha!~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~RUFFIAN~ 7
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 47
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 330
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16412 /* ~You knows it, Amalas! A coward, <HESHE> is!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #16415 /* ~Yeah! Ye're th' best, Amalas!~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Jaheira")
~ THEN EXTERN ~RUFFIAN~ 7
  IF ~IsValidForPartyDialog("Aerie")
~ THEN EXTERN ~AERIEJ~ 47
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 330
END
