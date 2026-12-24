// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDJAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDJAR~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #58076 /* ~Кувшин призрака разбивается на миллион кусочков.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD350_JAR","GLOBAL",1)
ActionOverride(LastTalkedToBy,DestroyItem("bdjar"))
~ EXIT
END
