// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GAMES3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GAMES3~

IF ~  RandomNum(38,1)
~ THEN BEGIN 0 // from:
  SAY #19305 /* ~Эта игра представляет собой простейшую рулетку. Ты выбираешь номер и полагаешься на судьбу. Каждый золотой может принести тебе тридцать шесть в случае выигрыша.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19306 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 1
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19308 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 2
  IF ~  PartyGoldGT(4)
~ THEN REPLY #19310 /* ~Ставлю 5 золотых.~ */ DO ~TakePartyGold(5)
~ GOTO 3
  IF ~  PartyGoldGT(9)
~ THEN REPLY #19312 /* ~Ставлю 10 золотых.~ */ DO ~TakePartyGold(10)
~ GOTO 4
  IF ~~ THEN REPLY #19339 /* ~Нет, спасибо.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19314 /* ~Твоя ставка выигрывает! Я забираю у тебя 1 золотой и даю взамен 36!~ */
  IF ~~ THEN DO ~GiveGoldForce(36)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19315 /* ~Твоя ставка выигрывает! Я забираю у тебя 2 золотых и даю взамен 72!~ */
  IF ~~ THEN DO ~GiveGoldForce(72)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19316 /* ~Твоя ставка выигрывает! Я забираю у тебя 5 золотых и даю взамен 180!~ */
  IF ~~ THEN DO ~GiveGoldForce(180)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #19317 /* ~Твоя ставка выигрывает! Я забираю у тебя 10 золотых и даю взамен 360!~ */
  IF ~~ THEN DO ~GiveGoldForce(360)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 7.0 7.1 7.2 7.3
  SAY #19318 /* ~Ох, мне очень жаль. Дальше!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.4 7.4
  SAY #19338 /* ~Тогда отойди. Это место для тех, кто хочет играть.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 7 // from:
  SAY #19408 /* ~Эта игра представляет собой простейшую рулетку. Ты выбираешь номер и полагаешься на судьбу. Каждый золотой может принести тебе тридцать шесть в случае выигрыша.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #19307 /* ~Ставлю 1 золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 5
  IF ~  PartyGoldGT(1)
~ THEN REPLY #19309 /* ~Ставлю 2 золотых.~ */ DO ~TakePartyGold(2)
~ GOTO 5
  IF ~  PartyGoldGT(4)
~ THEN REPLY #19311 /* ~Ставлю 5 золотых.~ */ DO ~TakePartyGold(5)
~ GOTO 5
  IF ~  PartyGoldGT(9)
~ THEN REPLY #19313 /* ~Ставлю 10 золотых.~ */ DO ~TakePartyGold(10)
~ GOTO 5
  IF ~~ THEN REPLY #19440 /* ~Нет, спасибо.~ */ GOTO 6
END
