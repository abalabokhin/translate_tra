// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKHARMY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKHARMY~

IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #64250 /* ~На помощь! Выпусти нас отсюда! НА ПОМОЩЬ!~ [BD64250] */
  IF ~~ THEN REPLY #64251 /* ~Ты кто?~ */ GOTO 1
  IF ~~ THEN REPLY #64252 /* ~Ты, кажется, попал впросак.~ */ GOTO 1
  IF ~~ THEN REPLY #64253 /* ~На тебе форма освободителя. Зачем мне тебе помогать? Более того, мне следует убить тебя на месте.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64254 /* ~Я рядовой Освободительного похода Кехерем. Мы выполняли важное задание, но эти проклятые культисты схватили нас. На помощь!~ [BD64254] */
  IF ~~ THEN REPLY #64255 /* ~Как мне тебя освободить?~ */ GOTO 3
  IF ~  Global("bd_bridgefort_saved","GLOBAL",1)
~ THEN REPLY #67297 /* ~Освободительный поход потерпел поражение. Я разгромил их, а выжившие отступили.~ */ GOTO 4
  IF ~  OR(2)
Global("bd_bridgefort_surrendered","GLOBAL",1)
Global("bd_bridgefort_sabotaged","GLOBAL",1)
~ THEN REPLY #67298 /* ~Освободительный поход захватил Бриджфорт. На данный момент Освободительный поход победил.~ */ GOTO 5
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #64256 /* ~Я буду рад освободить тебя, если ты поможешь мне вступить в ряды освободителей.~ */ GOTO 2
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #64257 /* ~Эти шипы в полу предназначены для того, чтобы проткнуть вас. Одно нажатие на рычаг, и я избавлю мир от трёх освободителей. А твоим друзьям я скажу, что вас убили культисты.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.3
  SAY #69700 /* ~Я могу это сделать! Мой дядя Харм, он может сопроводить тебя внутрь. Я позабочусь об этом, только вытащи меня отсюда.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #64258 /* ~Здесь должен быть где-то ключ! Я видел большую женщину, возможно, ключ у неё. Освободи нас, и я сделаю все, что ты скажешь!~ [BD64258] */
  IF ~~ THEN DO ~AddJournalEntry(67302,QUEST_DONE)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
~ EXIT
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN DO ~AddJournalEntry(64443,QUEST)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #67299 /* ~Что? Это невозможно! Никто не мог победить Освободительный поход. Выпустите нас, чтобы мы сами могли убедиться.~ [BD67299] */
  IF ~~ THEN DO ~AddJournalEntry(67302,QUEST_DONE)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2
  SAY #67300 /* ~Я знал, что мы победим! Ха! Вот что вы получаете за бардак с Освободительным походом. Выпустите нас отсюда, и мы присоединимся к остальным силам.~ [BD67300] */
  IF ~~ THEN DO ~AddJournalEntry(67302,QUEST_DONE)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.4
  SAY #64259 /* ~НЕТ! Нет! Нет, не делай этого!~ [BD64259] */
  IF ~~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN EXTERN ~BDRASAAJ~ 16
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #64262 /* ~Освободи нас, пожалуйста! Я сделаю всё, что ты скажешь, если поможешь.~ [BD64262] */
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN DO ~AddJournalEntry(64443,QUEST)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
ActionOverride(Player1,RemovePaladinHood())
~ EXIT
  IF ~  Class(Player1,RANGER)
~ THEN DO ~AddJournalEntry(64443,QUEST)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
ActionOverride(Player1,RemoveRangerHood())
~ EXIT
  IF ~~ THEN DO ~AddJournalEntry(64443,QUEST)
SetGlobal("bd_sdd201_missing_keherram","GLOBAL",1)
~ EXIT
END

IF ~  Global("bd_sdd201_missing_door","GLOBAL",1)
!GlobalLT("bd_plot","global",250)
~ THEN BEGIN 8 // from: 10.0
  SAY #67301 /* ~Спасибо, незнакомец!~ [BD67301] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd201_missing_door","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdsdd201",FALSE)
~ EXIT
END

IF ~  Global("bd_sdd201_missing_door","GLOBAL",1)
GlobalLT("bd_plot","global",250)
~ THEN BEGIN 9 // from: 10.1
  SAY #64270 /* ~Спасибо! Найди моего дядю Харма в походном лагере. Я уверен, что он наградит тебя за твоё доброе дело! Мы возвращаемся туда немедленно.~ [BD64270] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd201_missing_door","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdsdd201",FALSE)
~ EXIT
END

IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #64263 /* ~Освободи нас, пожалуйста!~ [BD64263] */
  IF ~  !GlobalLT("bd_plot","global",250)
PartyHasItem("BDKEY11")
~ THEN REPLY #64264 /* ~Я нашёл ключ. Вот, вы свободны.~ */ GOTO 8
  IF ~  GlobalLT("bd_plot","global",250)
PartyHasItem("BDKEY11")
~ THEN REPLY #64264 /* ~Я нашёл ключ. Вот, вы свободны.~ */ GOTO 9
  IF ~~ THEN REPLY #64265 /* ~Я всё ещё ищу ключ. Сидите тихо, пока я не вернусь.~ */ GOTO 11
  IF ~~ THEN REPLY #64266 /* ~Я об этом подумаю.~ */ GOTO 11
  IF ~  GlobalLT("bd_plot","global",250)
~ THEN REPLY #64267 /* ~Я решил - вас лучше убить. Похоже, эти шипы под клеткой установлены для того, чтобы проткнуть вас. Одно нажатие на рычаг, и я уменьшу число освободителей на три. А им я просто скажу, что вас убили культисты.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.2 10.3
  SAY #64268 /* ~Быстрее!~ [BD64268] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.4
  SAY #64269 /* ~Нет! Не делай этого, пожалуйста! Позволь нам просто уйти.~ [BD64269] */
  IF ~  Class(Player1,PALADIN)
!Kit(Player1,Blackguard)
~ THEN DO ~ActionOverride(Player1,RemovePaladinHood())
~ EXIT
  IF ~  Class(Player1,RANGER)
~ THEN DO ~ActionOverride(Player1,RemoveRangerHood())
~ EXIT
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd2000")
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN BEGIN 13 // from:
  SAY #64013 /* ~Эй, это ты! Еще раз спасибо за моё освобождение. Теперь меня не пустят в патруль в течение месяца, и я думаю, что это к лучшему.~ */
  IF ~~ THEN EXIT
END
