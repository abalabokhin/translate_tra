// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BORDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BORDA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18292 /* ~Ну надо же. Не думаю, что раньше видел подобный наряд на ком-нибудь из искателей приключений. Хм, хотя по нему не скажешь, что у тебя со снаряжением всё в порядке. Что ж, тебе очень повезло, я могу решить все твои проблемы. У меня огромный выбор зелий и свитков, все по низкой цене. Прямо сейчас я могу продать тебе зелье улучшенного лечения за 25 золотых, свиток защиты от окаменения за 25 золотых или свиток защиты от магии за 100 золотых. Итак, что скажешь?~ */
  IF ~~ THEN REPLY #18298 /* ~Извини, но сейчас я не нуждаюсь в пополнении запасов.~ */ GOTO 1
  IF ~  PartyGoldGT(24)
~ THEN REPLY #18299 /* ~Как насчет зелья улучшенного лечения?~ */ GOTO 2
  IF ~  PartyGoldGT(24)
~ THEN REPLY #18302 /* ~Свиток защиты от окаменения, звучит неплохо.~ */ GOTO 3
  IF ~  PartyGoldGT(99)
~ THEN REPLY #18303 /* ~Защита от магии! Ни слова больше, я хочу это.~ */ GOTO 4
  IF ~~ THEN REPLY #18304 /* ~Не думаю, что мне действительно нужно что-то у тебя покупать. Отдавай свои драгоценные зелья и свитки, или я заберу их силой.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18306 /* ~Ты даже не знаешь, что теряешь.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18308 /* ~Это зелье может спасти тебе жизнь, поверь мне.~ */
  IF ~~ THEN DO ~GiveItem("POTN25",LastTalkedToBy)
TakePartyGold(25)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18310 /* ~Отличная защита против василисков. Еще увидимся.~ */
  IF ~~ THEN DO ~GiveItem("SCRL16",LastTalkedToBy)
TakePartyGold(25)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #18311 /* ~Этот свиток — что надо. Если когда-нибудь будешь сражаться с теми, кто использует магию, просто прочти его, и у тебя не возникнет с ними никаких проблем.~ */
  IF ~~ THEN DO ~GiveItem("SCRL10",LastTalkedToBy)
TakePartyGold(100)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #18313 /* ~Вот это кровожадность! Ты, <GIRLBOY>, явно не утруждаешь себя раздумьями. Ладно, позволь объяснить еще раз: я дешево продаю магические предметы. А это значит, что я легко могу их использовать. Следовательно, я не тот парень, с кем тебе стоило бы связываться.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
