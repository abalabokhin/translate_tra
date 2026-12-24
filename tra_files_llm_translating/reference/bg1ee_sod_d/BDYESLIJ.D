// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDYESLIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDYESLIJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #57714 /* ~Спрячь кошелёк, Кагайн. Ты ставишь против успеха своей же собственной группы, дурак! Что это за мысли? Я сказал это, вообще не подумав. Давай сделаем то, зачем мы сюда пришли, или пойдем куда-нибудь ещё.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 43
END
