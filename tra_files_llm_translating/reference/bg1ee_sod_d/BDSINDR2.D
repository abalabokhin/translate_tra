// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSINDR2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSINDR2~

IF ~  RandomNum(4,1)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
See("bdulori")
~ THEN BEGIN 0 // from:
  SAY #49136 /* ~Берегись!~ */
  IF ~~ THEN DO ~FaceObject("bdulori")
~ EXIT
END

IF ~  RandomNum(4,2)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
See("bdulori")
~ THEN BEGIN 1 // from:
  SAY #49137 /* ~Следите за когтями, следите за когтями!~ */
  IF ~~ THEN DO ~FaceObject("bdulori")
~ EXIT
END

IF ~  RandomNum(4,3)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
See("bdulori")
~ THEN BEGIN 2 // from:
  SAY #49139 /* ~Назад! Всем назад!~ */
  IF ~~ THEN DO ~FaceObject("bdulori")
~ EXIT
END

IF ~  RandomNum(4,4)
Global("bd_troll_wrangled","bd4000",0)
!Dead("bdulori")
See("bdulori")
~ THEN BEGIN 3 // from:
  SAY #49140 /* ~Будьте осторожны!~ */
  IF ~~ THEN DO ~FaceObject("bdulori")
~ EXIT
END

IF ~  RandomNum(15,1)
~ THEN BEGIN 4 // from:
  SAY #63177 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 5 // from:
  SAY #63178 /* ~Я не узнаю тебя. Ты, должно быть, новенький.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 6 // from:
  SAY #63179 /* ~Мы встречались? Твоё лицо кажется знакомым.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 7 // from:
  SAY #63180 /* ~Враги Сияющей Леди будут разбиты у врат Драконьего Копья!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 8 // from:
  SAY #63181 /* ~Я первый раз иду в бой, но боги защитят меня. Каэлар обещала это!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 9 // from:
  SAY #63182 /* ~Каэлар вдохновляет меня. Я могу слушать её десять дней подряд. Даже дольше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 10 // from:
  SAY #63183 /* ~Наша победа неизбежна. Наше дело правое и Сияющая Леди на нашей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 11 // from:
  SAY #63184 /* ~Мы встанем здесь. Замок Драконьего Копья наш!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 12 // from:
  SAY #63185 /* ~Эти тролли пригодятся. Эти идиоты снаружи понять не успеют, что их зашибло.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 13 // from:
  SAY #63186 /* ~Доброго дня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 14 // from:
  SAY #63187 /* ~Слава Каэлар! Победу Сияющей Леди!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 15 // from:
  SAY #63188 /* ~Нет времени болтать, много дел. Иди за светом Каэлар!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 16 // from:
  SAY #63189 /* ~Чем я могу вам помочь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 17 // from:
  SAY #63190 /* ~Атака может начаться в любой момент. Держите оружие под рукой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 18 // from:
  SAY #63191 /* ~Офицер по морали Денелд знает, как вдохновить людей. Его речи - лучшая часть моего дня.~ */
  IF ~~ THEN EXIT
END
