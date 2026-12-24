// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTU 8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTU 8~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17624 /* ~Чтобы не упустить какую-либо важную информацию, многие подробности будут автоматически заноситься в дневник. Для просмотра дневника нужно щелкнуть левой кнопкой мыши по значку с изображением пера в левой части игрового экрана. Записи разнесены по главам, информация о каждом событии будет содержаться в той главе, в которой оно произошло.~ */
  IF ~~ THEN EXIT
END
