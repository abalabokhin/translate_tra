// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LIIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LIIA~

IF ~~ THEN BEGIN 0 // from:
  SAY #2262 /* ~Как вы все знаете, это особое событие для Врат Балдура. Пришла пора избрать нового Великого Герцога. Я не собираюсь преуменьшать ужас трагедии, который мы перенесли с потерей Энтара Сильвершилда, но сейчас не время предаваться горю.~ [LIIAJ01] */
  IF ~~ THEN EXTERN ~BELT~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2263 /* ~Найденные улики по делу об убийстве Энтара, похоже указывают на причастность Теневых Воров, но...~ [LIIAJ04] */
  IF ~~ THEN EXTERN ~NOBLPA3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2264 /* ~С вашего ПОЗВОЛЕНИЯ я продолжу... То, что мы обнаружили, чересчур бросается в глаза, возможно, нас намеренно хотели направить по ложному следу.~ [LIIAJ05] */
  IF ~~ THEN EXTERN ~NOBLPA1~ 2
END

IF ~  Dead("GDOPP7")
Dead("GDOPP71")
Dead("GDOPP72")
Dead("GDOPP73")
Dead("GDOPP74")
Dead("GDOPP75")
Global("SarevokBehavior","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #2265 /* ~Благодарю за спасение. Мы вечно будем тебе признательны. Могу ли я что-нибудь сделать для тебя в ответ?~ */
  IF ~  PartyHasItem("SCRL2K")
~ THEN REPLY #2273 /* ~У меня есть документы, взгляни. Саревок тот, кто пытался убить вас, организовал убийство Энтара и чуть не прикончил Эльтана.~ */ GOTO 4
  IF ~~ THEN REPLY #2275 /* ~Саревок планировал покушение на вас. Вы должны расправиться с ним, немедленно!~ */ GOTO 6
  IF ~  PartyHasItem("SCRL3F")
~ THEN REPLY #20707 /* ~Вот дневник Саревока! В нем есть всё, что тебе надо знать! Саревок тот, кто пытался убить вас, организовал убийство Энтара и чуть не прикончил Эльтана!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.2 6.2
  SAY #2266 /* ~Это серьезные обвинения. Позволь мне взглянуть на эти документы.~ */
  IF ~~ THEN EXTERN ~SAREVO~ 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2267 /* ~Если хочешь, можешь идти.~ */
  IF ~~ THEN DO ~Wait(10)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1
  SAY #2268 /* ~Ты говоришь о Великом Герцоге. Есть ли у тебя что-нибудь в подтверждение этих слов?~ */
  IF ~~ THEN REPLY #2276 /* ~Нет.~ */ EXTERN ~SAREVO~ 25
  IF ~  PartyHasItem("SCRL2K")
~ THEN REPLY #2277 /* ~Да, есть. Взгляни на эти документы.~ */ EXTERN ~SAREVO~ 9
  IF ~  PartyHasItem("SCRL3F")
~ THEN REPLY #20708 /* ~Вот дневник Саревока! В нем есть всё, что тебе надо знать! Саревок тот, кто пытался убить вас, организовал убийство Энтара и чуть не прикончил Эльтана!~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #2269 /* ~Я отменяю этот приказ. Ждите, пока я не закончу читать до конца.~ */
  IF ~~ THEN EXTERN ~SAREVO~ 10
END

IF ~  Global("SarevokBehavior","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #2270 /* ~Я хотела бы попросить тебя об одном одолжении. Кажется, ты знаешь Саревока лучше, чем кто-либо из нас. Ты можешь поймать его и положить конец его злодеяниям?~ */
  IF ~~ THEN REPLY #2278 /* ~Нет уж, дамочка, я еще хочу жить.~ */ DO ~SetGlobal("DukeThanks","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #2279 /* ~У меня с ним личные счеты, так что я с радостью его прикончу. Единственная проблема — это найти его.~ */ DO ~SetGlobal("DukeThanks","GLOBAL",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #2271 /* ~Это же в твоих интересах, в конце концов, он чуть было не погубил тебя.~ */
  IF ~~ THEN REPLY #2280 /* ~Ты уже слышала мой ответ.~ */ GOTO 12
  IF ~~ THEN REPLY #2281 /* ~Думаю, да, я могу за это взяться. Осталось только отыскать этого ублюдка.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.1
  SAY #2272 /* ~Я опытная волшебница и могу определить, куда маг Саревока перенес его. Если немного подождешь, я укажу тебе точное место.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #20590 /* ~Он со слугой телепортировался в Гильдию Воров, с какой целью, не могу сказать. Мне несложно будет телепортировать тебя туда же. Только стой спокойно, это может немного дезориентировать тебя в пространстве.~ */
  IF ~  Global("bd_belt_liia","GLOBAL",0)
~ THEN DO ~SetGlobal("bd_belt_liia","GLOBAL",1)
EraseJournalEntry(31465)
EraseJournalEntry(31466)
EraseJournalEntry(31467)
EraseJournalEntry(31468)
EraseJournalEntry(31469)
EraseJournalEntry(31470)
EraseJournalEntry(31471)
AddJournalEntry(31472,QUEST)
ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("cutbelt",FALSE)
~ JOURNAL #26872 /* ~Распавшийся тандем
Узнав, что Саревок телепортировался в Гильдию Воров, Лийя Джаннат предложила мне последовать за ним. Он никогда не оставит меня в покое, так что придется противостоять ему до конца, другого выбора у меня нет.~ */ EXIT
  IF ~  Global("bd_belt_liia","GLOBAL",1)
~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("cutbelt",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #20591 /* ~Что ж, даже если ты не собираешься преследовать его сейчас, возможно, ты займешься этим в будущем. Подожди минутку, и я определю для тебя его местонахождение.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #20592 /* ~М-м... он телепортировался в Гильдию Воров, с какой целью, не могу сказать. Хочу еще раз поблагодарить тебя за всё. Если в будущем тебе что-нибудь понадобится, буду рада помочь.~ */
  IF ~  Global("bd_belt_liia","GLOBAL",0)
~ THEN DO ~SetGlobal("bd_belt_liia","GLOBAL",1)
EraseJournalEntry(31465)
EraseJournalEntry(31466)
EraseJournalEntry(31467)
EraseJournalEntry(31468)
EraseJournalEntry(31469)
EraseJournalEntry(31470)
EraseJournalEntry(31471)
AddJournalEntry(31472,QUEST)
~ JOURNAL #26872 /* ~Распавшийся тандем
Узнав, что Саревок телепортировался в Гильдию Воров, Лийя Джаннат предложила мне последовать за ним. Он никогда не оставит меня в покое, так что придется противостоять ему до конца, другого выбора у меня нет.~ */ EXIT
  IF ~  Global("bd_belt_liia","GLOBAL",1)
~ THEN EXIT
END
