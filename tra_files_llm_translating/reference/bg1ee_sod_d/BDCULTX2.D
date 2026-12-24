// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCULTX2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCULTX2~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #64583 /* ~Кто ты? Впрочем, не важно. Я просто хочу выбраться отсюда.~ */
  IF ~~ THEN REPLY #64584 /* ~Кто ТЫ?~ */ GOTO 1
  IF ~~ THEN REPLY #64585 /* ~Почему, что здесь происходит?~ */ GOTO 1
  IF ~~ THEN REPLY #64586 /* ~Ты не уйдешь. Готовься к смерти.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64587 /* ~Я верю в Безумного Бога, но... я... я больше не могу здесь служить. Странные вещи происходят... голоса в темноте... и верховная жрица заперлась в ритуальной комнате несколько дней назад!~ */
  IF ~~ THEN REPLY #64588 /* ~Я не могу позволить слуге Цирика остаться так. Твоё зло умрёт здесь.~ */ GOTO 2
  IF ~  OR(2)
Class(Player1,PALADIN_ALL)
Class(Player1,CLERIC_ALL)
Alignment(Player1,MASK_GOOD)
~ THEN REPLY #64589 /* ~Склонись и покайся, злодейка! Пусть Бог Добра услышит твои молитвы и раскроет тебе правду!~ */ GOTO 2
  IF ~~ THEN REPLY #64590 /* ~Тогда я буду осторожнее. Прощай.~ */ GOTO 3
  IF ~~ THEN REPLY #64591 /* ~Тогда иди.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1
  SAY #64592 /* ~Прочь с моей дороги!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2 1.3
  SAY #64593 /* ~Мне надо идти.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
~ EXIT
END
