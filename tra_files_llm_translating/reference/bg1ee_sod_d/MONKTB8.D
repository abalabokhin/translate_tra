// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB8~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31131 /* ~Чтобы не упустить какую-либо важную информацию, многие подробности будут автоматически заноситься в дневник. Для просмотра дневника нужно нажать на значок с изображением пера в левой части игрового экрана. Записи разнесены по главам, информация о каждом событии будет содержаться в той главе, в которой оно произошло.~ */
  IF ~~ THEN EXIT
END
