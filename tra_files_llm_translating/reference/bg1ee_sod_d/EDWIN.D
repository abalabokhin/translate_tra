// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EDWIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EDWIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 25 24 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
!InParty("DYNAHEIR")
~ THEN BEGIN 0 // from:
  SAY #613 /* ~Я волшебник Эдвин, и мне нужны твои услуги! (Да, это подходящий экземпляр.) Мне нужно убить одну ведьму, ведьму Динахейр. Она коварна, но с твоей помощью, думаю, трудностей не возникнет. Ты поможешь мне?~ */
  IF ~  Dead("Dynaheir")
~ THEN REPLY #32874 /* ~Про некую ведьму говоришь, значит? Ах, да. Она мертва.~ */ GOTO 30
  IF ~  !Dead("Dynaheir")
OR(2)
BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",1)
~ THEN REPLY #32875 /* ~Про некую ведьму говоришь, значит? Ах, да. Мне удалось спасти ее. А потом мы расстались.~ */ GOTO 29
  IF ~  !Dead("Dynaheir")
!BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",0)
~ THEN REPLY #792 /* ~Звучит как легкая задача. Я сделаю, о чём ты просишь.~ */ GOTO 8
  IF ~~ THEN REPLY #793 /* ~Я не собираюсь участвовать в твоих зверских планах!~ */ GOTO 7
  IF ~~ THEN REPLY #794 /* ~Почему ты желаешь смерти этой женщине? Мне что, нужно убить ее, не зная причины?~ */ GOTO 3
  IF ~~ THEN REPLY #795 /* ~Прежде чем я возьмусь за эту работу, хотелось бы знать, каково будет вознаграждение.~ */ GOTO 4
END

IF WEIGHT #3 /* Triggers after states #: 25 24 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
!InParty("DYNAHEIR")
~ THEN BEGIN 1 // from:
  SAY #614 /* ~(И с этим мне придется работать? Печально, но что поделаешь.) Я Эдвин, и мне нужны твои услуги. Это всего лишь простое задание, убить ведьму Динахейр. Ты возьмешься за эту работу?~ */
  IF ~  Dead("Dynaheir")
~ THEN REPLY #32874 /* ~Про некую ведьму говоришь, значит? Ах, да. Она мертва.~ */ GOTO 30
  IF ~  !Dead("Dynaheir")
OR(2)
BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",1)
~ THEN REPLY #32875 /* ~Про некую ведьму говоришь, значит? Ах, да. Мне удалось спасти ее. А потом мы расстались.~ */ GOTO 29
  IF ~  !Dead("Dynaheir")
!BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",0)
~ THEN REPLY #796 /* ~Звучит как легкая задача. Я сделаю, о чём ты просишь.~ */ GOTO 8
  IF ~~ THEN REPLY #797 /* ~Я не собираюсь участвовать в твоих зверских планах!~ */ GOTO 7
  IF ~~ THEN REPLY #800 /* ~Почему ты желаешь смерти этой женщине? Мне что, нужно убить ее, не зная причины?~ */ GOTO 3
  IF ~~ THEN REPLY #801 /* ~Прежде чем я возьмусь за эту работу, хотелось бы знать, каково будет вознаграждение.~ */ GOTO 4
END

IF WEIGHT #4 /* Triggers after states #: 25 24 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
!InParty("DYNAHEIR")
~ THEN BEGIN 2 // from:
  SAY #615 /* ~(Хм, не лучший экземпляр, но, пожалуй, именно «грубый подход» подойдет для моего плана.) Я хочу нанять тебя, чтобы убить коварного врага. Понимаешь? Она Динахейр. Она плохая. Ты убивать. Топни ногой один раз, если «да», дважды — если «нет».~ */
  IF ~  Dead("Dynaheir")
~ THEN REPLY #32874 /* ~Про некую ведьму говоришь, значит? Ах, да. Она мертва.~ */ GOTO 30
  IF ~  !Dead("Dynaheir")
OR(2)
BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",1)
~ THEN REPLY #32875 /* ~Про некую ведьму говоришь, значит? Ах, да. Мне удалось спасти ее. А потом мы расстались.~ */ GOTO 29
  IF ~  !Dead("Dynaheir")
!BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",0)
~ THEN REPLY #798 /* ~Звучит как легкая задача. Я сделаю, о чём ты просишь.~ */ GOTO 8
  IF ~~ THEN REPLY #799 /* ~Я не собираюсь участвовать в твоих зверских планах!~ */ GOTO 7
  IF ~~ THEN REPLY #802 /* ~Почему ты желаешь смерти этой женщине? Мне что, нужно убить ее, не зная причины?~ */ GOTO 3
  IF ~~ THEN REPLY #803 /* ~Прежде чем я возьмусь за эту работу, хотелось бы знать, каково будет вознаграждение.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.4 1.4 2.4 4.4
  SAY #616 /* ~Честно говоря, да. Это не твое дело. Тебе нужно лишь выполнить задание, не задавая вопросов. Каким будет твой ответ?~ */
  IF ~  Dead("Dynaheir")
~ THEN REPLY #32874 /* ~Про некую ведьму говоришь, значит? Ах, да. Она мертва.~ */ GOTO 30
  IF ~  !Dead("Dynaheir")
OR(2)
BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",1)
~ THEN REPLY #32875 /* ~Про некую ведьму говоришь, значит? Ах, да. Мне удалось спасти ее. А потом мы расстались.~ */ GOTO 29
  IF ~  !Dead("Dynaheir")
!BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",0)
~ THEN REPLY #804 /* ~Звучит как легкая задача. Я сделаю, о чём ты просишь.~ */ GOTO 8
  IF ~~ THEN REPLY #805 /* ~Я не собираюсь участвовать в твоих зверских планах!~ */ GOTO 7
  IF ~~ THEN REPLY #806 /* ~Я не буду ничего делать, пока не узнаю факты. Я отказываюсь.~ */ GOTO 6
  IF ~~ THEN REPLY #807 /* ~Прежде чем я возьмусь за эту работу, хотелось бы знать, каково будет вознаграждение.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.5 1.5 2.5 3.5
  SAY #617 /* ~Награда, которую я предлагаю, однозначно будет бесценной в твоем скудном представлении. Ты, либо берешься за работу, либо нет!~ */
  IF ~  Dead("Dynaheir")
~ THEN REPLY #32874 /* ~Про некую ведьму говоришь, значит? Ах, да. Она мертва.~ */ GOTO 30
  IF ~  !Dead("Dynaheir")
OR(2)
BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",1)
~ THEN REPLY #32875 /* ~Про некую ведьму говоришь, значит? Ах, да. Мне удалось спасти ее. А потом мы расстались.~ */ GOTO 29
  IF ~  !Dead("Dynaheir")
!BeenInParty("Dynaheir")
Global("DynaheirGone","GLOBAL",0)
~ THEN REPLY #809 /* ~Звучит как легкая задача. Я сделаю, о чём ты просишь.~ */ GOTO 8
  IF ~~ THEN REPLY #810 /* ~Я не собираюсь участвовать в твоих зверских планах!~ */ GOTO 7
  IF ~~ THEN REPLY #811 /* ~Почему ты желаешь смерти этой женщине? Мне что, нужно убить ее, не зная причины?~ */ GOTO 3
  IF ~~ THEN REPLY #813 /* ~Я не буду ничего делать, пока не узнаю, каково будет вознаграждение! Ищи себе другую марионетку!~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.5
  SAY #618 /* ~Вообще-то, хоть какая-то награда лучше, чем никакой. Не важно, поищу себе кого-нибудь, кто знает свое место.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27031)
EscapeArea()
~ SOLVED_JOURNAL #27032 /* ~Эдвин и Динахейр
Неподалеку от Нашкеля мне повстречался маг по имени Эдвин. Он хотел, чтобы я убил некую ведьму Динахейр, но я отказался.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.4
  SAY #619 /* ~Хм-м. Похоже, мне придется поискать кого-то более... знакомого с конфиденциальностью. Убирайся! У меня нет на тебя времени!~ */
  IF ~~ THEN DO ~EraseJournalEntry(27031)
EscapeArea()
~ SOLVED_JOURNAL #27032 /* ~Эдвин и Динахейр
Неподалеку от Нашкеля мне повстречался маг по имени Эдвин. Он хотел, чтобы я убил некую ведьму Динахейр, но я отказался.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.3 1.3 2.3 3.3 4.3
  SAY #620 /* ~Нет? Не важно, кто-нибудь еще подойдет мне ничуть не хуже... Ты всё еще здесь? Убирайся.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27031)
EscapeArea()
~ SOLVED_JOURNAL #27032 /* ~Эдвин и Динахейр
Неподалеку от Нашкеля мне повстречался маг по имени Эдвин. Он хотел, чтобы я убил некую ведьму Динахейр, но я отказался.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.2 1.2 2.2 3.2 4.2
  SAY #621 /* ~Конечно, сделаешь, как и ожидалось. (Я отведу <HISHER> к ней, и у ведьмы не останется надежды на победу.) Я буду с тобой, пока дело не будет сделано. В последний раз я слышал, что она путешествовала к западу от Нашкеля, неподалеку от крепости гноллов.~ */
  IF ~~ THEN DO ~SetGlobal("bd_accepted_edwin_quest","GLOBAL",1)
RevealAreaOnMap("AR5100")
SetGlobalTimer("Edwin","GLOBAL",TEN_DAYS)
JoinParty()
~ UNSOLVED_JOURNAL #27031 /* ~Эдвин и Динахейр
Я согласился убить для Эдвина ведьму по имени Динахейр, хотя плата за это еще не оговорена. Она должна быть в крепости гноллов, где-то к западу от Нашкеля.~ */ EXIT
  IF ~  Global("HelpMinsc","GLOBAL",2)
~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 25 24 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
InParty("DYNAHEIR")
~ THEN BEGIN 9 // from:
  SAY #623 /* ~Приветствую! Меня зовут Эдвин, и я хотел бы... О, боги. (Она уже не одна!) Похоже, жертва, для поисков которой я хотел тебя нанять, уже с тобой! Динахейр нельзя доверять, и я настаиваю на том, чтобы прогнать ее. Если ты этого не сделаешь, то хотя бы позволь мне тоже присоединиться к тебе. Я достаточно известный волшебник, и поэтому не стану ее добычей.~ */
  IF ~~ THEN REPLY #814 /* ~Можешь присоединиться, однако я не желаю, чтобы между вами были какие-либо конфликты.~ */ GOTO 13
  IF ~~ THEN REPLY #815 /* ~Я не рискну взять тебя с собой. Трудно держаться подальше от неприятностей, навлекая их на себя.~ */ GOTO 12
  IF ~~ THEN REPLY #816 /* ~С чего бы это мне опасаться Динахейр? Объясни, а то я не понимаю.~ */ GOTO 10
  IF ~~ THEN REPLY #817 /* ~Вы оба держитесь от меня подальше! Я не собираюсь участвовать в чужой вражде!~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #624 /* ~Мое недовольство ею не имеет к тебе отношения. Скажу лишь, что за ней должен присматривать кто-нибудь, кто понимает таких, как она.~ */
  IF ~~ THEN REPLY #818 /* ~Можешь присоединиться, однако я не желаю, чтобы между вами были какие-либо конфликты.~ */ GOTO 13
  IF ~~ THEN REPLY #819 /* ~Я не рискну взять тебя с собой. Трудно держаться подальше от неприятностей, навлекая их на себя.~ */ GOTO 12
  IF ~~ THEN REPLY #820 /* ~Такого объяснения недостаточно. Оставь меня!~ */ GOTO 12
  IF ~~ THEN REPLY #821 /* ~Вы оба держитесь от меня подальше! Я не собираюсь участвовать в чужой вражде!~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 9.3 10.3
  SAY #625 /* ~Мудро, хотя и трусливо. Убирайся, нам с этой ведьмой нужно уладить наши разногласия! (Теперь она точно моя!) Теперь тебя некому защитить, ведьма!~ */
  IF ~~ THEN EXTERN ~DYNAHJ~ 9
END

IF ~~ THEN BEGIN 12 // from: 9.1 10.1 10.2
  SAY #626 /* ~Это станет предвестием твоей гибели. (Тупица, <PRO_HESHE> даже не представляет, насколько это опасно.)~ */
  IF ~~ THEN DO ~EraseJournalEntry(27031)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.0 10.0
  SAY #627 /* ~Мудрое решение. С такими, как она, лишняя осторожность никогда не помешает. (Да, я буду внимательно следить за ней.)~ */
  IF ~~ THEN DO ~SetGlobal("BeenInPartyTogether","GLOBAL",1)
JoinParty()
~ EXTERN ~DYNAHJ~ 8
END

IF WEIGHT #6 /* Triggers after states #: 25 24 even though they appear after this state */
~  False()
Dead("dynaheir")
CombatCounter(0)
Global("bd_accepted_edwin_quest","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #628 /* ~Итак, ведьма Динахейр мертва! Я думал, она более могущественна, раз оказалась так далеко от своей родины. Зачем она вообще приходила сюда? Ее гибель это не мат, как я надеялся, а только шах. Что? Что ты хочешь?! (Ах да, вопрос оплаты, хотя я начинаю сомневаться, что <PRO_HISHER> вклад был существенным. И всё же за беспокойство нужно как-то заплатить, хотя бы, чтобы успокоить <PRO_HISHER>.) Поскольку мы не обговаривали цену, то, как оплату, я предлагаю свои услуги в качестве волшебника в течение года. Уверен, ты согласишься, что мое наставление будет для тебя гораздо ценнее, чем любая денежная сумма.~ */
  IF ~~ THEN REPLY #8784 /* ~Думаю, этого будет достаточно, хотя это и не совсем честно.~ */ DO ~EraseJournalEntry(27274)
EraseJournalEntry(27275)
EraseJournalEntry(27031)
JoinParty()
~ SOLVED_JOURNAL #27521 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ EXIT
  IF ~~ THEN REPLY #8785 /* ~Я не сомневаюсь в твоих способностях, но предпочту оплату монетами.~ */ DO ~EraseJournalEntry(27031)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
~ SOLVED_JOURNAL #27521 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ GOTO 20
  IF ~~ THEN REPLY #8786 /* ~Лживый подлец! Оставь при себе свои «услуги» и уйди прочь с глаз моих!~ */ DO ~EraseJournalEntry(27031)
EraseJournalEntry(27274)
EraseJournalEntry(27275)
~ SOLVED_JOURNAL #27521 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ GOTO 23
END

IF ~~ THEN BEGIN 15 // from:
  SAY #630 /* ~Почему ты медлишь?! Убей ее!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 8
END

IF ~~ THEN BEGIN 16 // from:
  SAY #631 /* ~Не слушай ложь этой ведьмы! У нас же был уговор!~ */
  IF ~~ THEN EXTERN ~DYNAHE~ 9
END

IF ~~ THEN BEGIN 17 // from:
  SAY #632 /* ~(Если <PRO_HESHE> не выполнит задание, нашей сделке конец!) Если ты встанешь на сторону ведьмы, то умрешь вместе с ней! Опасайся моего возвращения!~ */
  IF ~~ THEN DO ~SetGlobal("EdwinAbandoned","GLOBAL",1)
SetGlobalTimer("EdwinReturn","GLOBAL",TEN_DAYS)
LeaveParty()
EscapeArea()
~ JOURNAL #16562 /* ~Я разорвал союз с Эдвином, поскольку мне не понравилось его влияние на тех, кто меня окружает.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #633 /* ~Расстояние ничего не меняет! Ты — Вичларан Рашемена, а я — волшебник Тэя! Раз ты здесь, значит, я тоже должен быть здесь!~ */
  IF ~~ THEN EXTERN ~DYNAHJ~ 11
END

IF ~~ THEN BEGIN 19 // from:
  SAY #634 /* ~(Я не потерплю ее оскорблений!) Умри, как тебе и суждено!~ */
  IF ~~ THEN DO ~SetGlobal("Handle_it_yourselves","GLOBAL",1)
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",SetDialogue("Dynahe"))
SetGlobal("Edwinfight2","GLOBAL",1)
~ EXIT
  IF ~  InParty("Minsc")
~ THEN DO ~SetGlobal("Handle_it_yourselves","GLOBAL",1)
SetGlobal("minsc_with_dynaheir","GLOBAL",1)
ActionOverride("Minsc",LeaveParty())
ActionOverride("Minsc",ChangeAIScript("",DEFAULT))
ActionOverride("Minsc",SetDialogue("Minsc"))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",SetDialogue("Dynahe"))
SetGlobal("Edwinfight2","GLOBAL",1)
~ JOURNAL #27030 /* ~Спасение Динахейр
После освобождения от гноллов Динахейр согласилась присоединиться ко мне. Волшебница всегда будет полезной союзницей.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 14.1
  SAY #635 /* ~(Подобные желания говорят об отсутствии дальновидности и оригинальности.) Если обычные монеты это все, что тебе нужно, тогда, пожалуй, мне понадобится в компаньоны искате<PRO_SONDAUGHTER> приключений с более развитым чувством «предприимчивости». Возьми то, что у меня есть, и вспомни о своем выборе после того, как потратишь все деньги.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27031)
GiveGoldForce(500)
EscapeArea()
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 25 24 even though they appear after this state */
~  Dead("dynaheir")
CombatCounter(0)
Global("Handle_it_yourselves","GLOBAL",1)
~ THEN BEGIN 21 // from:
  SAY #9326 /* ~(Она мертва! Так и должно быть! Глупцы из Рашемена, бродящие по Королевствам, неужто они надеялись спастись от ока Тэя? Осталось лишь определить, что они здесь делали.) Ты! <CHARNAME>! Я согласен странствовать с тобой, пока не разузнаю, что она намеревалась предпринять. Ты не против?~ */
  IF ~~ THEN REPLY #9327 /* ~Не вижу никакого вреда в том, что ты присоединишься ко мне. Теперь, когда эта небольшая драма окончена, надеюсь, ты будешь нормально себя вести?~ */ DO ~SetGlobal("Handle_it_yourselves","GLOBAL",2)
~ GOTO 22
  IF ~~ THEN REPLY #9328 /* ~Ты мне ни к чему! Я по-прежнему тебе не доверяю, и ты доказал, что тобой трудно управлять.~ */ DO ~SetGlobal("Handle_it_yourselves","GLOBAL",2)
~ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #9329 /* ~Как и должно было быть. Будем путешествовать вместе (а я вернусь в Тэй героем, в свое время).~ */
  IF ~  Global("bd_accepted_edwin_quest","GLOBAL",1)
~ THEN DO ~JoinParty()
~ SOLVED_JOURNAL #27033 /* ~Эдвин и Динахейр
Динахейр мертва, как и хотел Эдвин. Полагаю, это определенный успех.~ */ EXIT
  IF ~  Global("bd_accepted_edwin_quest","GLOBAL",0)
~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 14.2 21.1
  SAY #9330 /* ~Тогда, в конечном счете, тебя постигнет та же судьба, что и ее! Прощай, скатертью дорога!~ */
  IF ~  Global("bd_accepted_edwin_quest","GLOBAL",1)
~ THEN DO ~EraseJournalEntry(27031)
EscapeArea()
~ SOLVED_JOURNAL #27034 /* ~Эдвин и Динахейр
Я разорвал союз с Эдвином, поскольку мне не понравилось его влияние на тех, кто меня окружает.~ */ EXIT
  IF ~  Global("bd_accepted_edwin_quest","GLOBAL",0)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  Global("EdwinAbandoned","GLOBAL",1)
!InParty("DYNAHEIR")
~ THEN BEGIN 24 // from:
  SAY #9335 /* ~Я предупреждал тебя, что вернусь, и теперь тебе самое время познать мой гнев! Вижу, ведьмы больше с тобой рядом нет. Что ж, не важно! Ты умрешь за союзничество с ней!~ */
  IF ~~ THEN DO ~ActionOverride("BRENDAN",Enemy())
ActionOverride("LASALA",Enemy())
ActionOverride("DIANA",Enemy())
ActionOverride("DENAK",Enemy())
Enemy()
~ EXIT
END

IF WEIGHT #1 ~  Global("EdwinAbandoned","GLOBAL",1)
InParty("DYNAHEIR")
~ THEN BEGIN 25 // from:
  SAY #9336 /* ~Тупица! Я же говорил, что вернусь! Теперь я заберу твою жизнь во славу Тэя и разделаюсь с жалкими затеями, которые ты вынашиваешь со своей спутницей-ведьмой!~ */
  IF ~~ THEN DO ~ActionOverride("BRENDAN",Enemy())
ActionOverride("LASALA",Enemy())
ActionOverride("DIANA",Enemy())
ActionOverride("DENAK",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #9337 /* ~(Ее сила — ничто, без желания ее использовать!) Хватит прятаться за оправданиями, давай покончим с этим прямо сейчас!~ */
  IF ~~ THEN EXTERN ~DYNAHJ~ 10
END

IF WEIGHT #8 ~  False()
~ THEN BEGIN 27 // from:
  SAY #15440 /* ~Ты собираешься выгнать меня, будто какого-то слугу? (Кое-кто заплатит потом за свою наглость!)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #15441 /* ~Ты хочешь, чтобы я ушел? Я сделаю это, но только потому, что сейчас это совпадает с моими целями. (Я буду ждать здесь, но терпением я не отличаюсь.)~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 0.1 1.1 2.1 3.1 4.1
  SAY #32876 /* ~(Она ушла! Тупицы из Рашемена, бродящие по королевствам, неужто они надеялись спастись от ока Тая? Осталось лишь определить, что они здесь делали.) Ты! <CHARNAME>! Я согласен странствовать с тобой, пока не разузнаю, что она намеревалась предпринять. Ты не против?~ */
  IF ~~ THEN REPLY #814 /* ~Можешь присоединиться, однако я не желаю, чтобы между вами были какие-либо конфликты.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #815 /* ~Я не рискну взять тебя с собой. Трудно держаться подальше от неприятностей, навлекая их на себя.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 0.0 1.0 2.0 3.0 4.0
  SAY #9326 /* ~(Она мертва! Так и должно быть! Глупцы из Рашемена, бродящие по Королевствам, неужто они надеялись спастись от ока Тэя? Осталось лишь определить, что они здесь делали.) Ты! <CHARNAME>! Я согласен странствовать с тобой, пока не разузнаю, что она намеревалась предпринять. Ты не против?~ */
  IF ~~ THEN REPLY #814 /* ~Можешь присоединиться, однако я не желаю, чтобы между вами были какие-либо конфликты.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #815 /* ~Я не рискну взять тебя с собой. Трудно держаться подальше от неприятностей, навлекая их на себя.~ */ DO ~EscapeArea()
~ EXIT
END
