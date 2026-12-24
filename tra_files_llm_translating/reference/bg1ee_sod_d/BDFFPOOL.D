// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFFPOOL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFFPOOL~

IF ~  RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #65775 /* ~Кто-то дорого заплатит за то, что здесь произошло.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #65776 /* ~Наступают плохие времена, попомни моё слово.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #65777 /* ~Я бы присоединился к походу на север, чтобы сражаться с освободителями, будь моя воля. Но приказ есть приказ.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
~ THEN BEGIN 3 // from:
  SAY #65778 /* ~С другой стороны, если освободители будут у Врат Балдура, значит беженцы уйдут в другое место.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #65779 /* ~Если дворец не защищает от Освободительного похода Каэлар, то что тогда защищает?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #65780 /* ~Совет слишком долго попустительствовал Каэлар. Освободительный поход надо остановить до того, как он достигнет наших стен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 6 // from:
  SAY #65781 /* ~Если у Эльтана получится захватить Каэлар, она пожалеет о том дне, когда её слуги пересекли Извилистую Реку.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,8)
~ THEN BEGIN 7 // from:
  SAY #65782 /* ~Пришло время Пламенному Кулаку погасить свет Сияющей Леди. И пришло давно, я считаю.~ */
  IF ~~ THEN EXIT
END
