// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FARMBR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FARMBR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #143 /* ~Пожалуйста, неужели никто не поможет мне? Кто-нибудь? Мне больше не к кому обратиться. Умоляю, <SIRMAAM>, помогите мне, пожалуйста. На моей ферме происходят странные вещи, а я уже не так силен, как прежде. Мне нечего предложить, и даже будь у меня что-нибудь, сомневаюсь, что это могло бы вам пригодиться. Пожалуйста.~ */
  IF ~~ THEN REPLY #147 /* ~Тебе больше не нужно просить помощь. Что я могу сделать?~ */ GOTO 6
  IF ~~ THEN REPLY #150 /* ~Я могу помочь, но тебе придется заплатить.~ */ GOTO 3
  IF ~~ THEN REPLY #153 /* ~Это не мое дело, старик.~ */ GOTO 4
END

IF WEIGHT #2 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #144 /* ~Неужели никто не поможет мне? Кто-нибудь? Мне больше не к кому обратиться. Пожалуйста, от тебя прямо веет молодостью и силой, не протянешь ли соседу руку помощи? На моей ферме что-то происходит, но я не могу позволить себе нанять помощников. Мне нечего предложить тебе, кроме благодарности.~ */
  IF ~~ THEN REPLY #148 /* ~Тебе больше не нужно просить помощь. Что я могу сделать?~ */ GOTO 6
  IF ~~ THEN REPLY #151 /* ~Я могу помочь, но тебе придется заплатить.~ */ GOTO 3
  IF ~~ THEN REPLY #154 /* ~Это не мое дело, старик.~ */ GOTO 4
END

IF WEIGHT #3 /* Triggers after states #: 13 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #145 /* ~Неужели никто не поможет мне? Кто-нибудь? Мне больше не к кому обратиться. Я не из тех, кто пользуется услугами наемников, да я и не могу себе этого позволить, но мне нужна помощь. Пожалуйста, ведь у тебя доброе сердце, ты поможешь старику?~ */
  IF ~~ THEN REPLY #149 /* ~Тебе больше не нужно просить помощь. Что я могу сделать?~ */ GOTO 6
  IF ~~ THEN REPLY #152 /* ~Я могу помочь, но тебе придется заплатить.~ */ GOTO 3
  IF ~~ THEN REPLY #155 /* ~Это не мое дело, старик.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.1
  SAY #146 /* ~Из-за этой проклятой нехватки железа мне пришлось расстаться с последними сбережениями, заплатив за ремонт плуга. У меня не осталось ничего, только мой сын Натан, а теперь и он пропал. Именем Чонтии, мне тяжело даже просто попросить помощи! Пожалуйста!~ */
  IF ~~ THEN REPLY #164 /* ~Тебе больше не нужно просить помощь. Что я могу сделать?~ */ GOTO 6
  IF ~~ THEN REPLY #165 /* ~Не трать слов понапрасну, я всё равно тебя не слушаю. Мне не интересно то, что не приносит денег.~ */ GOTO 4
  IF ~~ THEN REPLY #166 /* ~Это не мое дело, старик.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.2 2.2 3.1 3.2
  SAY #156 /* ~Ты не поможешь? Тогда больше не на что надеяться. Ничего не осталось...~ */
  IF ~~ THEN SOLVED_JOURNAL #27065 /* ~Пропавший сын фермера Бруна
На ферме к северу от гостиницы «Дружеская рука» один старик упрашивал меня помочь ему. Что-то связанное с исчезновением его сына. Это не стоило моего времени.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BrunQuest","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #157 /* ~Я ничего не могу сделать. Ничего...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.0 2.0 3.0
  SAY #158 /* ~О, во имя Великой Матери, спасибо тебе! Мой сын Натан и его друзья отправились на поиски пропавшего скота, а потом просто исчезли! Их нет уже несколько дней, и кто знает, что могло случиться, когда в округе столько бандитов. Не знаю, куда они направились, но я видел какие-то следы, ведущие на запад. Пожалуйста, найди Натана, я не смогу содержать ферму без его помощи.~ */
  IF ~~ THEN DO ~SetGlobal("BrunQuest","GLOBAL",1)
~ UNSOLVED_JOURNAL #27066 /* ~Пропавший сын фермера Бруна
К северу от гостиницы «Дружеская рука» фермер по имени Брун попросил меня найти его сына Натана. Он беспокоится, что мальчика могли поймать бандиты. Надо начать поиски к западу от фермы, Брун сказал, что видел какие-то странные следы в том направлении.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BrunQuest","GLOBAL",1)
Global("FoundNathan","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #161 /* ~Удалось найти моего сына? С ним всё в порядке?~ */
  IF ~~ THEN REPLY #159 /* ~Мне не удалось найти твоего сына, но я не остановлюсь, пока не сделаю это.~ */ GOTO 8
  IF ~~ THEN REPLY #160 /* ~Я не могу отыскать его. Это мне не под силу.~ */ GOTO 8
  IF ~  PartyHasItem("MISC67")
~ THEN REPLY #167 /* ~Боюсь, Натан мертв, сэр. Он погиб, защищая ферму от выводка странных существ.~ */ DO ~SetGlobal("FoundNathan","GLOBAL",1)
~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #162 /* ~Пожалуйста, продолжай поиски. Он где-то там, я должен знать, что с ним случилось.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #163 /* ~Нет, мой единственный сын... Это черный день. Он погиб ради этой фермы, но я слишком стар, чтобы содержать ее, и слишком беден, чтобы нанять для этого кого-то еще. Я потерял и его, и свою землю. По крайней мере, теперь я знаю. Спасибо тебе за помощь, но... сейчас я хочу побыть один.~ */
  IF ~~ THEN DO ~TakePartyItem("MISC67")
AddexperienceParty(500)
EraseJournalEntry(27066)
EraseJournalEntry(27067)
~ SOLVED_JOURNAL #27068 /* ~Пропавший сын фермера Бруна
По понятной причине фермер Брун был очень расстроен, получив тело своего сына, Натана. Возможно, я могу еще что-то для него сделать... но я не знаю что.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 12.0
  SAY #173 /* ~Ну, если это доставляет столько хлопот, наверное, я мог бы... взять себе. Спасибо. Не думаю, что еще когда-нибудь встречу кого-то, как ты.~ */
  IF ~~ THEN DO ~AddexperienceParty(1100)
ReputationInc(1)
~ SOLVED_JOURNAL #27069 /* ~Пропавший сын фермера Бруна
Я дал фермеру Бруну немного золота, но мне бы не хотелось, чтобы он считал это милостыней. Он очень гордый человек.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 12.2
  SAY #174 /* ~Спасибо, но нет. Я не возьму эту подачку. Я потерял многое, но не собственное достоинство.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BrunQuest","GLOBAL",1)
Global("FoundNathan","GLOBAL",1)
Global("GaveAnkheg","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #175 /* ~Что же мне делать?..~ */
  IF ~  PartyHasItem("RING19")
PartyGoldGT(99)
~ THEN REPLY #176 /* ~Брун, это было у тех существ. Здесь гораздо больше, чем мне нужно, да и не унести мне столько. Сделай одолжение, забери всё, ладно?~ */ DO ~TakePartyGold(100)
TakePartyItemNum("RING19",1)
SetGlobal("GaveAnkheg","GLOBAL",1)
~ GOTO 10
  IF ~  PartyGoldGT(99)
~ THEN REPLY #177 /* ~Брун, у меня есть всё, что нужно. По правде говоря, ты сделаешь мне одолжение, если заберешь эти лишние 100 золотых. Мне столько не утащить.~ */ DO ~TakePartyGold(100)
SetGlobal("GaveAnkheg","GLOBAL",1)
~ GOTO 15
  IF ~~ THEN REPLY #178 /* ~Эй, старик, я могу одолжить тебе немного золота, пока ты снова не встанешь на ноги.~ */ GOTO 11
  IF ~~ THEN REPLY #179 /* ~Похоже, не повезло тебе. До встречи.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 13 // from:
  SAY #6146 /* ~Я всего лишь простой фермер и почти ничего не знаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #8988 /* ~Мне не нужна помощь от таких, как ты.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.1
  SAY #173 /* ~Ну, если это доставляет столько хлопот, наверное, я мог бы... взять себе. Спасибо. Не думаю, что еще когда-нибудь встречу кого-то, как ты.~ */
  IF ~~ THEN DO ~AddexperienceParty(1000)
ReputationInc(1)
~ SOLVED_JOURNAL #27069 /* ~Пропавший сын фермера Бруна
Я дал фермеру Бруну немного золота, но мне бы не хотелось, чтобы он считал это милостыней. Он очень гордый человек.~ */ EXIT
END
