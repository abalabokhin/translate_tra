// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BOYBE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BOYBE2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8198 /* ~Ай! Не пугай меня так больше! Я ничего не брал! Честно! Я просто проверял, всё ли в порядке в доме, вот и всё. Кто-то же должен следить за этим местом, ведь я УВЕРЕН, что они вернутся. Грейкарты отправились к кому-то в гости во Врата Балдура и уже должны были вернуться обратно. Я буду ждать их здесь, пока они не приедут.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8200 /* ~Отличный дом, правда? Мой приятель, Дасон Грейкарт, говорит, что его папа торговец и зарабатывает неплохие деньги. Хотя сейчас уже не так много, я думаю. Особенно, если он вскоре не вернется домой. Здесь его ждут клиенты. Я останусь тут и помогу ему выгрузить товар, как я всегда делаю.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8201 /* ~В этом доме где-то должны быть спрятаны немалые деньги. Обыщи здесь всё, я уверен, ты что-нибудь найдешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8948 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END
