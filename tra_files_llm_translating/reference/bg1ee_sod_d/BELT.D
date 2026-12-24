// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BELT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BELT~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2282 /* ~Теперь, когда прибыли все гости, мы можем приступить к церемонии, которую вы все так долго ждали.~ */
  IF ~~ THEN EXTERN ~LIIA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2283 /* ~Был проведен подсчет голосов землевладельцев. Результат оказался почти единогласным.~ [BELTT04] */
  IF ~~ THEN EXTERN ~NOBLPA1~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2284 /* ~Не стоит волноваться, в свое время вы получите ответы на все ваши вопросы.~ [BELTT05] */
  IF ~~ THEN EXTERN ~NOBLPA1~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2285 /* ~Возможно, я мог бы добавить еще кое-что прежде, чем это обсуждение перерастет в бессмысленную перебранку. Мы собрались здесь затем, чтобы поприветствовать нового Великого Герцога, поэтому давайте не будем отвлекаться.~ [BELTT06] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2286 /* ~Представляю вам нового Великого Герцога, Саревока Анчева.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26871 /* ~Возвышение Саревока
Саревок был избран новым Великим Герцогом Врат Балдура. Это никому не сулит ничего хорошего.~ */ EXTERN ~SAREVO~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #2287 /* ~Подождите минутку. У вас нет прав принимать такие решения!~ [BELTT07] */
  IF ~~ THEN EXTERN ~NOBLPA3~ 2
END

IF ~  Dead("GDOPP7")
Dead("GDOPP71")
Dead("GDOPP72")
Dead("GDOPP73")
Dead("GDOPP74")
Dead("GDOPP75")
Global("SarevokBehavior","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #2288 /* ~Какое везение, что на нашей стороне оказалась столь храбрая личность, как ты. Могу ли я что-нибудь сделать для тебя в ответ?~ */
  IF ~  PartyHasItem("SCRL2K")
~ THEN REPLY #2295 /* ~У меня есть документы, взгляни. Саревок тот, кто пытался убить вас, организовал убийство Энтара и чуть не прикончил Эльтана.~ */ GOTO 7
  IF ~~ THEN REPLY #2297 /* ~Саревок планировал покушение на вас. Вы должны расправиться с ним, немедленно!~ */ GOTO 9
  IF ~  PartyHasItem("SCRL3F")
~ THEN REPLY #20705 /* ~У меня есть дневник Саревока! Взгляни на него! Саревок тот, кто пытался убить вас, организовал убийство Энтара и чуть не прикончил Эльтана!~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2 9.0 9.2
  SAY #2289 /* ~Я-то взгляну, но если ты ошибаешься, наказание за ложные обвинения будет очень суровым.~ */
  IF ~~ THEN EXTERN ~SAREVO~ 24
END

IF ~~ THEN BEGIN 8 // from:
  SAY #2290 /* ~Можешь идти.~ */
  IF ~~ THEN DO ~Wait(10)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.1
  SAY #2291 /* ~Ты не можешь просто так бросать обвинения в лицо Великому Герцогу. Есть ли у тебя какие-нибудь документы, подтверждающие твои слова?~ */
  IF ~  PartyHasItem("SCRL2K")
~ THEN REPLY #2298 /* ~Да, есть. Возьми и прочти их.~ */ GOTO 7
  IF ~~ THEN REPLY #2299 /* ~Нет.~ */ EXTERN ~SAREVO~ 25
  IF ~  PartyHasItem("SCRL3F")
~ THEN REPLY #20706 /* ~У меня его дневник! В нем есть всё, что тебе надо знать.~ */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #2292 /* ~Никого не трогать, пока я не закончу читать эти документы.~ */
  IF ~~ THEN EXTERN ~SAREVO~ 10
END

IF ~  Global("SarevokBehavior","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #2293 /* ~Думаю, в твоих интересах выследить и убить Саревока, пока он не сделал то же самое с тобой.~ */
  IF ~~ THEN REPLY #2300 /* ~Мне довелось повидать уже достаточно убийств.~ */ DO ~SetGlobal("DukeThanks","GLOBAL",1)
~ GOTO 14
  IF ~~ THEN REPLY #2301 /* ~Думаю, ты прав. Только нужно найти этого ублюдка.~ */ DO ~SetGlobal("DukeThanks","GLOBAL",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #2294 /* ~С помощью силы своего бога, я могу узнать его местонахождение. Подожди немного, и я скажу тебе, куда он отправился.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #20594 /* ~Он телепортировался в Гильдию Воров. Я перенесу тебя туда же. Там ты сможешь разыскать его и убить. Удачи.~ */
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
~ JOURNAL #20597 /* ~Распавшийся тандем
Белт определил, что Саревок телепортировался в Гильдию Воров. Он предложил мне выследить его и убить. Мне ничего не оставалось, как согласиться, что это мой единственный возможный вариант действий.~ */ EXIT
  IF ~  Global("bd_belt_liia","GLOBAL",1)
~ THEN DO ~ClearAllActions()
SetCutSceneLite(TRUE)
StartCutSceneEx("cutbelt",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.0
  SAY #20595 /* ~И всё-таки, я уверен, тебе полезно будет узнать, куда он телепортировался. Подожди пару секунд, с помощью силы своего бога я определю его местонахождение.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #20596 /* ~Он переместился в Гильдию Воров. С твоей стороны было бы разумно разыскать его и положить конец его злодеяниям. После всего, что тебе пришлось сделать ему, он наверняка только и ждет возможности отомстить.~ */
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
~ JOURNAL #20597 /* ~Распавшийся тандем
Белт определил, что Саревок телепортировался в Гильдию Воров. Он предложил мне выследить его и убить. Мне ничего не оставалось, как согласиться, что это мой единственный возможный вариант действий.~ */ EXIT
  IF ~  Global("bd_belt_liia","GLOBAL",1)
~ THEN EXIT
END
