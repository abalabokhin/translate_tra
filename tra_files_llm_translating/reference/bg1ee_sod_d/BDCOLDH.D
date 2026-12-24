// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCOLDH.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCOLDH~

IF ~~ THEN BEGIN 0 // from:
  SAY #63764 /* ~Долгой и благополучной! Восславим Аббатора!~ */
  IF ~~ THEN DO ~GiveItemCreate("BDKEY14","BDCOLDH",1,0,0)
~ EXTERN ~BDDLICH~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #63766 /* ~Да, да, я знаю. Король теней не услышит от меня ни звука.~ */
  IF ~~ THEN EXTERN ~BDDLICH~ 2
END

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 2 // from:
  SAY #63768 /* ~А? Кто ты ещё? Как ты сюда попал?~ [BD63768] */
  IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",1)
~ THEN REPLY #64328 /* ~Я <CHARNAME>. Брат Аучлин Дипвейн отправил меня на поиски своего друга, Гарна Колдхерта.~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 5
  IF ~  Class(Player1,BARD)
~ THEN REPLY #63769 /* ~Я известен под многими именами. Герой. Божество. <CHARNAME>.~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 3
  IF ~~ THEN REPLY #63770 /* ~Это долгая история. История, которая заканчивается битвой с дварфским личем.~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 12
  IF ~~ THEN REPLY #63771 /* ~Я пришёл сюда в поисках силы и богатства, как и ты.~ */ DO ~SetNumTimesTalkedTo(1)
~ GOTO 13
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #63772 /* ~И чем ты тут занимаешься?~ */
  IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",1)
~ THEN REPLY #63773 /* ~Дворф по имени Дипвейн послал меня, чтобы найти останки его друга, Гарна Колдхерта.~ */ GOTO 5
  IF ~  Global("BD_DOD_FIND_GURN","GLOBAL",2)
~ THEN REPLY #63774 /* ~Я здесь по поручению Аучлина Дипвейна, чтобы уничтожить мерзкое существо, которым стал его друг Колдхерт.~ */ GOTO 20
  IF ~~ THEN REPLY #63775 /* ~Занимаюсь твоим быстрым и окончательным уничтожением, грязная мерзость.~ */ GOTO 12
  IF ~~ THEN REPLY #63776 /* ~Сила - вот моё дело здесь, как и везде, куда бы я ни пошёл.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.3
  SAY #63777 /* ~Да... Мои глаза видят это сейчас, печать божества, которая портит твою кровь. Великая сила будет в твоих руках - и возможно, раньше, чем ты думаешь.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0
  SAY #66639 /* ~Теперь он? Действительно он? ХА-ХА-ХА...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #63778 /* ~Я Колдхерт. Но, я думаю, Аучлин не очень-то хотел бы сейчас меня видеть.~ */
  IF ~~ THEN REPLY #63779 /* ~Он тебя и не увидит, злодей. Гарн Колдхерт мёртв. Какая бы тень от него ни осталась в этом мире, она будет уничтожена моей рукой.~ */ GOTO 12
  IF ~~ THEN REPLY #63780 /* ~Он очень настаивал, чтобы я вернул тебя ему - независимо от твоего состояния.~ */ GOTO 7
  IF ~~ THEN REPLY #63781 /* ~Если таково твоё желание, я не буду на этом настаивать.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #63782 /* ~Аучлин Дипвейн дурак. Несколько простых иллюзий, несколько удачно подобранных слов, и он убеждён, что несчастный Думатойн благословил его своим видением! Он никогда не видел вещи такими, какие они на самом деле. И он больше не увидит меня. Но он ещё может увидеть тебя, если ты окажешь мне одну услугу.~ [BD63782] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #63783 /* ~Подожди! Прежде чем ты уйдешь, у меня к тебе есть предложение.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 9 // from:
  SAY #66644 /* ~Несколько тщательно подобранных слов и несколько заклинаний, чтобы затуманить их глаза - это было всё, что потребовалось, чтобы убедить глупцов Тайного Отблеска, что я был похож на них, еще один червь, пресмыкающийся в грязи, унижающий себя во славу Думатойна.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #66645 /* ~Сеть заклинаний убедила Аулина, что его видения этого места были подарками от его жалкого бога. Я, всегда преданный своему богу и моему другу, конечно же, поддерживал его рытьё здесь, в попытках найти святую руду - руду, полностью воображаемую мной.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #63784 /* ~Обманутые недоумки привели меня к величайшему из сокровищ. Теперь я бессмертен. Аучлин Дипвейн и его братья больше мне не нужны. Однако, ты...~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 2.2 3.2 6.0 17.6 38.2 38.3
  SAY #63786 /* ~Ты хочешь меня уничтожить? Попробуй. Пожалуйста. Если бы ты знал какие силы текут в моих венах!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 2.3
  SAY #63787 /* ~Счастливое совпадение. Ты стремишься к силе и богатству, а у меня есть и то, и другое. Но я не дам тебе всё просто так, нет. Сначала ты должен доказать, что достоин награды Аббатора.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #63788 /* ~Я полагаю, что ты прибыл<PRO_HIMHER> сюда, как и я, через туннели, вырытые Дипвейном и другими верующими в Думатойна. Я не знаю, живы ли они ещё, или убиты охраной форпоста.~ */
  IF ~  Dead("bddcler1")
Dead("bddcler2")
Dead("bddcler3")
~ THEN REPLY #63789 /* ~Они убиты мной.~ */ GOTO 15
  IF ~  Dead("bddcler1")
Dead("bddcler2")
Dead("bddcler3")
~ THEN REPLY #63790 /* ~Они убиты нежитью, которая свирепствует в пещерах.~ */ GOTO 16
  IF ~  Global("BD_DOD_KNOW_DEEPVEIN","GLOBAL",1)
~ THEN REPLY #63791 /* ~Аучлин Дипвейн ещё жив.~ */ GOTO 20
  IF ~~ THEN REPLY #63792 /* ~Я прошёл через их туннели, да. Другого пути не было.~ */ GOTO 16
  IF ~~ THEN REPLY #63793 /* ~Живы или мертвы - какая разница?~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #63794 /* ~Да? Впечатляющий подвиг - если это правда. В любом случае, их смерть должна облегчить твою задачу.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 4.0 7.0 8.0 11.0 14.1 14.3 14.4 15.0 38.5 39.4
  SAY #63795 /* ~Ученики Тайного Света принесли с собой реликвию из пяти частей - амулеты Хранителя Тайн под Горой.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 21.0
  SAY #63796 /* ~Я добр к тем, кто делает мне добро и щедр к тем, кто мне служит. Принеси мне пять амулетов Хранителя, и я дам тебе вещь великой силы. Что скажешь?~ [BD63796] */
  IF ~  NumItemsPartyGT("bdamul09",0)
NumItemsPartyLT("bdamul09",5)
~ THEN REPLY #63797 /* ~Амулеты, говоришь? Я думаю, они у меня уже есть. Эти?~ */ DO ~TakePartyItemAll("bdamul09")
~ GOTO 23
  IF ~  IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63797 /* ~Амулеты, говоришь? Я думаю, они у меня уже есть. Эти?~ */ DO ~TakePartyItemAll("bdamul09")
~ EXTERN ~BDDYNAHJ~ 142
  IF ~  !IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63797 /* ~Амулеты, говоришь? Я думаю, они у меня уже есть. Эти?~ */ DO ~TakePartyItemAll("bdamul09")
~ GOTO 24
  IF ~~ THEN REPLY #63799 /* ~Интригующее предложение. Дай мне время подумать.~ */ GOTO 18
  IF ~~ THEN REPLY #63800 /* ~Да, ну ладно. Но лучше бы этот предмет был ВЕЛИКОЙ силы. Не маленькой и не средней - на это я не буду тратить время.~ */ GOTO 19
  IF ~~ THEN REPLY #63801 /* ~Будет сделано.~ */ GOTO 19
  IF ~~ THEN REPLY #63798 /* ~Да скорее я проползу через яму личинок, чем буду исполнять твои приказы, злодей. Умри!~ */ GOTO 12
END

IF ~~ THEN BEGIN 18 // from: 17.3
  SAY #63802 /* ~Трать время, сколько тебе нужно - это одна из многих вещей, которые у меня в изобилии.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.4 17.5 38.9
  SAY #63803 /* ~Иди. И не возвращайся, пока у тебя не будет всех пяти амулетов. Или ты почувствуешь гнев величайшего слуги Аббатора. ИДИ!~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_KILL_CLERICS","GLOBAL",1)
AddJournalEntry(64430,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 3.1 14.2
  SAY #63804 /* ~Конечно, он такой. Он не был бы Дипвейном, если бы всё было легко.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #64329 /* ~Я стал выше Дипвейна и его товарищей. Тем не менее, эти дураки Тайного Света всё ещё могут быть кое в чём полезны. На них символы их рабства - амулеты Хранителя.~ [BD64329] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 22 // from: 23.0
  SAY #63805 /* ~Я сказал, что мне нужны все пять амулетов, а что ты мне даёшь? Ты пытаешься обмануть Колдхерта, наместника Аббатора в Ториле? Ты заплатишь за это, смертный - заплатишь своей жизнью!~ */
  IF ~  Dead("bddeep")
~ THEN DO ~AddJournalEntry(64432,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
Enemy()
~ EXIT
  IF ~  !Dead("bddeep")
~ THEN DO ~AddJournalEntry(64432,QUEST)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 17.0 38.6 39.0
  SAY #63806 /* ~Дайте мне их! Да, да, они прекрасны, они... Нет! Что это за предательство?~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 24 // from: 17.2 38.8 39.2
  SAY #63807 /* ~Дай мне взглянуть на них! Да, да! Тайны Хранителя стали сокровищем Аббатора! ХА-ХА-ХА!~ */
  IF ~~ THEN REPLY #63808 /* ~Я счастлив, что ты счастлив.~ */ GOTO 25
  IF ~~ THEN REPLY #63809 /* ~Мне кажется, ты говорил что-то о предмете великой силы?~ */ GOTO 32
  IF ~~ THEN REPLY #63810 /* ~Это мои сокровища, лич. По крайней мере, пока ты не выполнишь свою часть сделки.~ */ GOTO 32
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #63811 /* ~Ты будешь ещё счастливее, я тебе обещаю.~ */
  IF ~~ THEN REPLY #64330 /* ~Давай тогда поговорим о моей награде. Я стремлюсь покончить с угрозой, которую Каэлар Аргент представляет для Побережья Меча. Ты знаешь о ней?~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 33
  IF ~~ THEN REPLY #64331 /* ~Лучше бы ты был прав в этом - для твоей же пользы.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 32
  IF ~~ THEN REPLY #64332 /* ~Их было не легко получить.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.2
  SAY #64333 /* ~...Скажите мне, что ты хочешь.~ */
  IF ~~ THEN REPLY #64334 /* ~Мне был обещан предмет большой силы. Дай мне его.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 32
  IF ~~ THEN REPLY #64335 /* ~Я хочу Каэлар Аргент, живой или мёртвой. Вообще-то, нет. Я просто хочу, чтобы она погибла от моих рук.~ */ GOTO 33
  IF ~  CheckStatLT(Player1,18,STR)
~ THEN REPLY #64336 /* ~Я хочу всё, что мне обещано, и даже больше. Я хочу этот предмет великой силы, и я хочу, чтобы ты помог мне убить Каэлар Аргент. После того, как я закончу дела здесь, я отправляюсь в Замок Драконьего Копья, чтобы отправить подлую ведьму в ад.~ */ GOTO 27
  IF ~  !CheckStatLT(Player1,18,STR)
~ THEN REPLY #64336 /* ~Я хочу всё, что мне обещано, и даже больше. Я хочу этот предмет великой силы, и я хочу, чтобы ты помог мне убить Каэлар Аргент. После того, как я закончу дела здесь, я отправляюсь в Замок Драконьего Копья, чтобы отправить подлую ведьму в ад.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 26.2 28.2
  SAY #64337 /* ~Такая алчность была бы впечатляющей, если бы она была продемонстрирована в другом месте. Но ты говоришь с личем в его месте силы, не меньше. Ты думаешь, что можешь требовать что-то от меня? Нет. За такую глупость нужно платить, и ты заплатишь прямо сейчас!~ */
  IF ~~ THEN DO ~AddJournalEntry(64433,QUEST)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 26.3 35.2
  SAY #64338 /* ~Остерегайся, дурак. Твоя жадность может дорого тебе стоить. Я дам тебе то, что обещал... ИЛИ я могу предложить тебе помощь против Сияющей Леди. Что выберешь?~ */
  IF ~~ THEN REPLY #64339 /* ~Если я должен выбрать что-то одно, тогда я хочу получить помощь в битве против Каэлар.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 29
  IF ~~ THEN REPLY #64340 /* ~Лучшее сокровище в руках, чем обещание на ветру. Дай мне предмет, который ты обещал.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 31
  IF ~  CheckStatLT(Player1,18,CHR)
~ THEN REPLY #64341 /* ~Я не жадный. Я просто знаю цену тому, чем обладаю. И предмет, и поддержка против Каэлар: если тебе нужны эти амулеты, ты дашь мне и то, и другое.~ */ GOTO 27
  IF ~  !CheckStatLT(Player1,18,CHR)
~ THEN REPLY #64341 /* ~Я не жадный. Я просто знаю цену тому, чем обладаю. И предмет, и поддержка против Каэлар: если тебе нужны эти амулеты, ты дашь мне и то, и другое.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #64342 /* ~Хорошо. Когда ты встретишься со своим врагом, ты не будешь драться в одиночку. А теперь уходи, пока я не передумал.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.3
  SAY #64344 /* ~Твоя дерзость впечатляет не меньше, чем твоя жадность. Хорошо. Вот награда, которую я обещал. И когда ты встретишься с Сияющей Леди, ты не будешь драться с ней в одиночку. А теперь быстрее покинь это место, пока я не передумал.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDHAMM06",LastTalkedToBy,1,0,0)
SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 28.1
  SAY #63812 /* ~Тогда вот награда за твою услугу. Бери и уходи, пока я не передумал.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDHAMM06",LastTalkedToBy,1,0,0)
SetGlobal("BD_DOD_COLDH_AWAY","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 24.1 24.2 25.1 26.0 35.0
  SAY #63812 /* ~Тогда вот награда за твою услугу. Бери и уходи, пока я не передумал.~ */
  IF ~~ THEN DO ~GiveItemCreate("BDHAMM06",LastTalkedToBy,1,0,0)
AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_COLDH_AWAY","LOCALS",1)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN DO ~GiveItemCreate("BDHAMM06",LastTalkedToBy,1,0,0)
AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_COLDH_AWAY","LOCALS",1)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ EXTERN ~BDEDWINJ~ 113
END

IF ~~ THEN BEGIN 33 // from: 25.0 26.1
  SAY #63814 /* ~Я знаю о её Освободительном походе. Мое путешествие сюда заняло месяцы, а не недели, из-за вмешательства её последователей.~ */
  IF ~~ THEN GOTO 34
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN EXTERN ~BDVICONJ~ 156
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #63816 /* ~Говоришь, ты идёшь драться с ней, да? Отлично. Когда этот час наступит, тебе не придётся делать это в одиночку.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN DO ~SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXTERN ~BDEDWINJ~ 115
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN DO ~SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXTERN ~BDCORWIJ~ 331
END

IF ~~ THEN BEGIN 35 // from:
  SAY #64889 /* ~Думаю, я мог бы предложить свою помощь в битве с Сияющей Ведьмой в качестве вознаграждения, которое я обещал...~ */
  IF ~  Global("BD_DOD_COLDH_AWAY","LOCALS",0)
~ THEN REPLY #64890 /* ~Теперь ты не отвертишься от расплаты, монстр. Один предмет большой силы: отдай его.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 32
  IF ~~ THEN REPLY #64891 /* ~Мне нужна Каэлар Аргент, живая или мертвая. Вообще-то, нет. Я просто хочу, чтобы она пала от моей руки. Помогите мне в этом, и мы в расчёте.~ */ DO ~AddJournalEntry(64431,QUEST_DONE)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 36
  IF ~~ THEN REPLY #64892 /* ~Или ты отдашь и то и другое.~ */ GOTO 28
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #64893 /* ~Отлично. Когда придет время, и ты столкнёшься с Сияющей Леди, ты не будешь одинок. Солдаты Колдхерта будут сражаться на твоей стороне. А теперь иди отсюда и не возвращайся.~ */
  IF ~~ THEN DO ~SetGlobal("BD_DOD_DSC_SUPPORT","GLOBAL",1)
~ EXIT
END

IF ~  Global("BD_DOD_COLDH_AWAY","LOCALS",1)
~ THEN BEGIN 37 // from:
  SAY #63818 /* ~Я приказал тебе покинуть это место. Ты не найдёшь здесь ничего, кроме смерти. Прочь!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_DOD_COLDH_CONSIDER","LOCALS",1)
~ THEN BEGIN 38 // from:
  SAY #63819 /* ~Хм? Ты вернулся. Ты обдумал моё предложение?~ */
  IF ~  IsValidForPartyDialogue("minsc")
Dead("bddeep")
~ THEN REPLY #63820 /* ~Обдумал и отверг. Готовься к смерти, мразь.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
AddJournalEntry(64433,QUEST)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ EXTERN ~BDMINSCJ~ 137
  IF ~  IsValidForPartyDialogue("minsc")
!Dead("bddeep")
~ THEN REPLY #63820 /* ~Обдумал и отверг. Готовься к смерти, мразь.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
AddJournalEntry(64433,QUEST)
~ EXTERN ~BDMINSCJ~ 137
  IF ~  !IsValidForPartyDialogue("minsc")
Dead("bddeep")
~ THEN REPLY #63820 /* ~Обдумал и отверг. Готовься к смерти, мразь.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
AddJournalEntry(64433,QUEST)
SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
~ GOTO 12
  IF ~  !IsValidForPartyDialogue("minsc")
!Dead("bddeep")
~ THEN REPLY #63820 /* ~Обдумал и отверг. Готовься к смерти, мразь.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
AddJournalEntry(64433,QUEST)
~ GOTO 12
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN REPLY #63821 /* ~Напомни, что это было за предложение?~ */ EXTERN ~BDEDWINJ~ 116
  IF ~  !IsValidForPartyDialogue("edwin")
~ THEN REPLY #63821 /* ~Напомни, что это было за предложение?~ */ GOTO 16
  IF ~  NumItemsPartyGT("bdamul09",0)
NumItemsPartyLT("bdamul09",5)
~ THEN REPLY #63822 /* ~Тебе были нужны амулеты Хранителя Тайн под Горой, так? Они у меня с собой.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
TakePartyItemAll("bdamul09")
~ GOTO 23
  IF ~  IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63822 /* ~Тебе были нужны амулеты Хранителя Тайн под Горой, так? Они у меня с собой.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
TakePartyItemAll("bdamul09")
~ EXTERN ~BDDYNAHJ~ 142
  IF ~  !IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63822 /* ~Тебе были нужны амулеты Хранителя Тайн под Горой, так? Они у меня с собой.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
TakePartyItemAll("bdamul09")
~ GOTO 24
  IF ~~ THEN REPLY #63823 /* ~Ты про амулеты Хранителя, что у адептов Думатойна, верно? Я принесу их тебе.~ */ DO ~SetGlobal("BD_DOD_COLDH_CONSIDER","LOCALS",2)
~ GOTO 19
END

IF ~  Global("BD_DOD_KILL_CLERICS","GLOBAL",1)
~ THEN BEGIN 39 // from:
  SAY #63829 /* ~А, ты вернулся. Ты сделал то, что я предложил?~ */
  IF ~  NumItemsPartyGT("bdamul09",0)
NumItemsPartyLT("bdamul09",5)
~ THEN REPLY #63830 /* ~Я принёс тебе Амулеты Хранителя. Вот.~ */ DO ~TakePartyItemAll("bdamul09")
~ GOTO 23
  IF ~  IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63830 /* ~Я принёс тебе Амулеты Хранителя. Вот.~ */ DO ~TakePartyItemAll("bdamul09")
~ EXTERN ~BDDYNAHJ~ 142
  IF ~  !IsValidForPartyDialogue("dynaheir")
NumItemsParty("bdamul09",5)
~ THEN REPLY #63830 /* ~Я принёс тебе Амулеты Хранителя. Вот.~ */ DO ~TakePartyItemAll("bdamul09")
~ GOTO 24
  IF ~  IsValidForPartyDialogue("edwin")
Global("bd_dod_did_not_bring_amulets","locals",0)
~ THEN REPLY #63831 /* ~Не совсем. Так чего ты там хотел?~ */ DO ~SetGlobal("bd_dod_did_not_bring_amulets","locals",1)
~ EXTERN ~BDEDWINJ~ 116
  IF ~  !IsValidForPartyDialogue("edwin")
Global("bd_dod_did_not_bring_amulets","locals",0)
~ THEN REPLY #63831 /* ~Не совсем. Так чего ты там хотел?~ */ DO ~SetGlobal("bd_dod_did_not_bring_amulets","locals",1)
~ GOTO 16
  IF ~  Global("bd_dod_did_not_bring_amulets","locals",1)
~ THEN REPLY #63831 /* ~Не совсем. Так чего ты там хотел?~ */ GOTO 41
  IF ~  Global("bd_dod_did_not_bring_amulets","locals",0)
~ THEN REPLY #63832 /* ~На это требуется много времени.~ */ DO ~SetGlobal("bd_dod_did_not_bring_amulets","locals",1)
~ GOTO 40
  IF ~  Global("bd_dod_did_not_bring_amulets","locals",1)
~ THEN REPLY #63832 /* ~На это требуется много времени.~ */ GOTO 41
  IF ~~ THEN REPLY #63833 /* ~Ты ничего мне не предлагал, лич. Я не какая-то шавка, готовая прыгать по команде хозяина.~ */ GOTO 42
END

IF ~~ THEN BEGIN 40 // from: 39.6
  SAY #63834 /* ~Мое время бесконечно, но не моё терпение. Не приходи сюда вновь без амулетов Хранителя Тайн, или заплатишь высокую цену. Теперь ИДИ!~ [BD63834] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.5 39.7
  SAY #64346 /* ~Я говорил тебе, что ты заплатишь, если вернёшься без всех амулетов Хранителя. Так служи мне лучше в смерти, чем в жизни, тупой дурак!~ [BD64346] */
  IF ~  Dead("bddeep")
~ THEN DO ~SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
Enemy()
~ EXIT
  IF ~  !Dead("bddeep")
~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 39.8
  SAY #63835 /* ~Ты, чёрт возьми, великая бестолочь! Если не хочешь служить мне живой, будешь служить мёртвый!~ */
  IF ~  Dead("bddeep")
~ THEN DO ~SetGlobal("BD_DOD_QUEST_DONE","GLOBAL",1)
Enemy()
~ EXIT
  IF ~  !Dead("bddeep")
~ THEN DO ~Enemy()
~ EXIT
END
