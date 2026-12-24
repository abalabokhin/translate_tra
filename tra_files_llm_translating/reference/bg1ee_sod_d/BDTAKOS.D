// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTAKOS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTAKOS~

IF ~  Global("bd_122_accepted","global",0)
~ THEN BEGIN 0 // from:
  SAY #42872 /* ~Мы закрыты.~ [BD42872] */
  IF ~~ THEN REPLY #42873 /* ~Это здание полностью уничтожено. Что тут произошло?~ */ GOTO 2
  IF ~~ THEN REPLY #42874 /* ~Ты уверен? Мне бы пригодились уголь на обед и кучка пепла, чтобы поспать сегодня ночью.~ */ GOTO 2
  IF ~~ THEN REPLY #42875 /* ~Тебе кажется это забавным?~ */ GOTO 2
END

IF ~  Global("bd_122_accepted","global",1)
~ THEN BEGIN 1 // from:
  SAY #46385 /* ~О, опять ты. Мы ещё закрыты.~ [BD46385] */
  IF ~  PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #42876 /* ~Такос, у меня есть предметы, которые ты искал.~ */ GOTO 14
  IF ~  PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~  !PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~  !PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~  PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~  PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~  !PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #42877 /* ~Мне удалось найти некоторые предметы, которые ты потерял.~ */ GOTO 25
  IF ~~ THEN REPLY #42879 /* ~Просто решил<PRO_HIMHER> тебя проведать.~ */ GOTO 33
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1 0.2
  SAY #42880 /* ~Ох, уходи. У меня нет сил разговаривать. Позволь мне задохнуться от гари и умереть.~ */
  IF ~~ THEN REPLY #42881 /* ~Почему бы тебе не сказать мне, что случилось? Может я смогу помочь.~ */ GOTO 4
  IF ~~ THEN REPLY #42882 /* ~Значит я могу забрать твои вещи после смерти?~ */ GOTO 3
  IF ~~ THEN REPLY #42883 /* ~Я уйду, когда захочу уйти. Что тут произошло?~ */ GOTO 4
  IF ~~ THEN REPLY #42884 /* ~Если ты настаиваешь. Счастливо оставаться.~ */ GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #42885 /* ~У меня НЕТ никаких вещей. В этом и проблема.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.2 3.0
  SAY #42890 /* ~Я расскажу тебе свою историю, если это спровадит тебя поскорее. Кучка галдящих освободителей напились и разбуянились. Я решил их выгнать. ОНИ решили сжечь мою таверну.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #46386 /* ~Я во время пожара потерял три реликвии, которые много для меня значили. И моя жена меня оставила, забрав с собой детей во Врата Балдура.~ */
  IF ~~ THEN REPLY #42905 /* ~Мне жаль, что тебе пришлось всё это пережить. Я ничего не могу поделать с таверной или с твоей семьей, но попробую помочь с реликвиями.~ */ GOTO 6
  IF ~~ THEN REPLY #42906 /* ~Реликвии? Ценные реликвии?~ */ GOTO 6
  IF ~~ THEN REPLY #42907 /* ~Освободители забрали реликвии? Я могу покончить с ними и принять сокровища в качестве награды.~ */ GOTO 6
  IF ~~ THEN REPLY #42903 /* ~Надеюсь, твоя история закончится благополучно.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2 5.3 7.0 8.0 9.0
  SAY #42909 /* ~Я потерял всё. Свою семью. Свою таверну. Даже свои плащ, щит и зеркало... Возможно, я найду силы жить дальше, если верну эти реликвии.~ */
  IF ~~ THEN REPLY #42910 /* ~Расскажи мне о зеркале.~ */ GOTO 7
  IF ~~ THEN REPLY #42911 /* ~Расскажи мне о плаще.~ */ GOTO 8
  IF ~~ THEN REPLY #42912 /* ~Расскажи мне о щите.~ */ GOTO 9
  IF ~  OR(3)
PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #46387 /* ~У меня может быть один из твоих предметов. Мне нужно проверить свой рюкзак.~ */ DO ~AddJournalEntry(49289,QUEST)
SetGlobal("bd_122_accepted","global",1)
~ GOTO 13
  IF ~  Global("bd_122_accepted","global",0)
~ THEN REPLY #42913 /* ~Я сделаю всё возможное, чтобы вернуть эти предметы тебе.~ */ DO ~AddJournalEntry(49289,QUEST)
SetGlobal("bd_122_accepted","global",1)
~ GOTO 11
  IF ~  Global("bd_122_accepted","global",0)
~ THEN REPLY #42914 /* ~Если я найду эти предметы... ЕСЛИ найду... что ты сможешь предложить мне взамен?~ */ DO ~SetGlobal("bd_122_accepted","global",1)
~ GOTO 12
  IF ~  Global("bd_122_accepted","global",1)
~ THEN REPLY #42916 /* ~Спасибо, Такос. Я посмотрю, что можно сделать.~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #42917 /* ~Зеркало принадлежало моей жене. Ее семья владела им в течение нескольких поколений. Она рассказывала мне, что оно отражает истинную природу вещей.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #42918 /* ~Плащ мне подарили на память о пятилетней службе в дозоре города Белуир. Это моя самая ценная вещь.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #42919 /* ~Герцог Врат Балдура лично вручил мне этот щит в качестве награды за храбрость. Его наверняка украли.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 2.3
  SAY #42920 /* ~«Счастливо оставаться»? Я сижу на обгоревших руинах моей мечты, а ты желаешь мне счастья. Как мне его получить? Когда найдешь ответ, приходи сюда и расскажи мне. Я никуда не уйду.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.4 6.6 12.0 12.1 12.2 27.0
  SAY #42889 /* ~Я буду здесь, сидеть на обгоревших руинах своей мечты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.5
  SAY #42921 /* ~Найди все три реликвии, и ты не пожалеешь об этом. И ты получишь бесплатную комнату и в добавок питание на всю жизнь.~ */
  IF ~~ THEN REPLY #42922 /* ~Я сделаю всё возможное, чтобы вернуть их тебе.~ */ DO ~AddJournalEntry(49289,QUEST)
SetGlobal("bd_122_accepted","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #42923 /* ~Достойная награда! Я сделаю всё, что в моих силах.~ */ DO ~AddJournalEntry(49289,QUEST)
SetGlobal("bd_122_accepted","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #42924 /* ~Я ничего не обещаю, но могу поискать эти предметы, если это будет мне выгодно.~ */ DO ~AddJournalEntry(49289,QUEST)
SetGlobal("bd_122_accepted","global",1)
~ GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 6.3
  SAY #49365 /* ~Не торопись. Я особенно не надеюсь. Ложная надежда, это всё, чем ты меня кормишь. Ложная надежда.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 1.0
  SAY #42925 /* ~Не могу поверить в это. Я был уверен, что бандиты убьют тебя в лесу.~ */
  IF ~~ THEN REPLY #42926 /* ~Меня не так легко победить.~ */ GOTO 15
  IF ~~ THEN REPLY #42927 /* ~Ценю твое доверие. А что насчет моей награды?~ */ GOTO 17
  IF ~~ THEN REPLY #42928 /* ~Однако это я совершил<PRO_HIMHER> убийство.~ */ GOTO 15
  IF ~~ THEN REPLY #42929 /* ~Я отыскал<PRO_HIMHER> все три, но думаю, что оставлю их себе. Потом продам их за несколько золотых на ближайшем рынке, который попадется мне на пути.~ */ GOTO 30
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.2
  SAY #42930 /* ~Ты действительно спасите<PRO_SONDAUGHTER>, <PRO_SIRMAAM>. Вот, пожалуйста, возьми этот дротик в знак моей благодарности. Я думал использовать его, чтобы покончить с собой... но, благодаря тебе, у меня есть причина жить.~ */
  IF ~~ THEN REPLY #42931 /* ~Спасибо.~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 21
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #42932 /* ~Дротик? И всё? Я вернул<PRO_HIMHER> тебе бесценные реликвии, и дротик — это всё, что я получаю за свои старания?~ */ DO ~GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 18
  IF ~  !CheckStatGT(Player1,12,CHR)
~ THEN REPLY #42932 /* ~Дротик? И всё? Я вернул<PRO_HIMHER> тебе бесценные реликвии, и дротик — это всё, что я получаю за свои старания?~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 20
  IF ~  CheckStatGT(Player1,12,STR)
~ THEN REPLY #42933 /* ~Для начала дротик подойдет. Что еще ты можешь мне дать?~ */ DO ~GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 19
  IF ~  !CheckStatGT(Player1,12,STR)
~ THEN REPLY #42933 /* ~Для начала дротик подойдет. Что еще ты можешь мне дать?~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 20
  IF ~  Race(Player1,HALFLING)
~ THEN REPLY #42934 /* ~Несомненно, мой собрат-полурослик найдет способ отблагодарить меня чем-нибудь еще?~ */ DO ~GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.5 17.5
  SAY #42935 /* ~Думаю, нам нужно держаться вместе. Как насчет того, чтобы взять одну из моих реликвий?~ */
  IF ~~ THEN REPLY #42936 /* ~Я возьму зеркало.~ */ DO ~TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42937 /* ~Плащ, пожалуйста. Я буду носить его с гордостью.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42938 /* ~Тогда давай мне щит.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
~ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 14.1 32.0
  SAY #42939 /* ~Вот, возьми этот дротик. В отчаянии я думал покончить с собой с помощью него... теперь это кажется пустяком. Ты найдешь ему лучшее применение.~ */
  IF ~~ THEN REPLY #42940 /* ~Спасибо.~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 21
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #42941 /* ~Дротик? Я рискую жизнью и конечностями, чтобы достать твои бесценные реликвии, а это моя награда?~ */ DO ~DestroyItem("dagg15")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 18
  IF ~  !CheckStatGT(Player1,12,CHR)
~ THEN REPLY #42941 /* ~Дротик? Я рискую жизнью и конечностями, чтобы достать твои бесценные реликвии, а это моя награда?~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
DestroyItem("dagg15")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 20
  IF ~  CheckStatGT(Player1,12,STR)
~ THEN REPLY #42942 /* ~Надеюсь, ты предложишь больше, чем это, за мои усилия. Ты думаешь, что сейчас у тебя тяжелая жизнь? Поверь мне, что я могу сделать ее намного, намного тяжелее.~ */ DO ~DestroyItem("dagg15")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 19
  IF ~  !CheckStatGT(Player1,12,STR)
~ THEN REPLY #42942 /* ~Надеюсь, ты предложишь больше, чем это, за мои усилия. Ты думаешь, что сейчас у тебя тяжелая жизнь? Поверь мне, что я могу сделать ее намного, намного тяжелее.~ */ DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
DestroyItem("dagg15")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 20
  IF ~  Race(Player1,HALFLING)
~ THEN REPLY #42943 /* ~Несомненно, мой собрат-полурослик найдет способ отблагодарить меня чем-нибудь еще?~ */ DO ~GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
~ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 15.1 17.1
  SAY #42944 /* ~Хорошо, хорошо. Я тебя понял. За твою помощь ты можешь взять одну из реликвий.~ */
  IF ~~ THEN REPLY #42945 /* ~Я возьму зеркало.~ */ DO ~TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42946 /* ~Плащ, пожалуйста.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42947 /* ~Тогда давай мне щит.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
~ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 15.3 17.3
  SAY #42948 /* ~Сначала освободители, теперь ты. Это безусловно порочный мир. Хорошо, возьми одну из реликвий. Этого будет достаточно?~ */
  IF ~~ THEN REPLY #42949 /* ~Я возьму зеркало.~ */ DO ~TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42950 /* ~Этот плащ будет хорошо смотреться на моих плечах.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdshld02")
~ GOTO 21
  IF ~~ THEN REPLY #42951 /* ~Тогда давай мне щит.~ */ DO ~TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
~ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 15.2 15.4 17.2 17.4
  SAY #42952 /* ~Я не знаю, заметил<PRO_HIMHER> ли ты, но мой дом и всё, что у меня было, СГОРЕЛО. Я ничего больше не могу дать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_all_three_items","LOCALS",1)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 15.0 16.0 16.1 16.2 17.0 18.0 18.1 18.2 19.0 19.1 19.2 20.0 29.0
  SAY #42953 /* ~Мне пора идти... если повезет, я догоню ее прежде, чем она уйдет слишком далеко. Надеюсь, она примет меня обратно.~ */
  IF ~~ THEN REPLY #42954 /* ~Удачи, Такос.~ */ GOTO 24
  IF ~~ THEN REPLY #42955 /* ~Ее уход посреди трагедии выглядит как равнодушие. Ты уверен, что хочешь, чтобы она вернулась?~ */ GOTO 22
  IF ~~ THEN REPLY #42956 /* ~Надежда — утешение слабака. Требуй, чтобы она вернулась.~ */ GOTO 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #42957 /* ~Я кое-что знаю о капризах любви. Несколько стихотворений, возможно, помогут тебе вернуть ее обратно. Я как раз знаю подходящий стих...~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #42958 /* ~Это не первый раз, когда она уходит после того, как таверну сжигают. Мы помиримся снова.~ */
  IF ~~ THEN REPLY #42959 /* ~Как скажешь. Удачи, Такос.~ */ GOTO 24
  IF ~~ THEN REPLY #42960 /* ~Ну ладно, ух... Думаю, я лучше тогда пойду.~ */ GOTO 24
  IF ~~ THEN REPLY #42961 /* ~Что ж, я пойду.~ */ GOTO 24
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #42962 /* ~Ты бы завоевал ее быстрее с помощью поэзии. Я как раз знаю подходящий стих...~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 21.3 22.3
  SAY #42963 /* ~Это должно сработать! У меня тут осталась парочка зелий, которые не сгорели. Вот, прими их и мою благодарность.~ */
  IF ~  RandomNum(3,1)
~ THEN DO ~GiveItemCreate("potn10",LastTalkedToBy,0,0,0)
GiveItemCreate("potn17",LastTalkedToBy,0,0,0)
GiveItemCreate("potn19",LastTalkedToBy,0,0,0)
~ GOTO 24
  IF ~  RandomNum(3,2)
~ THEN DO ~GiveItemCreate("potn08",LastTalkedToBy,0,0,0)
GiveItemCreate("potn09",LastTalkedToBy,0,0,0)
GiveItemCreate("potn28",LastTalkedToBy,0,0,0)
~ GOTO 24
  IF ~  RandomNum(3,3)
~ THEN DO ~GiveItemCreate("potn03",LastTalkedToBy,0,0,0)
GiveItemCreate("potn36",LastTalkedToBy,0,0,0)
GiveItemCreate("potn39",LastTalkedToBy,0,0,0)
~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 21.0 21.2 22.0 22.1 22.2 23.0 23.1 23.2
  SAY #42964 /* ~Я иду, любовь моя!~ */
  IF ~~ THEN DO ~AddJournalEntry(49292,QUEST_DONE)
AddexperienceParty(3000)
EscapeArea()
~ EXIT
  IF ~  Global("bd_all_three_items","LOCALS",1)
~ THEN DO ~SetGlobal("bd_ach_halfling_treasures","GLOBAL",1)
AddJournalEntry(49292,QUEST_DONE)
AddexperienceParty(3000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 1.1 1.2 1.3 1.4 1.5 1.6
  SAY #46388 /* ~Сколько ты отыскал<PRO_HIMHER>?~ */
  IF ~  PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #46389 /* ~Один.~ */ GOTO 26
  IF ~  !PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #46389 /* ~Один.~ */ GOTO 26
  IF ~  !PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #46389 /* ~Один.~ */ GOTO 26
  IF ~  PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
!PartyHasItem("bdshld02")
~ THEN REPLY #46390 /* ~Два.~ */ GOTO 27
  IF ~  PartyHasItem("bdmirr01")
!PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #46390 /* ~Два.~ */ GOTO 27
  IF ~  !PartyHasItem("bdmirr01")
PartyHasItem("bdclck04")
PartyHasItem("bdshld02")
~ THEN REPLY #46390 /* ~Два.~ */ GOTO 27
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1 25.2
  SAY #46391 /* ~Ну, продолжай искать! Остальные должны быть где-то рядом!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.3 25.4 25.5
  SAY #42965 /* ~Ну, продолжай искать! Последняя где-то рядом!~ */
  IF ~~ THEN REPLY #42966 /* ~Я посмотрю, что можно сделать.~ */ GOTO 11
  IF ~  Race(Player1,HALFLING)
~ THEN REPLY #42967 /* ~У меня нет времени. Разве ты не можешь взять только две, мой собрат-полурослик?~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.1
  SAY #42968 /* ~А, понятно. У тебя есть дела поважнее, чем помогать «собрату-полурослику», чья жизнь сгорела дотла. Я знаю каково это. Ладно.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #42969 /* ~Вот, возьми этот дротик. В отчаянии я думал покончить с собой с помощью него. Пожалуй, ты найдешь ему лучшее применение.~ */
  IF ~~ THEN DO ~SetGlobal("bd_all_three_items","LOCALS",1)
DestroyItem("dagg15")
GiveItemCreate("BDDART01",LastTalkedToBy,0,0,0)
TakePartyItem("bdmirr01")
TakePartyItem("bdclck04")
TakePartyItem("bdshld02")
~ GOTO 21
END

IF ~~ THEN BEGIN 30 // from: 14.3
  SAY #42970 /* ~Боги! Ты ХУЖЕ освободителей. Ты снова здесь, чтобы поиздеваться надо мной? Да что ты за <PRO_RACE>?~ */
  IF ~~ THEN REPLY #42971 /* ~Я всего-лишь хотел<PRO_HIMHER> увидеть твое выражение лица. Вот, забирай реликвии.~ */ GOTO 32
  IF ~~ THEN REPLY #42972 /* ~Такой <PRO_RACE>, что превратит тебя в кусок мяса, если скажешь еще хоть слово.~ */ GOTO 31
  IF ~~ THEN REPLY #42973 /* ~Моя находка — моя заслуга. Здесь больше не о чем говорить.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.1 30.2
  SAY #42974 /* ~Они мои! Я заберу их с твоего трупа, если понадобится!~ */
  IF ~~ THEN DO ~SetGlobal("bd_122_accepted","global",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 30.0
  SAY #49366 /* ~Ну, не могу сказать, что я ценю твоё чувство юмора, но я ценю, что ты вернул их мне.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 33 // from: 1.7
  SAY #49367 /* ~Ах, всё отлично. Я просто лежу здесь, в руинах и пепле. Пытаюсь придумать причину, чтобы продолжать жить дальше.~ */
  IF ~~ THEN EXIT
END
