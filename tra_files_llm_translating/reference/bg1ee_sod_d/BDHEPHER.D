// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHEPHER.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHEPHER~

IF ~~ THEN BEGIN 0 // from:
  SAY #35795 /* ~Здесь спасите<PRO_SONDAUGHTER> Врат Балдура, миледи... без оков и без сопровождения вашими элитными войсками. А этот... МУЖЧИНА... запаниковал. Он разрушил мост до того, как наши верующие смогли пересечь его.~ [BD35795] */
  IF ~~ THEN EXTERN ~BDJAYVIS~ 0
END

IF ~  AreaCheck("bd4300")
GlobalLT("bd_plot","global",360)
~ THEN BEGIN 1 // from:
  SAY #37829 /* ~...просто нужно немного больше терпения, хозяин.~ [BD37829] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",365)
SetGlobal("bd_hephernann_talk_belhifet","global",1)
~ EXTERN ~BDVOICE~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #37831 /* ~И когда ты это сделаешь, всё будет готово к твоему приходу. Живых крестят в крови тех, кто пожертвовал собою ради тебя. Миллионы душ поднимут руки и прокричат твое имя, готовые принять своего нового господина и хозяина.~ [BD37831] */
  IF ~~ THEN EXTERN ~BDVOICE~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #37833 /* ~Дитя Баала совсем рядом, хозяин. Скоро она будет нашей. Портал к Авернусу снова будет открыт.~ [BD37833] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37834 /* ~Ни один портал к Девяти Кругам Ада не откроется, пока я дышу!~ */ EXTERN ~BDMINSCJ~ 89
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37834 /* ~Ни один портал к Девяти Кругам Ада не откроется, пока я дышу!~ */ GOTO 6
  IF ~~ THEN REPLY #65132 /* ~...~ */ EXTERN ~BDVOICE~ 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37835 /* ~Кто-то звал меня? Ну, никто этого не делал на самом деле, но других детей Баала я не вижу поблизости.~ */ EXTERN ~BDMINSCJ~ 90
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37835 /* ~Кто-то звал меня? Ну, никто этого не делал на самом деле, но других детей Баала я не вижу поблизости.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37836 /* ~Я никому не принадлежу, жрец. Но если ты хочешь посетить Девять Кругов Ада, я могу отправить тебя туда... и никакого портала не потребуется!~ */ EXTERN ~BDDORNJ~ 50
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37836 /* ~Я никому не принадлежу, жрец. Но если ты хочешь посетить Девять Кругов Ада, я могу отправить тебя туда... и никакого портала не потребуется!~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41061 /* ~Дитя Баала рядом, хозяин. Скоро мы <PRO_HISHER> получим. Портал в Авернус снова будет открыт.~ [BD41061] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37834 /* ~Ни один портал к Девяти Кругам Ада не откроется, пока я дышу!~ */ EXTERN ~BDMINSCJ~ 89
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37834 /* ~Ни один портал к Девяти Кругам Ада не откроется, пока я дышу!~ */ GOTO 6
  IF ~~ THEN REPLY #65132 /* ~...~ */ EXTERN ~BDVOICE~ 2
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37835 /* ~Кто-то звал меня? Ну, никто этого не делал на самом деле, но других детей Баала я не вижу поблизости.~ */ EXTERN ~BDMINSCJ~ 90
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37835 /* ~Кто-то звал меня? Ну, никто этого не делал на самом деле, но других детей Баала я не вижу поблизости.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37836 /* ~Я никому не принадлежу, жрец. Но если ты хочешь посетить Девять Кругов Ада, я могу отправить тебя туда... и никакого портала не потребуется!~ */ EXTERN ~BDDORNJ~ 50
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37836 /* ~Я никому не принадлежу, жрец. Но если ты хочешь посетить Девять Кругов Ада, я могу отправить тебя туда... и никакого портала не потребуется!~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.6 4.6
  SAY #65134 /* ~Это невозможно. Наёмники не допускаются в замок, и ни один освободитель не осмелится вторгнуться в мои личные покои.~ [BD65134] */
  IF ~~ THEN EXTERN ~BDVOICE~ 3
END

IF ~~ THEN BEGIN 6 // from: 3.1 3.4 4.1 4.4
  SAY #65136 /* ~Ты... здесь? Невозможно! Я лично установил защиту на вход снаружи! Ты не мог... Ах. Конечно. Ты узнал о подземной реке и использовал это. Впечатляет.~ [BD65136] */
  IF ~~ THEN EXTERN ~BDVOICE~ 4
END

IF ~~ THEN BEGIN 7 // from:
  SAY #37841 /* ~Хватайте их!~ [BD37841] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
DisplayStringHead("bdolvena",37839)
~ EXIT
END

IF ~  AreaCheck("bd4300")
GlobalLT("bd_plot","global",365)
~ THEN BEGIN 8 // from:
  SAY #56786 /* ~Хватит оправдываться! Я хочу, чтобы ты нашёл это божественное отродье, ты слышишь меня? Хочу что бы он предстал предо мной, НЕМЕДЛЕННО!~ [BD56786] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",365)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #37851 /* ~<CHARNAME>? Ты здесь? Но... как?..~ [BD37851] */
  IF ~~ THEN DO ~AddJournalEntry(60182,QUEST_DONE)
~ GOTO 10
  IF ~  Global("bd_poisoned_water","global",0)
Global("bd_poisoned_food","global",1)
~ THEN DO ~AddJournalEntry(56787,QUEST_DONE)
~ GOTO 10
  IF ~  Global("bd_poisoned_water","global",1)
Global("bd_poisoned_food","global",0)
~ THEN DO ~AddJournalEntry(56788,QUEST_DONE)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1 9.2
  SAY #37852 /* ~Не важно. Олвенан, Эссерин, принесите мне кровь отпрыска Баала!~ [BD37852] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
~ EXIT
  IF ~  !Dead("bdolvena")
~ THEN EXTERN ~BDOLVENA~ 1
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 40
END

IF ~  AreaCheck("bd4300")
GlobalLT("bd_plot","global",370)
~ THEN BEGIN 11 // from:
  SAY #37846 /* ~Ты в чреве чудовища, <CHARNAME> — некуда бежать! Я вернусь с подкреплением, чтобы закончить это раз и навсегда.~ [BD37846] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",370)
AddJournalEntry(65811,QUEST)
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #38662 /* ~Как прикажете, моя леди.~ [BD38662] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 41
END

IF ~~ THEN BEGIN 13 // from:
  SAY #65125 /* ~Успокойтесь, миледи. Это, скорее всего, совпадение, никак не связанное с нашими планами. Обратитесь к потомку Баала. Заставьте его понять важность сотрудничества.~ [BD65125] */
  IF ~  IsValidForPartyDialogue("NEERA")
~ THEN REPLY #38665 /* ~Если это поможет покончить наконец с этим безумием, я пойду с Каэлар.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ EXTERN ~BDNEERAJ~ 58
  IF ~  !IsValidForPartyDialogue("NEERA")
~ THEN REPLY #38665 /* ~Если это поможет покончить наконец с этим безумием, я пойду с Каэлар.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ EXTERN ~BDSTONEH~ 36
  IF ~~ THEN REPLY #38666 /* ~Обычно я за любое объединение, но здесь совсем другая история. Никуда я с тобой не пойду.~ */ EXTERN ~BDSTONEH~ 36
  IF ~  OR(2)
Global("bd_sdd350_discovered_cabal","global",1)
Dead("bdkherr")
~ THEN REPLY #70545 /* ~Встреча с группой некромантов в древних руинах под Драконьим копьём тоже была случайным стечением обстоятельств?~ */ GOTO 15
  IF ~~ THEN REPLY #38667 /* ~Каэлар Аргент не «объединяется». И я тоже.~ */ EXTERN ~BDSTONEH~ 36
END

IF ~~ THEN BEGIN 14 // from:
  SAY #41050 /* ~Успокойтесь, миледи. Скорее всего, это совпадение, не имеющее ничего общего с нашими планами. Если верить словам дитя Баала. Заставьте ее понять важность сотрудничества.~ [BD41050] */
  IF ~  IsValidForPartyDialogue("NEERA")
~ THEN REPLY #38665 /* ~Если это поможет покончить наконец с этим безумием, я пойду с Каэлар.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ EXTERN ~BDNEERAJ~ 58
  IF ~  !IsValidForPartyDialogue("NEERA")
~ THEN REPLY #38665 /* ~Если это поможет покончить наконец с этим безумием, я пойду с Каэлар.~ */ DO ~SetGlobal("bd_pc_willing_surrender","global",1)
~ EXTERN ~BDSTONEH~ 36
  IF ~~ THEN REPLY #38666 /* ~Обычно я за любое объединение, но здесь совсем другая история. Никуда я с тобой не пойду.~ */ EXTERN ~BDSTONEH~ 36
  IF ~  OR(2)
Global("bd_sdd350_discovered_cabal","global",1)
Dead("bdkherr")
~ THEN REPLY #70545 /* ~Встреча с группой некромантов в древних руинах под Драконьим копьём тоже была случайным стечением обстоятельств?~ */ GOTO 15
  IF ~~ THEN REPLY #38667 /* ~Каэлар Аргент не «объединяется». И я тоже.~ */ EXTERN ~BDSTONEH~ 36
END

IF ~~ THEN BEGIN 15 // from: 13.3 14.3
  SAY #70546 /* ~Ты решил обвинить Леди во всех несчастьях, которые тебя постигли, отпрыск Баала? Освободительный поход не препятствует тёмному искусству некромантии. А также не хочет ненужного кровопролития. Всё моё естество просит тебя - оправдай твою репутацию героя Врат Балдура.~ */
  IF ~~ THEN EXTERN ~BDSTONEH~ 36
END

IF ~~ THEN BEGIN 16 // from:
  SAY #38474 /* ~О, ты скоро всё узнаешь, моя марионетка, когда дьяволы начнут вторжение в этот мир. Давай, истекай кровью, порождение Баала. Во имя моего господина.~ [BD38474] */
  IF ~~ THEN EXTERN ~BDBENCE~ 62
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 181
END

IF ~~ THEN BEGIN 17 // from:
  SAY #39121 /* ~Ни ты, ни кто-либо еще не сможет спасти ее сейчас, божье дитя. Она будет висеть в зале моего господина Белхифета, и ты будешь висеть рядом с ней.~ [BD39121] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 58
END

IF ~~ THEN BEGIN 18 // from:
  SAY #59721 /* ~Моё вероломство и твоя заносчивость, «Сияющая Леди».~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #39123 /* ~Это секрет освободительного похода Каэлар, <CHARNAME>. Существует только одна душа в Авернусе, которая волновала Каэлар. Это ее дядя — Аун Аргент, кто пожертвовал всем, чтобы спасти ее.~ [BD39123] */
  IF ~~ THEN REPLY #39124 /* ~Это правда, Каэлар?~ */ EXTERN ~BDCAELAR~ 59
  IF ~~ THEN REPLY #39128 /* ~Крестовой поход, бойню, которую она устроила, смерть и разрушение, которые она оставила после себя — это всё ради одного мужчины?~ */ GOTO 21
  IF ~~ THEN REPLY #39125 /* ~Мне казалось Каэлар погрузила Побережье Меча в хаос. Теперь истинное зло показало свое лицо, и оно ответит за своё вероломство.~ */ GOTO 22
  IF ~~ THEN REPLY #39127 /* ~Стой, стой. Помедленнее. Аун пожертвовал собой ради Каэлар?~ */ EXTERN ~BDBELHIF~ 2
END

IF ~~ THEN BEGIN 20 // from:
  SAY #39135 /* ~Всё напрасно. Она никогда не забывала, чем пожертвовал ее дядя. Так никогда и не простила себя за его потерю. И никогда не переставала искать способ, чтобы возвратить его.~ [BD39135] */
  IF ~~ THEN EXTERN ~BDBELHIF~ 4
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #39147 /* ~Когда я предложил ей способ, чтобы освободить её дядю, она не стала медлить. Тысячи людей убили или изгнали из своих домов от ее имени. Она даже не дрогнула. Она сожгла бы весь Торил, чтобы освободить Ауна Аргента.~ [BD39147] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 60
END

IF ~~ THEN BEGIN 22 // from: 19.2
  SAY #39155 /* ~Ты СМЕЕШЬ бросить вызов могучему Белхифету, здесь, в месте его власти?~ [BD39155] */
  IF ~~ THEN REPLY #39156 /* ~Не в одиночку. Каэлар! Присоединяйся ко мне! Пусть смерть Белхифета будет первым камнем заложенным на пути к твоему искуплению.~ */ EXTERN ~BDCAELAR~ 62
  IF ~~ THEN REPLY #61426 /* ~На весах невинные жизни! Я сделаю то, что должен.~ */ EXTERN ~BDBELHIF~ 6
  IF ~~ THEN REPLY #39157 /* ~Ну... Да.~ */ GOTO 24
  IF ~~ THEN REPLY #39158 /* ~На данный момент я не вижу, что у меня есть большой выбор.~ */ EXTERN ~BDBELHIF~ 6
  IF ~~ THEN REPLY #39159 /* ~Я даю ему тот же выбор, как и всем остальным своим жертвам: спасайся или пади предо мною. Что ты предпочтешь, дьявол?~ */ EXTERN ~BDBELHIF~ 6
END

IF ~~ THEN BEGIN 23 // from:
  SAY #39161 /* ~<CHARNAME>, тебе не занимать высокомерия, как и моей «госпоже». И ты разделишь ее судьбу!~ [BD39161] */
  IF ~~ THEN DO ~AddJournalEntry(59847,QUEST)
SetGlobal("BDFinHep","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.2
  SAY #39172 /* ~Никогда не думал, что увижу такое же высокомерие, как у Аргентских пустышек. Заплати за свою глупость!~ [BD39172] */
  IF ~~ THEN DO ~SetGlobal("BDFinHep","GLOBAL",1)
~ EXTERN ~BDCAELAR~ 67
END

IF ~  AreaCheck("bd0070")
~ THEN BEGIN 25 // from:
  SAY #63931 /* ~Ты явился. Хорошо. Я не был уверен, что получится.~ [BD63931] */
  IF ~~ THEN EXTERN ~BDIRENI~ 74
END

IF ~~ THEN BEGIN 26 // from:
  SAY #63933 /* ~Я? Я просто слуга.~ [BD63933] */
  IF ~~ THEN EXTERN ~BDIRENI~ 75
END

IF ~~ THEN BEGIN 27 // from:
  SAY #63935 /* ~Не сомневайся в силе моей хозяйки... или наших союзников.~ [BD63935] */
  IF ~~ THEN EXTERN ~BDIRENI~ 76
END

IF ~~ THEN BEGIN 28 // from:
  SAY #63937 /* ~Если бы ты его чтил, ты бы не сделал то, что сделал во Вратах Балдура. Дитя Баала принадлежит моей хозяйке.~ [BD63937] */
  IF ~~ THEN EXTERN ~BDIRENI~ 77
END

IF ~~ THEN BEGIN 29 // from:
  SAY #63939 /* ~Ты пытаешься повлиять на порождение Баала и тем самым мешаешь делу моей хозяйки. Соглашение не допустит этого.~ [BD63939] */
  IF ~~ THEN EXTERN ~BDIRENI~ 78
END
