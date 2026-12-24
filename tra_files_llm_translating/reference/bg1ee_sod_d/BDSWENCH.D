// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSWENCH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSWENCH~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66615 /* ~Поговори с кем-то еще о выпивке. Я сервирую столы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66616 /* ~Вы заказали Проросший Эль? Извините, не тот человек.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66617 /* ~Либо садись, либо убирайся с моего пути.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66618 /* ~Запихнула еще один стол для беженцев... Женщина не может заработать ни одной монеты в этом проклятом городе.~ */
  IF ~~ THEN EXIT
END
