// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDURE6A.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDURE6A~

IF ~  Global("BD_URE6","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #69895 /* ~Ты спас нас! Благодарю, благодарю тебя! У нас нет ничего ценного, но пожалуйста, прими это в знак нашей благодарности.~ */
  IF ~~ THEN DO ~GiveGoldForce(112)
ReputationInc(1)
SetGlobal("BD_URE6","GLOBAL",4)
~ EXIT
END
