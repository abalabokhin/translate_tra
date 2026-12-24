// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUBB1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUBB1~

IF ~  Global("bd_bridge_plot","bd2000",2)
~ THEN BEGIN 0 // from:
  SAY #37036 /* ~Эй ты! Отойди от моста. Никто, кроме последователей света не пройдет!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridge_plot","bd2000",3)
~ EXTERN ~BDCRUBB2~ 0
END
