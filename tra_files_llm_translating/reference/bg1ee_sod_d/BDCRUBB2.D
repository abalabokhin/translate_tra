// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUBB2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUBB2~

IF ~  Global("bd_bridge_plot","bd2000",2)
~ THEN BEGIN 0 // from:
  SAY #37037 /* ~На нас напали! Взорвать бочки, сейчас же!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",3)
~ EXTERN ~BDCRUBBM~ 0
END
