// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMUMMY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMUMMY~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #64273 /* ~Опять незванные гости... опять шум. Ты больше не будешь мешать моему покою - я тебя уничтожу.~ [BD64273] */
  IF ~~ THEN REPLY #64274 /* ~Прости, я не хотел тебя беспокоить. Другие нашли убежище здесь. Я их ищу.~ */ DO ~SetGlobal("bd_mummy_plot","global",4)
~ GOTO 1
  IF ~~ THEN REPLY #64275 /* ~Я не могу шуметь сильнее, чем все эти наёмники.~ */ DO ~SetGlobal("bd_mummy_plot","global",4)
~ GOTO 1
  IF ~~ THEN REPLY #64276 /* ~Я тебя уничтожу, грязное существо.~ */ DO ~SetGlobal("bd_mummy_plot","global",4)
~ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #64277 /* ~Так ты не один из тех паразитов, которые наводнили это священное место..?~ */
  IF ~~ THEN REPLY #64278 /* ~Конечно, нет. Позволь мне пройти, и я клянусь, я выдворю их из этого места, и они никогда не вернутся.~ */ GOTO 2
  IF ~~ THEN REPLY #64279 /* ~Они мне не друзья. Я так понимаю, тебе они тоже не нравятся.~ */ GOTO 2
  IF ~~ THEN REPLY #64280 /* ~Ты единственная зараза здесь, монстр. И сейчас ты будешь уничтожен.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #64281 /* ~Если ты против них, тогда я велю тебе их уничтожить. Устрани их лидера, а остальные разбегутся сами. Вернись ко мне, когда сделаешь это.~ [BD64281] */
  IF ~~ THEN REPLY #64282 /* ~Я восстановлю в этом месте покой для тебя.~ */ GOTO 4
  IF ~~ THEN REPLY #64283 /* ~Я здесь не для того, чтобы служить тебе. Но, к счастью, твоё желание совпадает с моим собственным. Я сделаю, как ты сказал.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,12,INT)
~ THEN REPLY #64284 /* ~Это гробница семьи Корлаз. Ты просишь меня убить одну из твоих родственниц?~ */ GOTO 3
  IF ~~ THEN REPLY #64285 /* ~Ты смеешь отдавать мне приказы, негодяй?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #64286 /* ~Родство бессмысленно после смерти. Только тьма и тишина важны.~ */
  IF ~~ THEN REPLY #65192 /* ~Если семья ничего для тебя не значит, расскажи мне о Корлаз и её происхождении.~ */ GOTO 5
  IF ~~ THEN REPLY #64287 /* ~Тогда ты получишь тьму и тишину.~ */ GOTO 4
  IF ~~ THEN REPLY #64288 /* ~Тогда я вернусь, когда разберусь с Корлаз.~ */ GOTO 4
  IF ~~ THEN REPLY #64289 /* ~Я дам тебе тьму - тьму твоего уничтожения!~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1 3.1 3.2 5.0 5.1
  SAY #64290 /* ~Не подведи меня.~ */
  IF ~~ THEN DO ~AddJournalEntry(56386,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #65193 /* ~Аркана в нашей крови. В жизни мы поклонялись Мёртвой Троице. Наш род волшебников и некромантов, чья магия превосходит смерть. Из поколения в поколение мы изучали механизм нежити. У тех, кто лежит здесь, не хватало умения, силы и воли, чтобы жить вечно как личи.~ [BD65193] */
  IF ~~ THEN REPLY #65194 /* ~Понимаю. Я восстановлю покой в этом месте для тебя, чтобы ты мог отдыхать дальше.~ */ GOTO 4
  IF ~~ THEN REPLY #65195 /* ~Ну, это... тревожно, но, я думаю, не удивительно. Я вернусь к тебе, когда Корлаз здесь не будет.~ */ GOTO 4
  IF ~~ THEN REPLY #65196 /* ~Твоя «вечная» жизнь близится к концу - и он придёт от моей руки.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 0.2 1.2 2.3 3.3 5.2
  SAY #64291 /* ~Тогда присоединись ко мне в смерти!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  !Dead("BDKORLAS")
Global("BD_KORLASZ_SURRENDER","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #64292 /* ~Ты вернулся, но паразиты всё ещё здесь. Не беспокой меня вновь, пока бедствие в моём доме не будет устранено.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Dead("BDKORLAS")
Global("BD_KORLASZ_SURRENDER","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #64293 /* ~Ты вернулся, и вернулась тишина. Я даю тебе это. Когда я был живым человеком, это было одной из самых ценных моих вещей. Теперь это мне бесполезно. Возвращайся, откуда пришёл, а я вернусь в свою могилу, во тьму... в прах...~ [BD64293] */
  IF ~~ THEN DO ~GiveItemCreate("BDSHLD03",LastTalkedToBy,0,0,0)
AddexperienceParty(3000)
AddJournalEntry(59571,QUEST_DONE)
SetGlobal("bd_mummy_plot","global",5)
~ EXIT
END

IF ~  False()
GlobalLT("bd_mummy_plot","bd0120",4)
Global("bd_mummy_angry","bd0120",1)
GlobalLT("bd_plot","global",27)
!Dead("bdkorlas")
~ THEN BEGIN 9 // from:
  SAY #46097 /* ~Нарушитель! Ты нарушил мой сон, и за это будешь страдать!~ */
  IF ~~ THEN DO ~SetGlobal("bd_mummy_plot","bd0120",5)
Enemy()
~ EXIT
END

IF ~  False()
GlobalLT("bd_mummy_plot","bd0120",4)
Global("bd_mummy_angry","bd0120",0)
GlobalLT("bd_plot","global",27)
!Dead("bdkorlas")
~ THEN BEGIN 10 // from:
  SAY #46098 /* ~Кто ты, кто оскверняет моё место отдыха?~ */
  IF ~~ THEN REPLY #60687 /* ~Прошу простить меня за вторжение. Бандиты захватили здесь дом, и я только хотел убедиться, что больше их там нет.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ GOTO 11
  IF ~  IsValidForPartyDialogue("Tiax")
~ THEN REPLY #46099 /* ~Я <CHARNAME>, герой Врат Балдура. Я ищу преступницу по имени Корлаз. Она укрывалась в этом месте две последние недели.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ EXTERN ~BDTIAXJ~ 0
  IF ~  !IsValidForPartyDialogue("Tiax")
~ THEN REPLY #46099 /* ~Я <CHARNAME>, герой Врат Балдура. Я ищу преступницу по имени Корлаз. Она укрывалась в этом месте две последние недели.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ GOTO 11
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46100 /* ~Оскверняю? Нет, нет. Я ничего не осквернял, по крайней мере, год.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ EXTERN ~BDSAFANJ~ 2
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46100 /* ~Оскверняю? Нет, нет. Я ничего не осквернял, по крайней мере, год.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ GOTO 11
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46101 /* ~Кто ты такой, чтобы допрашивать меня?~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ EXTERN ~BDJAHEIJ~ 8
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46101 /* ~Кто ты такой, чтобы допрашивать меня?~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",8)
~ GOTO 15
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.2 10.4
  SAY #46102 /* ~Значит, ты не из тех, кто мешает мне спать?~ */
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46103 /* ~Я только что прибыл и прошу прощения за беспокойство, которое причинил. Не ссорься со мной — я стремлюсь убрать тех, кто сделал из твоего место отдыха убежище.~ */ EXTERN ~BDRASAAJ~ 2
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #46103 /* ~Я только что прибыл и прошу прощения за беспокойство, которое причинил. Не ссорься со мной — я стремлюсь убрать тех, кто сделал из твоего место отдыха убежище.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #46104 /* ~Нет.~ */ GOTO 15
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #46104 /* ~Нет.~ */ GOTO 17
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #46105 /* ~Я здесь, чтобы убить тех дворняжек, которые ищут убещища в этом доме мёртвых.~ */ EXTERN ~BDDORNJ~ 1
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #46105 /* ~Я здесь, чтобы убить тех дворняжек, которые ищут убещища в этом доме мёртвых.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.1 15.0 16.0
  SAY #46106 /* ~Я слышу, как они днём и ночью спорят, дерутся, строят, размножаются. Здесь не место для отвлекающих факторов жизни. Я бы хотел, чтобы они убрались отсюда.~ */
  IF ~~ THEN REPLY #46107 /* ~Они не будут беспокоить тебя уже завтра, я тебе обещаю.~ */ GOTO 13
  IF ~~ THEN REPLY #46108 /* ~Я бы хотел, чтобы они убрались отсюда.~ */ GOTO 13
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46109 /* ~Я видел, как их убивали, их тела разрывались с головы до ног, их кишки извивались, как змеи на полу этого мавзолея.~ */ EXTERN ~BDJAHEIJ~ 9
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #46109 /* ~Я видел, как их убивали, их тела разрывались с головы до ног, их кишки извивались, как змеи на полу этого мавзолея.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.5 12.0 12.1 12.3
  SAY #46110 /* ~Да будет так. Когда ты очистишь мой дом от этих незваных гостей, вернись сюда и будешь вознаграждён.~ */
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46111 /* ~Награждать не обязательно, но я вернусь.~ */ EXTERN ~BDSAFANJ~ 3
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #46111 /* ~Награждать не обязательно, но я вернусь.~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("Eldoth")
~ THEN REPLY #46112 /* ~Может быть, ты наградишь меня прямо сейчас?~ */ EXTERN ~BDELDOTJ~ 1
  IF ~  !IsValidForPartyDialogue("Eldoth")
~ THEN REPLY #46112 /* ~Может быть, ты наградишь меня прямо сейчас?~ */ GOTO 18
  IF ~~ THEN REPLY #46113 /* ~Я так и сделаю.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.1 13.4
  SAY #46114 /* ~Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(56386,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 10.6 11.2
  SAY #46115 /* ~Я Фанегонором, хозяин этого склепа, хранитель тишины. Но в последние недели моя первозданная тишина была нарушена.~ */
  IF ~~ THEN GOTO 12
  IF ~  IsValidForPartyDialogue("Garrick")
~ THEN EXTERN ~BDGARRIJ~ 0
END

IF ~~ THEN BEGIN 16 // from:
  SAY #57756 /* ~Тихо! Мне нужна тишина!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 17 // from: 11.3
  SAY #46116 /* ~Ты видишь меня на моем же месте отдыха, и лжешь мне! Ты разбудил меня! Ты нарушил тишину! Ты тот, кто заплатит за это!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 13.3
  SAY #46117 /* ~Прощай. Я вознагражу тебя смертью, если мой покой не будет восстановлен! Прочь!~ */
  IF ~~ THEN DO ~AddJournalEntry(56386,QUEST)
~ EXIT
END

IF ~  GlobalLT("bd_plot","global",27)
!Dead("bdkorlas")
Global("bd_mummy_plot","bd0120",8)
~ THEN BEGIN 19 // from:
  SAY #46117 /* ~Прощай. Я вознагражу тебя смертью, если мой покой не будет восстановлен! Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
OR(2)
GlobalGT("bd_plot","global",26)
Dead("bdkorlas")
GlobalLT("bd_mummy_plot","bd0120",4)
~ THEN BEGIN 20 // from:
  SAY #59579 /* ~Кто ты, кто оскверняет это место отдыха?~ */
  IF ~~ THEN REPLY #59580 /* ~Прости меня за это прегрешение. Я <CHARNAME>, герой Врат Балдура.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ GOTO 22
  IF ~~ THEN REPLY #60688 /* ~Прошу простить меня за вторжение. Бандиты захватили здесь дом, а я пришёл, чтобы разделаться с ними, и надеюсь, я справился с заданием.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ GOTO 22
  IF ~  !IsValidForPartyDialogue("khaild")
~ THEN REPLY #59581 /* ~Оскверняю...? Нет, нет. Я ничего не осквернял уже по крайней мере год.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ GOTO 22
  IF ~  IsValidForPartyDialogue("khaild")
~ THEN REPLY #59581 /* ~Оскверняю...? Нет, нет. Я ничего не осквернял уже по крайней мере год.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ EXTERN ~BDKHALIJ~ 8
  IF ~  !IsValidForPartyDialogue("xan")
~ THEN REPLY #59582 /* ~Кто ты такой, чтобы меня допрашивать?~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ GOTO 29
  IF ~  IsValidForPartyDialogue("xan")
~ THEN REPLY #59582 /* ~Кто ты такой, чтобы меня допрашивать?~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",4)
~ EXTERN ~BDXANJ~ 0
END

IF ~~ THEN BEGIN 21 // from:
  SAY #59583 /* ~Да, вопрос неживого существа, которого мы только что подняли с его ложа. Это должно обязательно хорошо закончиться.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 22 // from: 20.0 20.1 20.2 33.0
  SAY #59584 /* ~Зачем ты нарушил мой сон?~ */
  IF ~~ THEN REPLY #59585 /* ~Если бы я знал, что это возможно, я бы никогда так не поступил. Прости меня.~ */ GOTO 24
  IF ~~ THEN REPLY #59586 /* ~Я ищу волшебницу по имени Корлаз. Я не знал, что в гробнице есть другие обитатели, которые будут возражать против моего присутствия.~ */ GOTO 24
  IF ~  !IsValidForPartyDialogue("xzar")
~ THEN REPLY #59587 /* ~Я думал, что в твоём саркофаге может быть что-то ценное. Мёртвые редко возражают против того, чтобы я избавил их от земных благ.~ */ GOTO 26
  IF ~  IsValidForPartyDialogue("xzar")
~ THEN REPLY #59587 /* ~Я думал, что в твоём саркофаге может быть что-то ценное. Мёртвые редко возражают против того, чтобы я избавил их от земных благ.~ */ EXTERN ~BDXZARJ~ 0
  IF ~~ THEN REPLY #59588 /* ~Это имеет значение? Что сделано, то сделано.~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from:
  SAY #59589 /* ~Ну, я явно проводил время с не теми мертвыми, <CHARNAME>. Твой опыт сильно отличается от моего.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 22.0 22.1 29.1 29.2
  SAY #59590 /* ~Ты разбудил меня в месте моего покоя и лжёшь мне! Это ты разбудил меня! Ты тот, кто нарушил тишину! И ты за это заплатишь!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("coran")
~ THEN EXTERN ~BDCORANJ~ 0
END

IF ~~ THEN BEGIN 25 // from:
  SAY #59591 /* ~А апартаменты входят в цену? Нет ничего лучше, чем хороший бартер.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 22.2 23.0
  SAY #59592 /* ~Ты нарушил<PRO_HIMHER> тишину, чтобы ОБОКРАСТЬ Фанегонорома? Тогда ты заплатишь за это!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 22.4
  SAY #59593 /* ~И что должно быть сделано, то сделано будет. Сейчас ты поплатишься за своё прегрешение!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("kagain")
~ THEN EXTERN ~BDKAGAIJ~ 1
END

IF ~~ THEN BEGIN 28 // from:
  SAY #59594 /* ~Ну давай, подходи, заставь меня поплатиться - если считаешь, что сможешь.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 20.4 21.0
  SAY #59595 /* ~Я Фанегонором, хозяин этого склепа, хранитель тишины. Но в последние недели моё древнее молчание было нарушено.~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #59596 /* ~Когда я уйду, тишина вновь наступит, Фанегонором. Я покончил<PRO_HIMHER> с теми, кто нарушал твой сон.~ */ GOTO 30
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #59596 /* ~Когда я уйду, тишина вновь наступит, Фанегонором. Я покончил<PRO_HIMHER> с теми, кто нарушал твой сон.~ */ GOTO 24
  IF ~~ THEN REPLY #59597 /* ~Позволь мне уйти, и, я клянусь, никто тебя вновь не побеспокоит.~ */ GOTO 24
  IF ~~ THEN REPLY #59598 /* ~Я могу сделать так, что никто тебя больше не побеспокоит, Фанегонором... за определённую плату.~ */ GOTO 34
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #59599 /* ~Да... Да, я слышу это теперь. Молчание, восхительное отсутствие шумных зверей... кроме тебя. Иди же, и никогда не возвращайся, и я оставлю тебя в живых.~ */
  IF ~~ THEN DO ~AddJournalEntry(59570,QUEST_DONE)
~ EXIT
  IF ~  IsValidForPartyDialogue("tiax")
~ THEN EXTERN ~BDTIAXJ~ 1
END

IF ~~ THEN BEGIN 31 // from:
  SAY #59600 /* ~Ты думаешь, чтобы можешь приказывать Тиаксу? Тиаксу, избраннику Цирика, хвала его имени? Нет, нет, это Тиакс приказывает ТЕБЕ. Оставайся здесь, грязное существо, и никогда не высовывайся на поверхность, иначе на тебя обрушится гнев Тиакса. И это тебе не понравится, будь уверен!~ */
  IF ~~ THEN GOTO 32
END

IF ~  False()
Global("bd_mummy_plot","bd0120",4)
~ THEN BEGIN 32 // from: 31.0
  SAY #59601 /* ~Тебе следовало уйти, пока у тебя была такая возможность, <PRO_RACE>. Теперь ты заплатишь за своё прегрешение!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from:
  SAY #59602 /* ~Это зависит от т-того, что ты п-понимаешь под осквернением.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 34 // from: 29.3
  SAY #59603 /* ~Ты проник в моё место отдыха, <PRO_RACE>. Ты нарушил мой покой сильнее, чем кто-то другой. И ты ещё смеешь... ты смеешь просить меня о награде? Ты будешь вознаграждён... но не так, как ты ожидаешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IsValidForPartyDialogue("alora")
~ THEN EXTERN ~BDALORAJ~ 0
END

IF ~~ THEN BEGIN 35 // from:
  SAY #59604 /* ~И поэтому не проси о награде. Найди их, забери их - это спасёт всех от многих бед.~ */
  IF ~~ THEN DO ~ActionOverride("bdmummy",Enemy())
~ EXIT
END

IF ~  False()
OR(2)
GlobalGT("bd_plot","global",26)
Dead("bdkorlas")
Global("bd_mummy_plot","bd0120",8)
~ THEN BEGIN 36 // from:
  SAY #46182 /* ~Послушай. Ты это слышишь?~ */
  IF ~~ THEN REPLY #46183 /* ~Я ничего слышу.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",9)
~ GOTO 37
  IF ~~ THEN REPLY #46184 /* ~Твой слух должно быть лучше, чем мой. Здесь тихо, как в гробнице.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",9)
~ GOTO 37
  IF ~~ THEN REPLY #46185 /* ~Что за ерунда такая? Здесь ничего не слышно.~ */ DO ~SetGlobal("bd_mummy_plot","bd0120",9)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0 36.1 36.2
  SAY #46186 /* ~Именно. Славная тишина.~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #46187 /* ~Я вернусь ко сну, но сначала, я обещал тебя вознаградить. Вот. А теперь иди. Живым здесь больше делать нечего.~ */
  IF ~~ THEN DO ~GiveItemCreate("bdshld03",LastTalkedToBy(Myself),1,0,0)
~ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #46189 /* ~Здесь нет ничего, кроме мёртвой тишины.~ */
  IF ~~ THEN DO ~AddexperienceParty(3000)
AddJournalEntry(59571,QUEST_DONE)
EscapeArea()
~ EXIT
END

IF ~  False()
Global("bd_mummy_plot","bd0120",9)
~ THEN BEGIN 40 // from:
  SAY #46114 /* ~Прощай.~ */
  IF ~~ THEN EXIT
END
