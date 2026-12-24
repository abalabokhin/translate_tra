// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCORANJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCORANJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #59591 /* ~А апартаменты входят в цену? Нет ничего лучше, чем хороший бартер.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END
