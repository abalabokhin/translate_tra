// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB6~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31129 /* ~Враждебные существа обозначаются красным кругом внизу. Нажав на этот круг, персонаж будет атаковать данное существо. Можно переключаться с одного оружия на другое с помощью значков быстрого оружия. Текущее оружие выделяется зеленым. Чтобы лишить врага сознания, нужно атаковать его кулаками (пустая ячейка). Если в группе есть персонаж с магическими способностями, можно попробовать прочитать заклинание при помощи соответствующих значков.~ */
  IF ~~ THEN EXIT
END
