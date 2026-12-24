// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHELVDA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHELVDA~

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67271 /* ~Удача будет с нами!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66677 /* ~Я ещё побрыкаюсь. Похоже, Хаэла снова улыбается мне.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd3000")
~ THEN BEGIN 2 // from:
  SAY #51316 /* ~Стоять! Кто идёт?~ [BD51316] */
  IF ~~ THEN REPLY #51317 /* ~Это всего лишь я, <CHARNAME>.~ */ GOTO 3
  IF ~  OR(2)
Global("bd_sdd328_luckycharm","GLOBAL",2)
Global("bd_sdd328_luckycharm","GLOBAL",3)
OR(2)
PartyHasItem("BDMISC35")
PartyHasItem("BDMISC36")
~ THEN REPLY #51366 /* ~Это я, Хелвдар. У меня твои ботинки.~ */ GOTO 13
  IF ~~ THEN REPLY #51318 /* ~Разве ты не должен говорить это тем, кто ЗА ПРЕДЕЛАМИ баррикады?~ */ GOTO 3
  IF ~~ THEN REPLY #51319 /* ~Следи за своим языком. Куда хочу, туда иду.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2 2.3
  SAY #51320 /* ~Ах, извини, ха-ха! Немного выпивки вчера вечером перешло в больше выпивки сегодня утром. Я, ух... я сейчас не в лучшей форме.~ [BD51320] */
  IF ~  Global("bd_sdd328_luckycharm","GLOBAL",0)
~ THEN REPLY #51321 /* ~Ты смотришь на меня, как кто-то, кто имеет дело не только с похмельем. Что-то не так?~ */ GOTO 5
  IF ~  Global("SDD303","GLOBAL",1)
Global("SDD303_BOTTLE","GLOBAL",2)
Global("SDD303_NOT_HELPING","LOCALS",0)
~ THEN REPLY #48546 /* ~Это твой флакон с зельем?~ */ GOTO 22
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #51322 /* ~Ты жив. Если ты хочешь, чтобы так и осталось, тебе лучше стоит взять себя в руки, когда находишься на посту.~ */ EXTERN ~BDKHALIJ~ 90
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #51322 /* ~Ты жив. Если ты хочешь, чтобы так и осталось, тебе лучше стоит взять себя в руки, когда находишься на посту.~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #51323 /* ~Удачи тебе, тогда.~ */ EXTERN ~BDKHALIJ~ 90
  IF ~  !IsValidForPartyDialogue("khalid")
~ THEN REPLY #51323 /* ~Удачи тебе, тогда.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.3 3.5 25.1
  SAY #48551 /* ~Да, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN EXTERN ~BDKHALIJ~ 90
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #51324 /* ~Да, но я не хочу тратить ваше время на моё горе. Я знаю, что вы важная персона.~ [BD51324] */
  IF ~~ THEN REPLY #51325 /* ~Ты можешь мне сказать. В чём дело?~ */ GOTO 6
  IF ~~ THEN REPLY #51326 /* ~Мне нравится тратить время на обычный народ в моей важной жизни. В чём твоя проблема?~ */ GOTO 6
  IF ~~ THEN REPLY #51327 /* ~Я задал тебе вопрос, дворф. Ответить мне.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #51328 /* ~Это... ах, это покажется таким... таким... ах, дьявол. Это мой талисман, <PRO_SIRMAAM>. Камень из Митрал-Холла. Я потерял его где-то во время марша здесь.~ [BD51328] */
  IF ~~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN EXTERN ~BDKHALIJ~ 87
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #51330 /* ~Мне ужасно не везло с тех пор, как я заметил, что его больше нет. Я проиграл в карты. Пролил полную кружку эля на свою бороду. Возможно, теперь погибну в битве, если так дальше будут развиваться события.~ [BD51330] */
  IF ~~ THEN REPLY #51331 /* ~Притормози. Это мастерство, которое ведёт тебя сквозь битву, а не удача.~ */ GOTO 8
  IF ~~ THEN REPLY #51332 /* ~Да, возможно.~ */ GOTO 8
  IF ~~ THEN REPLY #51333 /* ~Суеверная чушь.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #51334 /* ~Это настолько... постой. Есть ещё, что пошло не так - у меня появилась дырка в одном из моих сапог!~ [BD51334] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #51335 /* ~Мой бог-покровитель - Мартаммор Дуин. Его символ - ботинок с булавой перед ним. Возможно, если у меня появятся новые модные ботинки, моя удача вернётся!~ [BD51335] */
  IF ~~ THEN REPLY #51336 /* ~Несколько натянуто, но я соглашусь с этим.~ */ GOTO 10
  IF ~~ THEN REPLY #51337 /* ~Я бы не стал на это рассчитывать. Однако стоит попробовать.~ */ GOTO 10
  IF ~  OR(2)
Class(Player1,THIEF_ALL)
Class(Player1,BARD_ALL)
~ THEN REPLY #61103 /* ~Это самое разумное, что я слышал в последнее время. Что-то явно, очень явно пошло не так в моей жизни.~ */ GOTO 10
  IF ~~ THEN REPLY #51338 /* ~Ты действительно веришь в эту чушь?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 9.2 9.3
  SAY #51339 /* ~Говорю же вам, это сработает! Мне просто нужно немного хорошей кожи, а потом, может быть, этот интендант, Белегарм, сделает заказ для меня. Не могли бы вы мне помочь?~ [BD51339] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #51340 /* ~Я слышал, что около Перевала Покойника видели медведя, но я не могу покинуть свой пост. Передайте шкуру медведя Белегарму и принесите мне новые ботинки!~ [BD51340] */
  IF ~~ THEN REPLY #51341 /* ~Если тебе от этого полегчает, я достану тебе ботинки.~ */ GOTO 12
  IF ~~ THEN REPLY #51342 /* ~Хорошо, но ты хорошо заплатишь мне за эти ботинки.~ */ GOTO 12
  IF ~~ THEN REPLY #51343 /* ~Ходи босиком. Я не буду тратить время на эту чушь.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #51344 /* ~Я знаю, что вы важная персона, у которого много дел, но если вы сделаете это, у вас появится верный друг навсегда!~ [BD51344] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",1)
AddJournalEntry(61501,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 2.1
  SAY #51370 /* ~Мои новые ботинки! Ах, дай мне взглянуть на них!~ [BD51370] */
  IF ~  PartyHasItem("BDMISC36")
~ THEN REPLY #51371 /* ~Вот, держи. Пара ботинок из настоящей медвежьей шкуры.~ */ GOTO 16
  IF ~  PartyHasItem("BDMISC35")
~ THEN REPLY #51372 /* ~Вот, держи. Они могут выглядеть обычными, но они очень удачливые.~ */ GOTO 18
  IF ~  PartyHasItem("BDMISC36")
~ THEN REPLY #51373 /* ~На самом деле, я решил оставить их себе.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #51374 /* ~Что? С чего бы тебе это делать?~ [BD51374] */
  IF ~~ THEN REPLY #51375 /* ~Я полагаю, что в ближайшие дни, мне понадобится любая удача, которую я могу получить.~ */ DO ~AddJournalEntry(70428,QUEST_DONE)
~ GOTO 15
  IF ~~ THEN REPLY #51376 /* ~Они стоят кучу денег и я сделал всю работу.~ */ DO ~AddJournalEntry(70428,QUEST_DONE)
~ GOTO 15
  IF ~~ THEN REPLY #51377 /* ~Я просто шучу. Я принёс их для тебя.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1 19.0
  SAY #51378 /* ~Я слышал, что тебе не следует доверять - думаю, мне стоило бы послушать. Народ услышит об этом предательстве, запомни мои слова.~ [BD51378] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",6)
ReputationInc(-1)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.2 18.4
  SAY #51379 /* ~Они выглядят чудесно! О да, они будут точно счастливые! Спасибо, спасибо тебе! Вот, возьми эти в качестве награды.~ [BD51379] */
  IF ~  Race(Player1,DWARF)
~ THEN DO ~TakePartyItem("BDMISC36")
GiveItemCreate("potn05",Player1,0,0,0)
GiveItemCreate("potn24",Player1,0,0,0)
~ GOTO 17
  IF ~  !Race(Player1,DWARF)
~ THEN DO ~TakePartyItem("BDMISC36")
GiveItemCreate("potn05",Player1,0,0,0)
GiveItemCreate("potn24",Player1,0,0,0)
~ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #51380 /* ~И так как ты тоже дворф, возьми это тоже.~ [BD51380] */
  IF ~~ THEN DO ~GiveItemCreate("AMUL23",Player1,0,0,0)
~ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 13.1
  SAY #51381 /* ~Ты уверен, что они счастливые? Они выглядят как и все остальные ботинки.~ [BD51381] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #51382 /* ~Посмотри на этот шов! Детализацию по бокам! Это настоящие счастливые ботинки, всё в порядке.~ */ GOTO 19
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #51382 /* ~Посмотри на этот шов! Детализацию по бокам! Это настоящие счастливые ботинки, всё в порядке.~ */ GOTO 20
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #51383 /* ~Конечно, да - они были сделаны тем же мужчиной, который сделал и всем остальным. Но всех остальных ботинки не счастливые. Эти да. Теперь давай мне награду.~ */ GOTO 19
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #51383 /* ~Конечно, да - они были сделаны тем же мужчиной, который сделал и всем остальным. Но всех остальных ботинки не счастливые. Эти да. Теперь давай мне награду.~ */ GOTO 20
  IF ~  PartyHasItem("BDMISC36")
~ THEN REPLY #51384 /* ~Вообще-то я был неправ. Эти твои настоящие счастливые ботинки.~ */ GOTO 16
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.2
  SAY #51385 /* ~Ты пытаешься меня обмануть!~ [BD51385] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",5)
AddJournalEntry(61511,QUEST_DONE)
~ GOTO 15
END

IF ~~ THEN BEGIN 20 // from: 18.1 18.3
  SAY #51386 /* ~Да, да, ты прав. Эти должно быть счастливые! Спасибо. Вот, возьми это в качестве награды!~ [BD51386] */
  IF ~~ THEN DO ~TakePartyItem("BDMISC35")
GiveItemCreate("potn05",Player1,0,0,0)
GiveItemCreate("potn24",Player1,0,0,0)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 16.1 17.0 20.0
  SAY #51387 /* ~Да,они тоже удобные! С этого момента дежурство будет нестись, как по ветру.~ [BD51387] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd328_luckycharm","GLOBAL",4)
AddexperienceParty(6000)
AddJournalEntry(61510,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 3.1
  SAY #48552 /* ~Мой флакон? Где ты нашёл его?~ [BD48552] */
  IF ~~ THEN REPLY #48553 /* ~А ты что, потерял его?~ */ GOTO 24
  IF ~~ THEN REPLY #48554 /* ~Это не важно. Где ты его оставил?~ */ GOTO 24
  IF ~~ THEN REPLY #48555 /* ~Среди многочисленных доказательств того, что ты предатель. Помирись с тем богом, которому поклоняешься - скоро ты с ним встретишься.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.2
  SAY #48556 /* ~Предатель? Нет! Прошлой ночью я проиграл этот флакон в карты.~ [BD48556] */
  IF ~~ THEN REPLY #48557 /* ~Кто играл в эти карты?~ */ GOTO 25
  IF ~~ THEN REPLY #48558 /* ~Проиграл его кому?~ */ GOTO 26
  IF ~~ THEN REPLY #48559 /* ~Ты думаешь, что я поверю в это? Умри, дворф!~ */ GOTO 30
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1
  SAY #48560 /* ~Я проиграл его, играя в карты прошлой ночью. Как он у тебя оказался?~ [BD48560] */
  IF ~~ THEN REPLY #48561 /* ~Неважно. Кто играл в эти карты?~ */ GOTO 25
  IF ~~ THEN REPLY #48562 /* ~Кто выйграл флакон?~ */ GOTO 26
  IF ~~ THEN REPLY #48563 /* ~Враньё это всё. Умри, дворф!~ */ GOTO 30
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0
  SAY #48564 /* ~Это был я и пара солдат, ребята по имени Кол и Рендал.~ [BD48564] */
  IF ~~ THEN REPLY #48565 /* ~И кто выйграл этот флакон?~ */ DO ~SetGlobal("SDD303_HELVDAR_COL","GLOBAL",1)
~ GOTO 26
  IF ~~ THEN REPLY #48566 /* ~Спасибо за помощь, солдат.~ */ DO ~SetGlobal("SDD303_HELVDAR_COL","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 26 // from: 23.1 24.1 25.0
  SAY #48567 /* ~Не могу сказать. Говорить о своих проигрышах - плохая примета, и сегодня у меня новая игра!~ [BD48567] */
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #48568 /* ~Мне важно узнать, кто выиграл этот флакон. Разве ты не можешь помочь коллеге дварфу?~ */ GOTO 27
  IF ~  OR(2)
Class(Player1,BARD_ALL)
Class(Player1,MAGE_ALL)
~ THEN REPLY #48569 /* ~Я бы с радостью прочитал заклинание удачи на тебя в обмен на информацию.~ */ GOTO 28
  IF ~  PartyGoldGT(19)
~ THEN REPLY #48570 /* ~Помогут ли 20 золотых чувствовать себя удачливее?~ */ DO ~TakePartyGold(20)
~ GOTO 27
  IF ~~ THEN REPLY #48571 /* ~Мне действительно нужно знать, кто выиграл этот флакон.~ */ GOTO 29
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #48572 /* ~У тебя будет ещё хуже удача, если ты не скажешь мне, кто выиграл флакон.~ */ GOTO 27
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #48572 /* ~У тебя будет ещё хуже удача, если ты не скажешь мне, кто выиграл флакон.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.0 26.2 26.4
  SAY #48573 /* ~Полагаю, если расскажу, то это не причинит какого-либо вреда. Это был Кол, тот, кто выиграл этот флакон.~ [BD48573] */
  IF ~~ THEN REPLY #48574 /* ~Значит Кол - это тот мужчина, который мне нужен. Спасибо, солдат. Ты мне очень помог.~ */ GOTO 31
  IF ~~ THEN REPLY #58537 /* ~Ты сегодня хорошо послужил коалиции, Хельвдар. Прощай.~ */ GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #48575 /* ~Заклинание удачи, да? Мне не помешало бы оно. Хорошо. Это был Кол, кто выиграл моё зелье.~ [BD48575] */
  IF ~~ THEN REPLY #48576 /* ~Заклинание прочитано. Теперь удача будет тебе сопутствовать во всех твоих начинаниях.~ */ GOTO 31
  IF ~~ THEN REPLY #58538 /* ~Ты сегодня хорошо послужил коалиции, Хельвдар. Наслаждайся удачей, которая теперь будет тебе сопутствовать.~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 26.3 26.5
  SAY #48577 /* ~Извини, не могу помочь тебе.~ [BD48577] */
  IF ~~ THEN DO ~AddJournalEntry(61865,QUEST)
SetGlobal("SDD303_NOT_HELPING","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 23.2 24.2
  SAY #48578 /* ~На помощь! Убийца!~ [BD48578] */
  IF ~~ THEN DO ~SetGlobal("SDD303_BOTTLE","GLOBAL",2)
SetGlobal("SDD303_heldvar_muerto","bd3000",1)
ReputationInc(-1)
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 27.0 27.1 28.0 28.1
  SAY #48579 /* ~Удачи тебе в твоей миссии! Но не такой, как у меня. Хе-хе!~ [BD48579] */
  IF ~~ THEN DO ~AddJournalEntry(58635,QUEST)
SetGlobal("SDD303_BOTTLE","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #48580 /* ~Добрый день, <PRO_SIRMAAM>. ~ [BD48580] */
  IF ~~ THEN EXIT
END
