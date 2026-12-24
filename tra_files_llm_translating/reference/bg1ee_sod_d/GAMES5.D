// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAMES5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAMES5~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #19330 /* ~Бросай кости, испытай судьбу. При выигрыше деньги удваиваются.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19331 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19333 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~~ THEN REPLY #19342 /* ~Нет, спасибо.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19335 /* ~Выигрыш! Твои деньги удваиваются! Я забираю у тебя 1 золотой и отдаю 2.~ */
  IF ~~ THEN DO ~GiveGoldForce(2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19336 /* ~Выигрыш! Твои деньги удваиваются! Я забираю у тебя 2 золотых и отдаю 4.~ */
  IF ~~ THEN DO ~GiveGoldForce(4)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 5.0 5.1
  SAY #19337 /* ~Леди отвернулась от тебя, и ты проигрываешь! Жаль. Дальше!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 5.2
  SAY #19343 /* ~Отойди. Ты мешаешь тем, кто готов делать ставки.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #19444 /* ~Бросай кости, испытай судьбу. При выигрыше деньги удваиваются.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19445 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 3
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19446 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 3
  IF ~~ THEN REPLY #19447 /* ~Нет, спасибо.~ */ GOTO 4
END
