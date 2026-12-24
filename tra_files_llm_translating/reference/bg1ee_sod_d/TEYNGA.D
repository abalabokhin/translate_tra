// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TEYNGA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TEYNGA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18444 /* ~Стой, где стоишь! Бросай оружие и делай, что говорят, тогда не пострадаешь. Будешь сопротивляться, умрешь. Довольно простой выбор для тебя.~ */
  IF ~~ THEN REPLY #18448 /* ~Что вам от меня нужно, и кто вы такие?~ */ GOTO 2
  IF ~~ THEN REPLY #18450 /* ~Я никому не сдаюсь. Защищайся!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #18451 /* ~Глупо, ГЛУПО! Сейчас ты умрешь!~ */
  IF ~~ THEN DO ~ActionOverride("JEMBY",Enemy())
ActionOverride("ZEKAR",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #18452 /* ~Меня зовут Тейнган, а это моя девушка Джемби. Того урода зовут Зекар. Нам нужны твои деньги. Давай сюда все свои монеты, и тогда не пострадаешь. А прежде, чем сделать что-нибудь опрометчивое, хорошенько подумай. Уверен, твоя жизнь стоит больше, чем то золото, которое у тебя с собой.~ */
  IF ~~ THEN REPLY #18453 /* ~Жадные бандиты! Вы испоганили все здешние дороги своей вонью. Защищайтесь!~ */ GOTO 1
  IF ~~ THEN REPLY #18455 /* ~Вот мои деньги. Теперь я могу идти?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #18457 /* ~Разумный выбор. Рад, что у тебя еще остались мозги. А теперь, убирайся.~ */
  IF ~~ THEN DO ~TakePartyGold(300000)
ActionOverride("JEMBY",EscapeArea())
ActionOverride("ZEKAR",EscapeArea())
EscapeArea()
~ EXIT
END
