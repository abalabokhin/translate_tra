// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPALTK1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPALTK1~

IF ~~ THEN BEGIN 0 // from:
  SAY #51747 /* ~Yip! We discovered! No time! No time! Avatar not focused! Crystal not ready!~ */
  IF ~!Dead("ppaltk2")~ THEN EXTERN ~PPALTK2~ 0
  IF ~Dead("ppaltk2")~ THEN EXTERN ~PPALT~ 1
END
