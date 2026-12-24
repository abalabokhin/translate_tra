// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ZARGAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ZARGAL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18387 /* ~Твоя сдаваться или твоя умирать. Твоя делать выбор, и делать его быстро! Заргал не любить ждать тех, кто долго думать.~ */
  IF ~~ THEN REPLY #18389 /* ~Время умирать, мерзкий членогоблин.~ */ GOTO 1
  IF ~~ THEN REPLY #18390 /* ~Уже сдаюсь. Перестань тыкать в меня мечом, так будет лучше. Чего именно ты от меня хочешь?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #18391 /* ~Твоя говорить глупо, жите<SONDAUGHTER> города. Твоя умирать в криках. ЗАРГАЛ ЗДЕСЬ САМЫЙ СИЛЬНЫЙ!~ */
  IF ~~ THEN DO ~ActionOverride("GELTIK",Enemy())
ActionOverride("MALKAX",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18392 /* ~Заргал хотеть все твои деньги. Отдать Заргалу деньги, и Заргал оставить тебе жизнь.~ */
  IF ~~ THEN REPLY #18393 /* ~Ты, наверное, шутишь. Мои деньги очень нужны мне. Если бы мне пришлось отдавать их каждому вонючему хобгоблину, встретившемуся на пути... мне не удалось бы ничего достигнуть в жизни, верно?~ */ GOTO 1
  IF ~~ THEN REPLY #18394 /* ~Вот! Забирай. Все до последней монеты.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #18395 /* ~Твоя сделать умное решение. Моя оставить тебе жизнь.~ */
  IF ~~ THEN DO ~TakePartyGold(100000)
ActionOverride("GELTIK",EscapeArea())
ActionOverride("MALKAX",EscapeArea())
EscapeArea()
~ EXIT
END
