// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAUTINN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAUTINN~

IF ~~ THEN BEGIN 0 // from:
  SAY #44377 /* ~Я тебя знаю, *герой*. Ты такой же, как Саревок. Все говорят об этом. Почему мы должны слушать тебя, а? У тебя, возможно, самая тёмная душа здесь.~ */
  IF ~~ THEN REPLY #44382 /* ~Я покончил с угрозой Саревока. Моя душа не темнее, чем чья-либо здесь.~ */ GOTO 4
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #44381 /* ~У меня действительно тёмная душа. Темнее, чем ты можешь себе представить. Я видел тьму. Она течёт, как кровь, по моим венам.~ */ GOTO 2
  IF ~~ THEN REPLY #44379 /* ~А у тебя, возможно, самое уродливое лицо, но я же об этом не говорю.~ */ EXTERN ~BDLUCILL~ 1
  IF ~~ THEN REPLY #44378 /* ~Ты не представляешь, о чём говоришь.~ */ EXTERN ~BDLUCILL~ 1
  IF ~~ THEN REPLY #44380 /* ~Возвращайся к своей кружке, прежде чем скажешь что-либо, о чём будешь действительно жалеть.~ */ EXTERN ~BDLUCILL~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #44388 /* ~Хватит болтать! Пришло время драться!~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #44389 /* ~Все успокойтесь. Давайте попробуем разобраться с этим, как цивилизованный народ.~ */ EXTERN ~BDLUCILL~ 8
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #44389 /* ~Все успокойтесь. Давайте попробуем разобраться с этим, как цивилизованный народ.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #44390 /* ~Я предоставлю тебе выбор: спокойно сесть или истечь кровью. Я могу перебить всех в этом баре, если придётся.~ */ GOTO 11
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #44390 /* ~Я предоставлю тебе выбор: спокойно сесть или истечь кровью. Я могу перебить всех в этом баре, если придётся.~ */ GOTO 12
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #44391 /* ~В любом случае, это уже не имеет значения. Пока вы спорили, ваши судна были ограблены. Теперь вы все в одной лодке - в поисках работы.~ */ EXTERN ~BDLUCILL~ 5
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #44392 /* ~Почему бы нам всем не послушать песню о дружбе и товариществе на море? Это поднимет всем настроение.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #44393 /* ~Эй, эй, постой. Я не... я имел в виду, что я слышал некоторые истории о тебе, но это всё, просто, ты понимаешь, некоторые истории.~ */
  IF ~~ THEN REPLY #44394 /* ~Саревок был никто по сравнению со мной. Позволь мне показать тебе, на что я способен.~ */ GOTO 3
  IF ~~ THEN REPLY #56537 /* ~Истории правдивы. Каждая из них.~ */ GOTO 3
  IF ~~ THEN REPLY #56538 /* ~Тебе стоило их послушать, пока была такая возможность.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #44395 /* ~Сваливаем отсюда!~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0
  SAY #44396 /* ~Докажи это. Помоги нам против команды «Восторг Амна».~ */
  IF ~~ THEN REPLY #44397 /* ~Я с вами. Давайте покажем им!~ */ GOTO 5
  IF ~~ THEN REPLY #44398 /* ~Насилие редко решает проблемы.~ */ EXTERN ~BDLUCILL~ 1
END

IF ~~ THEN BEGIN 5 // from: 4.0 12.0
  SAY #44399 /* ~Бей их, товарищи!~ */
  IF ~~ THEN DO ~AddJournalEntry(61601,QUEST)
SetGlobal("bd_join_autinn","bd0106",1)
ChangeEnemyAlly("BDSAIL01",GOODBUTBLUE)
ChangeEnemyAlly("BDSAIL02",GOODBUTBLUE)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ActionOverride("BDSAIL03",Enemy())
ActionOverride("BDSAIL04",Enemy())
ActionOverride("BDLUCILL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #44400 /* ~Я не хочу быть рыбой.~ */
  IF ~~ THEN EXTERN ~BDLUCILL~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #44409 /* ~Ты врёшь!~ */
  IF ~~ THEN REPLY #44410 /* ~Ага, в это трудно тебе поверить. Другая банда отвлекла экипаж «Восторга Амна» ложным утоплеником. Они используют временный портал, чтобы вытащить всю пшеницу и смыться.~ */ EXTERN ~BDLUCILL~ 6
END

IF ~~ THEN BEGIN 8 // from:
  SAY #44412 /* ~Вперёд, товарищи! Может быть, мы успеем поймать этих воров!~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.5
  SAY #44413 /* ~Ух. От всего этого товарищества меня тошнит, как во время шторма. ~ */
  IF ~~ THEN EXTERN ~BDLUCILL~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #44416 /* ~Аххх, кишка тонка у вас у всех. Ну же, товарищи. Давайте равзлечёмся в другом месте.~ */
  IF ~~ THEN DO ~AddJournalEntry(61599,QUEST_DONE)
AddexperienceParty(500)
SetGlobal("bd_defuse_fight","bd0106",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.2
  SAY #44417 /* ~Хорошо, мы тебя поняли! Ну же, товарищи. Давайте равзлечёмся в другом месте.~ */
  IF ~~ THEN EXTERN ~BDLUCILL~ 9
END

IF ~~ THEN BEGIN 12 // from: 1.1 1.3
  SAY #44419 /* ~Драки не избежать. Вопрос только в том: ты с нами или против нас?~ */
  IF ~~ THEN REPLY #44420 /* ~Я с вами.~ */ GOTO 5
  IF ~~ THEN REPLY #44421 /* ~Я с Люциллой.~ */ EXTERN ~BDLUCILL~ 4
END

IF ~  Global("bd_join_autinn","bd0106",1)
GlobalGT("bd_sailor_retreat","BD0106",1)
~ THEN BEGIN 13 // from:
  SAY #44443 /* ~Ха! Хорошо мы развлеклись с этими отбросами, не так ли?~ */
  IF ~~ THEN REPLY #44444 /* ~Так и есть!~ */ GOTO 14
  IF ~~ THEN REPLY #44445 /* ~Давненько у меня не было такой хорошей драки!~ */ GOTO 14
  IF ~~ THEN REPLY #44446 /* ~Им повезло, что они ушли живыми.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2
  SAY #44447 /* ~Ты оказал нам добрую услугу, без сомнения. Вот, возьми этот меч. Выглядит не очень, но хорошее лезвие.~ */
  IF ~~ THEN REPLY #44448 /* ~Благодарю, приятель.~ */ DO ~GiveItem("BDSW1H03",Player1)
~ GOTO 15
  IF ~~ THEN REPLY #44449 /* ~Дай мне знать, когда тебе нужно будет кого-то избить.~ */ DO ~GiveItem("BDSW1H03",Player1)
~ GOTO 15
  IF ~~ THEN REPLY #44450 /* ~Давай его сюда.~ */ DO ~GiveItem("BDSW1H03",Player1)
~ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 14.2
  SAY #44451 /* ~Семь футов под килем, приятель!~ */
  IF ~~ THEN DO ~AddJournalEntry(61603,QUEST_DONE)
SetGlobal("bd_after_fight","bd0106",1)
~ EXIT
END
