// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAMES4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAMES4~

IF ~  RandomNum(24,1)
~ THEN BEGIN 0 // from:
  SAY #19319 /* ~Играй, испытай судьбу на большом колесе. Каждый золотой может принести тебе двадцать в случае выигрыша.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19320 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19322 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~  PartyGoldGT(4)
~ THEN REPLY #19324 /* ~Ставлю 5 золотых.~ */ DO ~TakePartyGold(5)
~ GOTO 3
  IF ~~ THEN REPLY #19340 /* ~Нет, спасибо.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19326 /* ~Леди улыбается тебе! Я забираю у тебя 1 золотой и отдаю 20!~ */
  IF ~~ THEN DO ~GiveGoldForce(20)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19327 /* ~Леди улыбается тебе! Я забираю у тебя 2 золотых и отдаю 40!~ */
  IF ~~ THEN DO ~GiveGoldForce(40)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19328 /* ~Леди улыбается тебе! Я забираю у тебя 5 золотых и отдаю 100!~ */
  IF ~~ THEN DO ~GiveGoldForce(100)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 6.0 6.1 6.2
  SAY #19329 /* ~Как жаль! Придется попробовать еще раз.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3 6.3
  SAY #19341 /* ~Тогда отойди.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #19442 /* ~Играй, испытай судьбу на большом колесе. Каждый золотой может принести тебе двадцать в случае выигрыша.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19321 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 4
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19323 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 4
  IF ~  PartyGoldGT(4)
~ THEN REPLY #19325 /* ~Ставлю 5 золотых.~ */ DO ~TakePartyGold(5)
~ GOTO 4
  IF ~~ THEN REPLY #19443 /* ~Нет, спасибо.~ */ GOTO 5
END
