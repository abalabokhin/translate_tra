// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDLUCILL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDLUCILL~

IF ~~ THEN BEGIN 0 // from:
  SAY #44372 /* ~Тебя это не касается, незнакомец. Не вмешивайся.~ */
  IF ~~ THEN REPLY #44373 /* ~Драка может нанести ущерб бару. Посетители могут пострадать. По крайне мере, разберитесь с этим снаружи.~ */ EXTERN ~BDAUTINN~ 0
  IF ~~ THEN REPLY #44374 /* ~Зачем драться, когда можно выпить? Это всё, что я хочу сказать. Давайте сядем и выпьем ещё раз.~ */ EXTERN ~BDAUTINN~ 0
  IF ~~ THEN REPLY #44375 /* ~Теперь касается. Отступи.~ */ EXTERN ~BDAUTINN~ 0
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #61786 /* ~Десять секунд. Вот сколько у вас времени, прежде чем я начну крушить черепа. Самые умные из вас побегут прямо сейчас.~ */ EXTERN ~BDAUTINN~ 3
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #61786 /* ~Десять секунд. Вот сколько у вас времени, прежде чем я начну крушить черепа. Самые умные из вас побегут прямо сейчас.~ */ EXTERN ~BDAUTINN~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #44383 /* ~Бесполезно разговаривать с такой балдой, как Аутинн. Насилие - это всё, что он понимает.~ */
  IF ~~ THEN REPLY #44384 /* ~А ты? Ты выглядишь более разумной.~ */ GOTO 3
  IF ~~ THEN REPLY #44385 /* ~А если ещё раз выпить? Дошло бы до него?~ */ EXTERN ~BDAUTINN~ 1
  IF ~~ THEN REPLY #44386 /* ~У нас с ним много общего.~ */ EXTERN ~BDAUTINN~ 1
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #44387 /* ~Замолчите, вы оба! Вы хотите провести остаток своей жизни, как дрыгающая рыбка? Я могу это устроить...~ */ EXTERN ~BDAUTINN~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #44401 /* ~Я тоже. Сваливаем отсюда!~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #44402 /* ~Разумной, да, но также я - член экипажа «Восторга Амна». И я собираюсь повалить эту треску на землю. Как насчёт того, чтобы помочь мне?~ */
  IF ~~ THEN REPLY #44403 /* ~Ага, хорошо. Валим его!~ */ GOTO 4
  IF ~  CheckStatGT(Player1,14,INT)
~ THEN REPLY #44404 /* ~Это того стоит? Твой капитан скорее всего узнает, и я сомневаюсь, что он останется довольным.~ */ GOTO 8
  IF ~~ THEN REPLY #44405 /* ~Неужели нет способа разрешить это мирным путём?~ */ EXTERN ~BDAUTINN~ 1
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #44406 /* ~За «Восторг Амна»! Покажем этим балластным свиньям их кишки!~ */
  IF ~~ THEN DO ~AddJournalEntry(61600,QUEST)
SetGlobal("bd_join_lucilla","bd0106",1)
ChangeEnemyAlly("BDSAIL03",GOODBUTBLUE)
ChangeEnemyAlly("BDSAIL04",GOODBUTBLUE)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ActionOverride("BDAUTINN",Enemy())
ActionOverride("BDSAIL01",Enemy())
ActionOverride("BDSAIL02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #44407 /* ~Что?~ */
  IF ~~ THEN REPLY #44408 /* ~Мои контакты в преступной среде сообщили мне, что воры, замаскированные под портовых рабочих, «разгружают» груз «Сына Чионтара» прямо в свои собственные тележки.~ */ EXTERN ~BDAUTINN~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44411 /* ~К «Восторгу»! Мы должны найти эту пшеницу!~ */
  IF ~~ THEN EXTERN ~BDAUTINN~ 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #44414 /* ~Я пришёл в эту таверну, чтобы насладиться тишиной и покоем, а не слушать грубые вопли.~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1
  SAY #44415 /* ~Незнакомец прав. Нам сейчас не до стычек.~ */
  IF ~~ THEN EXTERN ~BDAUTINN~ 10
END

IF ~~ THEN BEGIN 9 // from:
  SAY #44418 /* ~Мы просто хотели спокойно выпить. Пошли.~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~  Global("bd_join_lucilla","bd0106",1)
GlobalGT("bd_sailor_retreat","BD0106",1)
~ THEN BEGIN 10 // from:
  SAY #44433 /* ~Мы, безусловно, заставили этого свистуна проглотить свои слова, не так ли?~ */
  IF ~~ THEN REPLY #44434 /* ~Он теперь дважды подумает, прежде чем оскорблять народ в барах.~ */ GOTO 11
  IF ~~ THEN REPLY #44435 /* ~Ему стоит меньше времени уделять на выкрикивание глупых оскорблений и больше времени на размахивание своими кулаками.~ */ GOTO 11
  IF ~~ THEN REPLY #44436 /* ~Потребовалась все моё терпение, чтобы его не убить.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #44437 /* ~Я бы не справилась без тебя. Возьми эту булаву в знак благодарности.~ */
  IF ~~ THEN REPLY #44438 /* ~Ты очень любезна.~ */ DO ~GiveItem("BDBLUN02",Player1)
~ GOTO 12
  IF ~~ THEN REPLY #44439 /* ~Было приятно помочь такой красавице.~ */ DO ~GiveItem("BDBLUN02",Player1)
~ GOTO 13
  IF ~~ THEN REPLY #44440 /* ~Давай её сюда.~ */ DO ~GiveItem("BDBLUN02",Player1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.2
  SAY #44441 /* ~Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(61602,QUEST_DONE)
SetGlobal("bd_after_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #44442 /* ~Ах, спасибо! Мне... Мне пора. Возможно, если мы встретимся снова, мы сможем поговорить ещё.~ */
  IF ~~ THEN DO ~AddJournalEntry(61602,QUEST_DONE)
SetGlobal("bd_after_fight","bd0106",1)
~ EXIT
END
