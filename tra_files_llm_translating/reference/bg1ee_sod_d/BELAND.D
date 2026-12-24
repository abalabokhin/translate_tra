// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BELAND.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BELAND~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  Global("BelandEntranceFee","GLOBAL",0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #2516 /* ~Добро пожаловать в Зал Чудес. Всего лишь за один золотой ты сможешь осмотреть самую удивительную коллекцию шедевров механики на всём Абейр-Ториле. Представленные здесь работы — поистине уникальное зрелище, а собранное золото идет на закупку материалов для новых творений.~ */
  IF ~~ THEN REPLY #2524 /* ~Боюсь, я не смогу заплатить требуемую сумму.~ */ GOTO 3
  IF ~~ THEN REPLY #2525 /* ~Я не собираюсь платить за вход в здание свободное для посещения!~ */ GOTO 8
  IF ~  PartyGoldGT(0)
~ THEN REPLY #2526 /* ~Смешная сумма за целый день развлечений.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~  Global("BelandEntranceFee","GLOBAL",0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #2517 /* ~Прекрасно, <BROTHERSISTER>. Проходи в Зал Чудес и, пожалуйста, не забывай о входной плате в один золотой. Эти средства идут на поддержку тех, кто, вдохновившись Гондом, создает все эти уникальные работы. Эта помощь требуется тем... чьи произведения не пользуются большим спросом.~ */
  IF ~~ THEN REPLY #2527 /* ~Боюсь, я не смогу заплатить требуемую сумму.~ */ GOTO 8
  IF ~~ THEN REPLY #2528 /* ~Я не собираюсь платить за вход в здание свободное для посещения!~ */ GOTO 5
  IF ~  PartyGoldGT(0)
~ THEN REPLY #2529 /* ~Смешная сумма за целый день развлечений.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF WEIGHT #3 /* Triggers after states #: 10 even though they appear after this state */
~  Global("BelandEntranceFee","GLOBAL",0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #2518 /* ~Один золотой за посещение, в зале не разговаривать и, просьба, при входе вытирать ноги. Зал Чудес открыт для всех, но ничего трогать руками здесь нельзя. Мы хотим сохранить экспонаты в идеальном состоянии на случай необходимости изготовления копий. Дубликаты многих предметов можно заказать по предварительному запросу, но это занимает так много времени, что ты вообще можешь столько не прожить.~ */
  IF ~~ THEN REPLY #2530 /* ~Боюсь, я не смогу заплатить требуемую сумму.~ */ GOTO 5
  IF ~~ THEN REPLY #2531 /* ~Я не собираюсь платить за вход в здание свободное для посещения!~ */ GOTO 5
  IF ~  PartyGoldGT(0)
~ THEN REPLY #2532 /* ~Смешная сумма за целый день развлечений.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.0 8.0
  SAY #2519 /* ~Это всего лишь незначительная сумма и платить ее сразу же вовсе не обязательно, но если в будущем ты сможешь позволить себе потратить на наше заведение пару монет, мы будем очень признательны.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2520 /* ~О, подумай! В Фаэруне ты больше нигде не найдешь таких чудес. Было бы стыдно пройти мимо них, разве нет?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.0 2.1
  SAY #2521 /* ~Ты можешь вернуться, когда у тебя будут деньги, но пока что я не могу позволить тебе войти. Мои извинения.~ */
  IF ~~ THEN DO ~ActionOverride(Player1,LeaveAreaLUAPanic("AR0600","",[1306.2473],SW))
ActionOverride(Player1,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player1,SetMasterArea("AR0130"))
ActionOverride(Player2,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player3,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player4,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player5,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player6,LeaveAreaLUA("AR0600","",[1306.2473],SW))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #2522 /* ~Ты не можешь войти без оплаты, так что, пожалуйста, не усложняй ситуацию. Не хотелось бы звать стражников, у них и так дел по горло. Думаю тебе лучше уйти.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2 1.2 2.2 3.0 8.2
  SAY #2523 /* ~Пожалуйста, входи и полюбуйся нашими произведениями искусства. Служитель Гонда Братлен расскажет тебе о некоторых экспонатах подробнее, но его время ограничено, так что долгой экскурсии не получится. Приятного просмотра.~ */
  IF ~~ THEN DO ~SetGlobal("BelandEntranceFee","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.1 1.0
  SAY #2533 /* ~О, подумай! В Фаэруне ты больше нигде не найдешь таких чудес. Было бы стыдно пройти мимо них, разве нет?~ */
  IF ~~ THEN REPLY #2536 /* ~Боюсь, я не смогу заплатить требуемую сумму.~ */ GOTO 3
  IF ~~ THEN REPLY #2537 /* ~Я не собираюсь платить за вход в здание свободное для посещения!~ */ GOTO 9
  IF ~  PartyGoldGT(0)
~ THEN REPLY #2538 /* ~Смешная сумма за целый день развлечений.~ */ DO ~TakePartyGold(1)
~ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #6249 /* ~Мне жаль, что ты так к этому относишься.~ */
  IF ~~ THEN DO ~ActionOverride(Player1,LeaveAreaLUAPanic("AR0600","",[1306.2473],SW))
ActionOverride(Player1,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player1,SetMasterArea("AR0130"))
ActionOverride(Player2,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player3,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player4,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player5,LeaveAreaLUA("AR0600","",[1306.2473],SW))
ActionOverride(Player6,LeaveAreaLUA("AR0600","",[1306.2473],SW))
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #6250 /* ~Раз уж мы друзья, можешь свободно погулять по музею! Надеюсь, тебе здесь понравится.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  Global("BelandEntranceFee","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #6251 /* ~Привет снова. Надеюсь, тебе здесь понравилось.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9301 /* ~Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END
