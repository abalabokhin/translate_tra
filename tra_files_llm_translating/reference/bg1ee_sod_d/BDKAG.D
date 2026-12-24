// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAG~

IF ~~ THEN BEGIN 0 // from:
  SAY #54964 /* ~Бери всё, что можно! Когда наши сумки заполнятся, Сетил снова телепортирует нас отсюда.~ */
  IF ~~ THEN EXTERN ~BDYASHNA~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54970 /* ~Нет, мы священники Латандера. Мы тут самосовершенствуемся и защищаем всех от гордыни. КОНЕЧНО, мы грабители! Этот магазин уже много дней ведёт бойкую торговлю. Халбаззер, должно быть, прячет тут целое состояние в золоте.~ */
  IF ~~ THEN EXTERN ~BDYASHNA~ 2
END
