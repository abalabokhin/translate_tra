// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL01.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL01~

IF ~  RandomNum(12,1)
~ THEN BEGIN 0 // from:
  SAY #62645 /* ~Привет и рад встрече, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,2)
~ THEN BEGIN 1 // from:
  SAY #62646 /* ~Армия Каэлар растёт с каждым днем. Давно пора выступить Кулаку.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,3)
~ THEN BEGIN 2 // from:
  SAY #62647 /* ~Не доставляй неприятностей. Мы следим за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,4)
~ THEN BEGIN 3 // from:
  SAY #62648 /* ~Беженцы всё прибывают через ворота. Отправляйте нищих назад, я говорю.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,5)
~ THEN BEGIN 4 // from:
  SAY #62649 /* ~Я никак не могу запомнить, как надо: «правой, левой, правой, левой» или «левой, правой, левой, правой».~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,6)
~ THEN BEGIN 5 // from:
  SAY #62650 /* ~Капитан Корвин когда-нибудь будет командовать всеми нами. У неё есть голова на плечах.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,7)
~ THEN BEGIN 6 // from:
  SAY #62651 /* ~Все эти беженцы сковывают силы Кулака. Надо поддерживать безопасность, но даже пройти с места на место сейчас непросто.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,8)
~ THEN BEGIN 7 // from:
  SAY #62652 /* ~Мы будем защищать город. Если разношёрстный Освободительный поход Каэлар зайдёт так далеко, они увидят, что Врата Балдура готовы противостоять им.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,9)
~ THEN BEGIN 8 // from:
  SAY #62653 /* ~От физиономии Бенса Дункана можно воду заморозить, но он хороший офицер. Герцог Сильвершилд полностью ему доверяет.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,10)
~ THEN BEGIN 9 // from:
  SAY #62654 /* ~Хотел бы я поглядеть, как ты побил Саревока! Должно быть, это была невероятная битва.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,11)
~ THEN BEGIN 10 // from:
  SAY #62655 /* ~После смены я направлюсь прямо в «Эльфийскую песню». Лучшее рубиновое вино в городе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,12)
~ THEN BEGIN 11 // from:
  SAY #62656 /* ~Меня ждут мои обязанности. Извините.~ */
  IF ~~ THEN EXIT
END
