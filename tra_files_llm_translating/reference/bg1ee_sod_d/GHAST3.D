// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GHAST3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GHAST3~

IF ~~ THEN BEGIN 0 // from:
  SAY #8693 /* ~ХС-С-С... Кто-о с-смеет?..~ */
  IF ~~ THEN REPLY #8699 /* ~Хм, приветствую, мой... умерший друг. Я здесь, чтобы вернуть тебе кое-что, украденное из твоей усыпальницы. Пожалуйста, возьми это и снова упокойся с миром.~ */ GOTO 2
  IF ~~ THEN REPLY #8700 /* ~Ты ПРЕКРАТИШЬ преследовать того беднягу, который по незнанию украл это у тебя! Если же нет, я УНИЧТОЖУ тебя! Вот твоя проклятая безделушка!~ */ GOTO 1
  IF ~~ THEN REPLY #8701 /* ~Прошу прощения, что пришлось потревожить твой покой. Я уже ухожу.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #8695 /* ~Грязный... кусок мяса! УМРИ, тупица!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #8696 /* ~Не уходи... Останься и У-У-УПОКОЙСЯ!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8697 /* ~Взять... это? Нет... я... не возьму...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8698 /* ~Я... заберу МЯСО тупицы! НИЧТОЖ-Ж-ЖНУЮ ЖИЗ-З-ЗНЬ!~ */
  IF ~~ THEN EXIT
END
