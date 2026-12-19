// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BDOCK1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BDOCK1~

IF ~~ THEN BEGIN 0 // from:
  SAY #26316 /* ~Gurgh be sick! Sick! He must slow, master!~ [BDOCX101] */
  IF ~~ THEN EXTERN ~BMERCH1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #26320 /* ~Yes, we no work for you if you so mean!~ */
  IF ~~ THEN EXTERN ~BMERCH1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #26325 /* ~We stop you! RRRAAARRRGGH!~ */
  IF ~!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("BdockFight","GLOBAL",1)
~ EXIT
  IF ~IsValidForPartyDialog("Valygar")~ THEN DO ~SetGlobal("BdockFight","GLOBAL",1)
~ EXTERN ~VALYGARJ~ 46
  IF ~!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("BdockFight","GLOBAL",1)
~ EXTERN ~KORGANJ~ 74
END

IF ~~ THEN BEGIN 3 // from:
  SAY #37828 /* ~We... we go now. We no work for fat human. Gurgh be sick... me go get him better now.~ */
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Korgan")~ THEN DO ~ActionOverride("bdock2",EscapeArea())
EscapeArea()
~ EXIT
  IF ~IsValidForPartyDialog("Jan")~ THEN DO ~ActionOverride("bdock2",EscapeArea())
EscapeArea()~ EXTERN ~JANJ~ 104
  IF ~!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Korgan")~ THEN DO ~ActionOverride("bdock2",EscapeArea())
EscapeArea()~ EXTERN ~KORGANJ~ 75
END

IF ~Dead("bmerch1")~ THEN BEGIN 4 // from:
  SAY #57532 /* ~Urrr... you... you <PRO_RACE> no attack?~ */
  IF ~~ THEN EXTERN ~BDOCK2~ 3
END
