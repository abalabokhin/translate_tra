// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSTRUNK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSTRUNK~

IF ~  AreaCheck("bd4000")
~ THEN BEGIN 0 // from:
  SAY #65723 /* ~Мои элементали - лучшее оружие освободителей!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd5100")
!Dead("bdpwater")
~ THEN BEGIN 1 // from:
  SAY #41320 /* ~Прости, <PRO_GIRLBOY>-крестоносец, но мне некогда разговаривать. Я совершаю сложный ритуал.~ [BD41320] */
  IF ~~ THEN REPLY #41321 /* ~Полагаю, ты какой-то арканист. Какого рода этот ритуал?~ */ DO ~SetGlobal("bd_pc_met_strunk","global",1)
SetGlobal("bd_binding_elements","locals",1)
~ GOTO 3
  IF ~~ THEN REPLY #41322 /* ~Я быстро. Что ты здесь делаешь?~ */ DO ~SetGlobal("bd_pc_met_strunk","global",1)
SetGlobal("bd_binding_elements","locals",1)
~ GOTO 3
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #65392 /* ~Тогда я пойду.~ */ DO ~SetGlobal("bd_pc_met_strunk","global",1)
~ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #65392 /* ~Тогда я пойду.~ */ DO ~SetGlobal("bd_pc_met_strunk","global",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 7.1
  SAY #41344 /* ~Ты хочешь умереть? Твоя глупость угрожает нам обоим!~ */
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #65394 /* ~Мои извинения. Я просто пошутил.~ */ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #65394 /* ~Мои извинения. Я просто пошутил.~ */ GOTO 8
  IF ~~ THEN REPLY #65393 /* ~Со мной всё в порядке, учитывая, что я на самом деле не освободитель. Вот, позволь-ка мне подвергнуть тебя ещё большей опасности.~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1
  SAY #41348 /* ~Я связываю себя с элементалями воды из этой реки. Существами из чистой воды, которые будут служить мне, пока я работаю на Каэлар на поле битвы. Благодаря их силе, крестовый поход добьется успеха.~ [BD41348] */
  IF ~  OR(3)
Class(Player1,MAGE_ALL)
CheckStatGT(Player1,16,INT)
CheckStatGT(Player1,13,LORE)
~ THEN REPLY #65395 /* ~Я знаю кое-что о природе элементалей. Они возмущены тем, что их выдёргивают из их родного плана при помощи магии.~ */ GOTO 5
  IF ~~ THEN REPLY #41349 /* ~Они будут выполнять твои приказы? Добровольно или нет?~ */ GOTO 5
  IF ~~ THEN REPLY #41351 /* ~Опасен ли ритуал?~ */ GOTO 4
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41352 /* ~Мне нужно уйти, чтобы продолжить свою миссию.~ */ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41352 /* ~Мне нужно уйти, чтобы продолжить свою миссию.~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #41363 /* ~Для неопытного волшебника — безусловно. Для выходца из родословной Странка? Скажем так: пока я жив, эти элементали исполняют мою волю.~ */
  IF ~~ THEN REPLY #41365 /* ~Существа служат тебе добровольно или нет?~ */ GOTO 5
  IF ~~ THEN REPLY #41366 /* ~Значит это не надолго.~ */ GOTO 10
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41367 /* ~Не буду мешать тебе.~ */ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41367 /* ~Не буду мешать тебе.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1 4.0
  SAY #41368 /* ~Добровольно или нет — какая разница? Пусть лучше умрут эти существа, чем достойные слуги Каэлар.~ */
  IF ~~ THEN REPLY #41372 /* ~Нужды Леди важнее нужд меньшинства.~ */ GOTO 7
  IF ~~ THEN REPLY #41373 /* ~Справедливо.~ */ GOTO 6
  IF ~~ THEN REPLY #41364 /* ~Зависит от точки зрения. Позволь выразить мое видение ситуации в образе твоей ужасной смерти.~ */ GOTO 10
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41374 /* ~Оставлю тебя выполнять работу для Сияющей Леди.~ */ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41374 /* ~Оставлю тебя выполнять работу для Сияющей Леди.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #41375 /* ~Рад, что ты одобряешь. А теперь, извини, но мне нужно работать. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(65396,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #41380 /* ~Это низшие существа, у которых нет ничего, кроме грубой силы. Почему бы не использовать ее во имя высшего блага, раз я могу это сделать?~ */
  IF ~~ THEN REPLY #41369 /* ~Значит, Каэлар — хорошая. И сколько при этом погибнет невинных? Нет, я этого не допущу. Это конец.~ */ GOTO 10
  IF ~~ THEN REPLY #41370 /* ~ЕСЛИ ты сможешь их связать...  когда я тыкаю в тебя? Что тогда? А? Тебе это помешает? Тебе не нравится, когда тебя тычут?~ */ GOTO 2
  IF ~  !HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41384 /* ~Спасибо, что рассказал о своей работе. А теперь мне нужно заняться своими делами.~ */ GOTO 11
  IF ~  HasItemEquiped("bdchan03",Player1)
~ THEN REPLY #41384 /* ~Спасибо, что рассказал о своей работе. А теперь мне нужно заняться своими делами.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 1.3 2.1 3.4 4.3 5.4 7.3
  SAY #41391 /* ~Тогда уходи.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_binding_elements","locals",1)
~ THEN DO ~AddJournalEntry(65396,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.2
  SAY #41392 /* ~Элементали вышли из-под моего контроля! Умри вместе с ними!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.1 5.2 7.0
  SAY #41324 /* ~Ты сразишься со Странком Сильвермуном? Что ж, эта счастливая случайность... станет идеальной проверкой моей способности управлять миньонами. Элементали, в атаку!~ [BD41324] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.2 2.0 3.3 4.2 5.3 7.2
  SAY #41393 /* ~М-м, нет. Нет, я так не думаю. Однако это неплохой подарок судьбы... ведь мне как раз нужно проверить контроль над миньонами. Элементали! В атаку!~ [BD41393] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
