// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRALRT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRALRT~

IF ~  Global("bd_mdd905b_alert","bd5100",2)
~ THEN BEGIN 0 // from:
  SAY #65450 /* ~Там! Это <PRO_RACE>, который вызывает проблемы. Взять его!~ */
  IF ~~ THEN DO ~SetGlobal("bd_mdd905b_alert","bd5100",3)
SetGlobal("bd_ugr_hostile","global",1)
~ EXIT
END
