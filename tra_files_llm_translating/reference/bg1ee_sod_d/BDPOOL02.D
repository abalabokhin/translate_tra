// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL02.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL02~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62657 /* ~Дайте мне знать, если я смогу вам что-нибудь принести, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62658 /* ~Простыни в вашей комнате - настоящий сембийский шелк. Хотел бы я спать в такой роскоши.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62659 /* ~Холодная вода и уксус могут вывести пятна крови с любой ткани. Надеюсь, что могут.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62660 /* ~Беженцы ищут жильё в Герцогском дворце? Какая наглость!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62661 /* ~Завозить мазтиканский шоколад стало трудно. Боюсь, сегодня вечером вам не поднесут вафлю на подушечке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62662 /* ~Почему маги не сделают веник, который сам подметает? Вот что я бы сделал на их месте в первую очередь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62663 /* ~Так много людей присоединяются к этому Освободительному походу. Глупцы! - говорю я.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62664 /* ~Я бы никогда не сказал это ему в лицо, но дочь герцога Сильвершилда создает грязь, куда бы она ни пошла. Крошки! Везде крошки!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62665 /* ~Вам что-нибудь нужно? Я здесь прислуживаю, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62666 /* ~Так много дел, так много дел. Герцоги принимают благородных купцов из Тетира, а у нас в подвале не хватает танаглута.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62667 /* ~Теперь солдаты Пламенного Кулака топчут тут днем и ночью, да рассуждают о разрушительности Освободительного похода. А кто должен убирать разрушения за ними? Я, вот кто.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62668 /* ~Ужин для вас на вечер, милорд. Холодный фазан и чёрный хлеб.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62669 /* ~Острый нож может стать вашим лучшим другом и на кухне, и в дороге.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62670 /* ~Мне всю ночь снилось, что я чищу картошку. Всю ночь! Надо что-то менять. Может, почистить морковку?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62671 /* ~Приветствую, милорд. Желаю вам приятного дня.~ */
  IF ~~ THEN EXIT
END
