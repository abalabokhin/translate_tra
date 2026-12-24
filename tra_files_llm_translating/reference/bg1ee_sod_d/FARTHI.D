// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FARTHI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FARTHI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("Kaishas1","GLOBAL",0)
Global("FarDoll","GLOBAL",0)
Global("FarTalk","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21079 /* ~А ты не из мелких. Кайшас знает, что ты здесь? Тебе нужно повидаться с ней.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27052 /* ~Таинственный остров
Местные жители советуют мне сначала поговорить с их предводительницей, прежде чем бродить в округе.~ */ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 14 13 12 11 10 9 even though they appear after this state */
~  Global("Kaishas1","GLOBAL",1)
Global("FarDoll","GLOBAL",0)
Global("FarTalk","GLOBAL",0)
Global("GotDoll","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #21080 /* ~Меня зовут Фартинг. Мне еще только пять. Через несколько лет папа разрешит мне охотиться. А тебе можно охотиться?~ */
  IF ~~ THEN REPLY #21089 /* ~Нет, мне всего три, поэтому мне разрешают только ловить рыбу и играть в куклы.~ */ DO ~SetGlobal("FarTalk","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21090 /* ~Конечно, девочка. Я могу охотиться, когда захочу.~ */ DO ~SetGlobal("FarTalk","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #21091 /* ~Я считаю, что животных нужно любить и ухаживать за ними, а не охотиться на них и убивать.~ */ DO ~SetGlobal("FarTalk","GLOBAL",2)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #21081 /* ~Так же, как и мне! Если хочешь, мы можем дружить. Я потеряла свою куклу в лесу. Привратник не дает мне пойти туда и найти ее. Можешь принести ее мне?~ */
  IF ~~ THEN REPLY #21092 /* ~Если она попадется мне во время путешествий, я принесу ее.~ */ DO ~SetGlobal("FarDoll","GLOBAL",1)
~ UNSOLVED_JOURNAL #27070 /* ~Кукла Фартинг
Если я обнаружу где-нибудь на острове куклу, мне нужно будет вернуть ее девочке по имени Фартинг. Она разрешила мне поиграть по пути с этой куклой.~ */ GOTO 5
  IF ~~ THEN REPLY #21093 /* ~У меня есть более важные дела, девочка.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #21082 /* ~Везет тебе. Ты мне не нравишься.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #21083 /* ~Чудачина, ты. Что же мы тогда будем есть?~ */
  IF ~~ THEN REPLY #21094 /* ~В Шааре есть зачарованный куст, на котором растут странные и удивительные плоды под названием фрукты тофу. А если они тебе не понравятся, есть еще загадочный кускус и священные бобовые ростки. Эти и другие изумительные, нежнейшие продукты ждут тех, кто откажется вкушать плоть невинных животных.~ */ GOTO 7
  IF ~~ THEN REPLY #21098 /* ~Овощи и, наверное, немного рыбы, вот и всё.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0 14.0
  SAY #21084 /* ~Спасибо тебе. Можешь поиграть с моей куклой на обратном пути, если захочешь.~ */
  IF ~~ THEN REPLY #22190 /* ~Спасибо, обязательно.~ */ DO ~SetGlobal("FarDoll","GLOBAL",1)
~ UNSOLVED_JOURNAL #27070 /* ~Кукла Фартинг
Если я обнаружу где-нибудь на острове куклу, мне нужно будет вернуть ее девочке по имени Фартинг. Она разрешила мне поиграть по пути с этой куклой.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.1 14.1
  SAY #21085 /* ~Ты злюка. Ты мне не нравишься.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0 4.1
  SAY #21086 /* ~Какие-то глупости ты говоришь.~ */
  IF ~~ THEN DO ~SetGlobal("FarTalk","GLOBAL",2)
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 14 13 12 11 10 9 even though they appear after this state */
~  Global("FarTalk","GLOBAL",2)
Global("FarDoll","GLOBAL",0)
!Dead("karoug")
~ THEN BEGIN 8 // from:
  SAY #21087 /* ~Я с тобой не разговариваю.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  PartyHasItem("misc1g")
~ THEN BEGIN 9 // from:
  SAY #21099 /* ~Спасибо за мою куклу! Я так рада, что тебе удалось найти ее... Я хочу обнять тебя и... э-э... погладить и всё такое. Пока, пока.~ */
  IF ~~ THEN DO ~SetGlobal("GotDoll","GLOBAL",1)
TakePartyItem("misc1g")
AddexperienceParty(1400)
EraseJournalEntry(27070)
~ SOLVED_JOURNAL #27071 /* ~Кукла Фартинг
Фартинг очень обрадовалась возвращению своей куклы.~ */ EXIT
END

IF WEIGHT #2 ~  Dead("karoug")
Global("GotDoll","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #21103 /* ~Тебе удалось убить злодеев и забрать у них мою куклу. Ух ты, теперь все узнают о твоем героическом поступке.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27072 /* ~Таинственный остров
Фартинг немного обрадовалась тому, что я убил Каруга и его стаю. Она была совершенно спокойна, хотя я даже не знаю, как она могла настолько привыкнуть к насилию, живя в этом спокойном месте.~ */ EXIT
END

IF WEIGHT #3 ~  Dead("karoug")
!PartyHasItem("misc1g")
~ THEN BEGIN 11 // from:
  SAY #22191 /* ~Тебе удалось убить злодеев... это был действительно геройский поступок!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27072 /* ~Таинственный остров
Фартинг немного обрадовалась тому, что я убил Каруга и его стаю. Она была совершенно спокойна, хотя я даже не знаю, как она могла настолько привыкнуть к насилию, живя в этом спокойном месте.~ */ EXIT
END

IF WEIGHT #4 ~  Global("GotDoll","GLOBAL",1)
!Dead("karoug")
~ THEN BEGIN 12 // from:
  SAY #21088 /* ~Спасибо тебе за мою куклу!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("FarDoll","GLOBAL",1)
!Dead("karoug")
~ THEN BEGIN 13 // from:
  SAY #22192 /* ~Пожалуйста, найди мою куклу. Я потеряла ее где-то в лесу. Теперь с ней, наверное, играет какое-нибудь чудище!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  Global("FarTalk","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #23307 /* ~Мы можем дружить, если хочешь. Я потеряла свою куклу в лесу. Привратник не дает мне пойти туда и найти ее. Можешь принести ее мне?~ */
  IF ~~ THEN REPLY #23308 /* ~Если она попадется мне во время путешествий, я принесу ее.~ */ DO ~SetGlobal("FarDoll","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #23309 /* ~У меня есть более важные дела, девочка.~ */ GOTO 6
END
