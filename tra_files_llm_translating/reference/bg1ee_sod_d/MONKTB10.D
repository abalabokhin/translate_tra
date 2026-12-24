// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB10~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31122 /* ~Волшебники, священники, друиды и барды могут читать заклинания. Нужно нажать на кнопку «Чтение заклинаний», выбрать нужное, а затем нажать на цель. Также можно настроить быстрые заклинания, нажав на ячейку быстрого заклинания и удерживая ее. Появится список всех запомненных заклинаний. Если список пуст, значит, у персонажа нет запомненных заклинаний или он еще не поднялся до определенного уровня. Чтобы прочитать быстрое заклинание, необходимо нажать на нужное быстрое заклинание, а затем выбрать цель.~ */
  IF ~~ THEN EXIT
END
