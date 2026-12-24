// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB5~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31128 /* ~Чтобы надеть предмет, нужно поместить его в одну из соответствующих ячеек вокруг фигуры персонажа на экране снаряжения. Закончив экипировку, надо выбрать оружие, которое будет использоваться, нажав на ячейку быстрого оружия в нижней части игрового экрана. Вокруг активного оружия появится зеленый прямоугольник, оранжевый прямоугольник означает переход в режим боя.~ */
  IF ~~ THEN EXIT
END
