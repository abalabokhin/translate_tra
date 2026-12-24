// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNATHBA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNATHBA~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66623 /* ~Извини за последнюю порцию выпивки, похоже, моё заклинание не сработало.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66624 /* ~Я больше не подаю стеклянные кружки клиентам, с тех пор как... ну, просто больше не подаю.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66625 /* ~Я могу приготовить двухчасовое рагу для тебя за половину этого времени, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66626 /* ~Каков был ваш заказ?~ */
  IF ~~ THEN EXIT
END
