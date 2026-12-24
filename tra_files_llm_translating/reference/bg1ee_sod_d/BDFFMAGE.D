// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFMAGE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFMAGE~

IF ~  Global("bd_plot","global",485)
~ THEN BEGIN 0 // from:
  SAY #65613 /* ~Я чувствую мощную магию изменения с оттенком зла. А также магию иллюзий. Нам лучше быть осторожными, когда мы проникнем в это хранилище.~ */
  IF ~~ THEN DO ~SetGlobal("bd_illusion_magic_response","GLOBAL",1)
~ EXTERN ~BDBENCE~ 105
END
