// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGUAR20.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGUAR20~

IF ~  GlobalLT("bd_sdd201_missing_patrol","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #64187 /* ~Стой! Кто идёт?~ */
  IF ~  Global("BD_PLAY_ONCE","LOCALS",0)
~ THEN REPLY #65492 /* ~Ты... ты не узнаёшь меня?~ */ DO ~SetGlobal("BD_PLAY_ONCE","LOCALS",1)
~ GOTO 1
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64188 /* ~Это я, <CHARNAME>, герой Врат Балдура.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 2
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64189 /* ~Всего лишь я.~ */ GOTO 13
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64457 /* ~Я ищу человека по имени Харм. Кехерем сказал, что я могу найти его здесь в лагере.~ */ GOTO 25
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64190 /* ~Ваш патруль был спасён и должен был уже вернуться.~ */ GOTO 23
  IF ~  GlobalGT("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64191 /* ~К сожалению, не Кехерем. Я нашёл ваших пропавших солдат. У них ничего не вышло.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 17
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64192 /* ~Скромный паломник, который прошёл долгий путь, чтобы присоединиться к делу Сияющей Леди.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #64193 /* ~Я такой-же освободитель, прибыл с сообщением для командира лагеря. Впусти меня.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 20
  IF ~  GlobalLT("bd_sdd201_missing_patrol","GLOBAL",2)
~ THEN REPLY #64194 /* ~Мое имя не имеет значения. Я хочу пройти в лагерь.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65493 /* ~А я должен? Твой портрет среди разыскиваемых, или что-то ещё? Хе, эти картинки такие плохие, что на них родную маму не узнаешь. Так кто ты?~ */
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64188 /* ~Это я, <CHARNAME>, герой Врат Балдура.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 2
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64189 /* ~Всего лишь я.~ */ GOTO 13
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64457 /* ~Я ищу человека по имени Харм. Кехерем сказал, что я могу найти его здесь в лагере.~ */ GOTO 25
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64190 /* ~Ваш патруль был спасён и должен был уже вернуться.~ */ GOTO 23
  IF ~  GlobalGT("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64191 /* ~К сожалению, не Кехерем. Я нашёл ваших пропавших солдат. У них ничего не вышло.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 17
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
~ THEN REPLY #64192 /* ~Скромный паломник, который прошёл долгий путь, чтобы присоединиться к делу Сияющей Леди.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #64193 /* ~Я такой-же освободитель, прибыл с сообщением для командира лагеря. Впусти меня.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 20
  IF ~~ THEN REPLY #64194 /* ~Мое имя не имеет значения. Я хочу пройти в лагерь.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #64195 /* ~Герой Врат Балдура? Да, а я Великая Герцогиня Джаннат. Свободен.~ */
  IF ~~ THEN REPLY #64196 /* ~Ты слишком быстро отвергаешь ценного потенциально союзника. Я хочу присоединиться к Освободительному походу.~ */ GOTO 4
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64458 /* ~Я ищу человека по имени Харм. Кехерем сказал, что я найду его здесь в лагере.~ */ GOTO 25
  IF ~~ THEN REPLY #64197 /* ~На самом деле я - такой-же освободитель, прибыл с пакетом для командира лагеря. Впусти меня.~ */ GOTO 20
  IF ~~ THEN REPLY #64198 /* ~Вау. Леди Джаннат реально сама себя отпустила.~ */ GOTO 3
  IF ~~ THEN REPLY #64199 /* ~Я не уйду. У меня дела в лагере.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.3
  SAY #64200 /* ~Да? Ну, считай, что тебе повезло. Леди Джаннат тебя тоже отпустит, если ты уйдешь ПРЯМО СЕЙЧАС.~ */
  IF ~~ THEN REPLY #64201 /* ~Ты меня прогоняешь? Я-то думал, Сияющая Леди принимает всех, кто хочет следовать за ней.~ */ GOTO 4
  IF ~~ THEN REPLY #64202 /* ~Кажется, мы пошли не с той ноги. Прости, я просто нервничаю. Я хочу присоединиться к Освободительному походу.~ */ GOTO 4
  IF ~~ THEN REPLY #64203 /* ~Ладно. Я ухожу.~ */ GOTO 11
END

IF ~~ THEN BEGIN 4 // from: 0.6 1.5 2.0 3.0 3.1 20.4 22.0
  SAY #64204 /* ~Ты опоздал. Каэлар принимает всех добросовестных людей в своё дело, но добросовестных трудно найти в последнее время.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 8.0
  SAY #64205 /* ~Многие уже пытались войти в лагерь под ложным предлогом, надеясь найти способ отвоевать Мост Боарескира. Баргест заявил, что никому, кто не проявил себя, не позволит сюда входить, пока Бриджфорт не падёт и запасы, хранящиеся там, не будут нашими.~ */
  IF ~~ THEN REPLY #64206 /* ~Но я хочу служить Освободительному походу. Должен же быть какой-то способ присоединиться.~ */ GOTO 9
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",3)
~ THEN REPLY #64634 /* ~Я нашёл группу освободителей в соседнем храме. Все они мертвы. Эта новость доказывает мою ценность?~ */ GOTO 6
  IF ~~ THEN REPLY #64207 /* ~Как я могу проявить себя перед этим Баргестом?~ */ GOTO 9
  IF ~~ THEN REPLY #64208 /* ~Так ты говоришь, никто, кроме Баргеста, не обладает полномочиями пропустить меня в лагерь?~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #64635 /* ~Это, должно быть, пропавший патруль Кехерема. У тебя есть доказательство их смерти?~ */
  IF ~  PartyHasItem("bdmisc52")
~ THEN REPLY #64636 /* ~Да, у меня есть этот значок.~ */ GOTO 18
  IF ~~ THEN REPLY #64637 /* ~Об этом я не подумал. Я вернусь к телам и принесу доказательство.~ */ GOTO 7
  IF ~~ THEN REPLY #64638 /* ~Моего слова должно быть достаточно.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.1 6.2 17.1
  SAY #64639 /* ~Мне нужны доказательства, чтобы позволить тебе войти. Принеси его значок, и мы поговорим.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd201_missing_keherram","GLOBAL",4)
AddJournalEntry(64641,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.8 1.7 2.4
  SAY #64456 /* ~Хочешь вступить, да? Ты опоздал.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 5.0 5.2 5.3
  SAY #64209 /* ~На самом деле, лейтенант Харм - вот кто тебе нужен. Он отвечает за новобранцев. Племянник Харма, Кехерем, исчез со своим отрядом почти десять дней назад, когда искал Охранный камень, который может привести нас в Бриджфорт и позволить сломать их оборону.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 22.1
  SAY #64210 /* ~Харм довольно близок со своим племянником - как и все мы. Он хороший парень. Его ждёт большое будущее, если оно вообще его ждёт. Найди Кехерема, и Харм станет твоим другом. А дружба с Хармом - это единственная вещь, которая может привести тебя в этот лагерь в ближайшее время. Теперь иди. У меня достаточно отвлекающих факторов без твоей болтовни.~ */
  IF ~~ THEN DO ~AddJournalEntry(64440,QUEST)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",2)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 3.2 10.0 13.7 16.0 20.5 22.2
  SAY #64211 /* ~Да сияет на тебя свет.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_sdd201_missing_patrol","GLOBAL",2)
~ THEN BEGIN 12 // from:
  SAY #64211 /* ~Да сияет на тебя свет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 0.2 1.1
  SAY #64212 /* ~Тебе лучше уйти.~ */
  IF ~  !Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64213 /* ~Я надеялся, что ты передумал насчёт того, чтобы впустить меня.~ */ GOTO 14
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64213 /* ~Я надеялся, что ты передумал насчёт того, чтобы впустить меня.~ */ GOTO 24
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64214 /* ~Ваш патруль был спасен и должен был уже вернуться.~ */ GOTO 23
  IF ~  Global("bd_sdd201_missing_patrol","GLOBAL",0)
Global("bd_sdd201_missing_keherram","GLOBAL",2)
~ THEN REPLY #64458 /* ~Я ищу человека по имени Харм. Кехерем сказал, что я найду его здесь в лагере.~ */ GOTO 25
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",3)
~ THEN REPLY #64215 /* ~С сожалением говорю, что я нашёл твоих пропавших солдат. Они не справились.~ */ GOTO 17
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",4)
PartyHasItem("bdmisc52")
~ THEN REPLY #64640 /* ~Я принёс значок ваших пропавших освободителей. Они все убиты.~ */ GOTO 18
  IF ~  !Global("bd_sdd201_missing_patrol","GLOBAL",2)
~ THEN REPLY #64216 /* ~Когда мы в прошлый раз разговаривали, ты упомянул что-то о пропавших без вести освободителях, да? Расскажи мне о них.~ */ DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",2)
~ GOTO 15
  IF ~~ THEN REPLY #64217 /* ~И я ухожу.~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #64218 /* ~Единственное, что поможет тебе пройти сюда, это новый приказ Баргеста или лейтенанта Харма. Баргест не сдвинется с места, пока Бриджфорт не падёт, а Харм не хочет ни с кем разговаривать, пока его племянник не найден.~ */
  IF ~~ THEN REPLY #64219 /* ~Расскажи мне об этом пропавшем племяннике.~ */ GOTO 15
  IF ~~ THEN REPLY #64220 /* ~А если племянник будет найден кем-то? К примеру... мной.~ */ GOTO 16
  IF ~~ THEN REPLY #64221 /* ~Значит, я найду пропавшего юнца, если это единственный способ.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.6 14.0
  SAY #64222 /* ~До нас дошли слухи об Охранном камне, который может дать нам доступ в Бриджфорт. Отряд во главе с племянником лейтенанта Харма, Кехеремом, был послан, чтобы найти камень. С тех пор прошло больше недели. Они не вернулись.~ */
  IF ~~ THEN REPLY #64223 /* ~Если я найду ваших пропавших освободителей, этого будет достаточно, чтобы пропустить меня в лагерь?~ */ GOTO 16
  IF ~~ THEN REPLY #64224 /* ~Они вернутся. Скоро. Я сделаю это, обещаю.~ */ GOTO 16
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",3)
~ THEN REPLY #64225 /* ~Это потому, что они мертвы.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.1 14.2 15.0 15.1
  SAY #64226 /* ~Этого будет достаточно, чтобы получить аудиенцию с Хармом. Больше мне нечего тебе сказать. Теперь уходи.~ */
  IF ~~ THEN DO ~AddJournalEntry(64440,QUEST)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",2)
~ GOTO 11
END

IF ~~ THEN BEGIN 17 // from: 0.5 1.4 13.4 15.2
  SAY #64229 /* ~У тебя есть доказательства этого?~ */
  IF ~  PartyHasItem("bdmisc52")
~ THEN REPLY #64230 /* ~Да. Смотрите сюда, у меня есть значок Кехерема. Мне жаль, но у них ничего не получилось.~ */ GOTO 18
  IF ~~ THEN REPLY #64231 /* ~Нет. Разве моих слов не достаточно?~ */ GOTO 7
  IF ~  PartyHasItem("bdmisc52")
~ THEN REPLY #64232 /* ~Вот его окровавленный значок. Он не справился со своим заданием.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 6.0 13.5 17.0 17.2
  SAY #64233 /* ~О боги. Кехерем никогда не расставался со своим значком при жизни. Что с ними случилось?~ */
  IF ~~ THEN REPLY #64234 /* ~Они пошли служить Сияющей Леди. Остальное не важно.~ */ GOTO 19
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #64235 /* ~В храме было полно цирикистов, это место безумия и смерти. Керхерем доблестно сражался, но цирикисты схватили и посадили патруль в клетку с шипами в полу. Я вошёл в комнату слишком поздно - как раз в то время, чтобы увидеть, как шипы прокалывают всех в клетке. Я убил тех, кто лишил жизни Кехерема. Это всё, что я мог сделать.~ */ GOTO 19
  IF ~  !Class(Player1,BARD_ALL)
~ THEN REPLY #64236 /* ~Они добрались до разрушенного храма и обнаружили в нём жрецов Цирика. Цирикисты убили освободителей прежде, чем я мог спасти их.~ */ GOTO 19
  IF ~~ THEN REPLY #64237 /* ~Они мертвы, теперь ты это знаешь. Это всё, что имеет значение. Теперь дай мне поговорить с кем-то, кто имеет право пропустить меня за эти ворота.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1 18.2 18.3
  SAY #64238 /* ~Пусть свет сияет вечно над ними. Тебе следует поговорить с лейтенантом Хармом. Он дядя Кехерема, командира погибшего отряда. Ты найдёшь Харма в лагере.~ */
  IF ~~ THEN DO ~AddJournalEntry(64442,QUEST_DONE)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",3)
TakePartyItem("bdmisc52")
~ EXIT
  IF ~  Global("bd_sdd201_missing_keherram","GLOBAL",4)
~ THEN DO ~AddJournalEntry(64642,QUEST_DONE)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",3)
TakePartyItem("bdmisc52")
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 0.7 1.6 2.2
  SAY #64239 /* ~Ты не похож на освободителя. У тебя есть униформа? Значок?~ */
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #64240 /* ~Я был на секретной миссии. Очень важно, чтобы я поговорил с командиром.~ */ GOTO 21
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #64240 /* ~Я был на секретной миссии. Очень важно, чтобы я поговорил с командиром.~ */ GOTO 22
  IF ~  HasItemEquiped("bdchan03",Player1)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #64241 /* ~Видишь ли, моя униформа стала совсем грязной. Что касается значка, я потерял его во время выполнения моего задания. Теперь пропусти меня немедленно.~ */ GOTO 21
  IF ~  HasItemEquiped("bdchan03",Player1)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #64241 /* ~Видишь ли, моя униформа стала совсем грязной. Что касается значка, я потерял его во время выполнения моего задания. Теперь пропусти меня немедленно.~ */ GOTO 22
  IF ~~ THEN REPLY #64242 /* ~Я тебя просто проверял. На самом деле я бы хотел присоединиться к Освободительному походу.~ */ GOTO 4
  IF ~~ THEN REPLY #64243 /* ~Тогда я вернусь с доказательствами.~ */ GOTO 11
END

IF ~~ THEN BEGIN 21 // from: 20.0 20.2
  SAY #64244 /* ~Если ты настаиваешь, я вызову командира. Баргест оторвёт тебе голову, если у тебя для него ничего нет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd201_missing_patrol","GLOBAL",5)
StartCutSceneMode()
ClearAllActions()
SetGlobal("bd_munsch_plot","global",3)
ActionOverride("bdmunsch",JumpToPoint([2845.2860]))
ActionOverride("bdguar21",MoveToPoint([2775.2900]))
Wait(5)
Face(SE)
Wait(1)
ActionOverride("bdmunsch",MoveToPoint([2995.3050]))
ActionOverride("bdguar21",MoveToPoint([2930.3095]))
Wait(4)
EndCutSceneMode()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1 20.3
  SAY #64245 /* ~Тебе нельзя войти.~ */
  IF ~~ THEN REPLY #64246 /* ~Я пошутил, что я освободитель. На самом деле я хочу присоединиться.~ */ GOTO 4
  IF ~~ THEN REPLY #64247 /* ~Как мне поговорить с кем-нибудь?~ */ GOTO 10
  IF ~~ THEN REPLY #64248 /* ~Тогда - до свидания.~ */ GOTO 11
END

IF ~~ THEN BEGIN 23 // from: 0.4 1.3 13.2
  SAY #64249 /* ~Они вернулись, и Кехерем рассказал мне, кто их спас. Ты оказал большую услугу Освободительному походу - я уверен, что лейтенант Харм захочет тебя наградить. Ты найдёшь его в лагере. Пусть свет всегда над тобой сияет, друг.~ */
  IF ~~ THEN DO ~AddJournalEntry(64441,QUEST_DONE)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 13.1
  SAY #69699 /* ~Передумать? Почему я... Погоди. Ты тот, кто вывел наших людей из храма безумного бога, не так ли?~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 0.3 1.2 2.1 13.3 24.0
  SAY #64460 /* ~Ах, да, Кехерем говорил мне, что он обязан тебе своим спасением. Ты оказал добрую услугу Освободительному походу - я уверен, что лейтенант Харм щедро тебя наградит. Ты найдешь его за пределами лагеря. Пусть свет всегда озаряет тебя, друг.~ */
  IF ~~ THEN DO ~AddJournalEntry(64441,QUEST_DONE)
SetGlobal("bd_sdd201_missing_patrol","GLOBAL",3)
~ EXIT
END
