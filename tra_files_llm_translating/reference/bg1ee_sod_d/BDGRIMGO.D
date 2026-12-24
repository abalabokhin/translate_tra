// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGRIMGO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGRIMGO~

IF ~  Global("bd_battle_failed","bd3000",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #60449 /* ~Лагерь всё ещё держится? НЕМЫСЛИМО! Разгромите этих недостойных лакеев, не дайте им сойти со своего места!~ */
  IF ~~ THEN REPLY #60450 /* ~Лагерь держится, потому что я ещё держусь, орог. Если он и падёт, то только через мой труп!~ */ GOTO 2
  IF ~~ THEN REPLY #60451 /* ~А кто ты такой, чтобы судить об этом?~ */ GOTO 1
  IF ~~ THEN REPLY #60452 /* ~Пожалуй, ты будешь единственным, кто падёт, не сойдя с места сегодня.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #60453 /* ~ЧТО?! Я Гримгор, капитан элитного отряда Каэлар! Кто посмел задавать мне вопросы?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2 1.0
  SAY #60454 /* ~Герой Врат Балдура. Гримгор знает тебя. Твоя голова послужит отличным трофеем для Каэлар после того, как я прикончу тебя.~ */
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #60455 /* ~Я не хочу биться с тобой, Гримгор. Я вообще не хотел всего этого кровопролития. Но я не могу позволить, чтобы безумие Каэлар продолжалось.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #60455 /* ~Я не хочу биться с тобой, Гримгор. Я вообще не хотел всего этого кровопролития. Но я не могу позволить, чтобы безумие Каэлар продолжалось.~ */ EXTERN ~BDCORWIJ~ 168
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #60456 /* ~Ну давай, тварь, попробуй отрезать мне голову! Всё, что ты получишь - это горстка пепла!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #60456 /* ~Ну давай, тварь, попробуй отрезать мне голову! Всё, что ты получишь - это горстка пепла!~ */ EXTERN ~BDDYNAHJ~ 106
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #60457 /* ~Беги, монстр. Возвращайся в гнёздышко к своей госпоже, пока у тебя ещё есть такая возможность!~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #60457 /* ~Беги, монстр. Возвращайся в гнёздышко к своей госпоже, пока у тебя ещё есть такая возможность!~ */ EXTERN ~BDDORNJ~ 53
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2 2.4
  SAY #60459 /* ~Мешок золота тому, кто принесёт мне голову героя! Взять его!~ */
  IF ~~ THEN DO ~SetGlobalTimer("bd_battle_boss_timer","bd3000",FIVE_ROUNDS)
AddJournalEntry(65423,QUEST)
~ EXIT
  IF ~  Difficulty(HARDEST)
~ THEN DO ~AddJournalEntry(65423,QUEST)
~ EXIT
END

IF ~  GlobalGT("bd_battle_failed","bd3000",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 4 // from:
  SAY #60471 /* ~Разгромить этих недостойных лакеев!~ */
  IF ~~ THEN REPLY #60472 /* ~Вы постарались на славу, раз смогли продвинуться так далеко, освободители, но ваш путь разрушения закончится здесь.~ */ GOTO 5
  IF ~~ THEN REPLY #60473 /* ~Кого это ты назвал лакеем?~ */ GOTO 5
  IF ~~ THEN REPLY #60474 /* ~Беги, монстр. Возвращайся в гнёздышко к своей госпоже, пока у тебя ещё есть такая возможность!~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #60475 /* ~Герой Врат Балдура. Гримгор знает тебя. Твоя голова послужит отличным трофеем для Каэлар после того, как я прикончу тебя.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #60476 /* ~Мешок золота тому, кто принесёт Гримгору голову героя!~ */
  IF ~~ THEN DO ~SetGlobalTimer("bd_battle_boss_timer","bd3000",FIVE_ROUNDS)
AddJournalEntry(65423,QUEST)
~ EXIT
  IF ~  Difficulty(HARDEST)
~ THEN DO ~AddJournalEntry(65423,QUEST)
~ EXIT
END
