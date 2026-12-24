// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST00.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST00~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #55673 /* ~Чего ты ждешь? Найди Корлаз и разберись с ней. Великие Герцоги хотят видеть её мертвой или в тюрьме, так или иначе.~ */
  IF ~~ THEN EXIT
END
