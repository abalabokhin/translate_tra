// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSIMONE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSIMONE~

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #66684 /* ~Если мы хотим одержать победу, мы должны двигаться вперед, пока преимущество остается за нами.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd3000")
~ THEN BEGIN 1 // from:
  SAY #48593 /* ~Тебе что-то нужно, малыш?~ [BD48593] */
  IF ~  Global("SDD303","GLOBAL",1)
OR(2)
Global("SDD303_PAPER","GLOBAL",1)
Global("SDD303_PAPER","GLOBAL",2)
Global("SDD303_NOT_HELPING","LOCALS",0)
~ THEN REPLY #48594 /* ~Ты можешь сказать мне, это твой лист бумаги?~ */ GOTO 3
  IF ~  Race(Player1,ELF)
~ THEN REPLY #48595 /* ~Я не так молод, как выгляжу, мэм.~ */ GOTO 2
  IF ~  GlobalLT("bd_sdd326_battles_past","GLOBAL",1)
~ THEN REPLY #50951 /* ~Что ты здесь делаешь? Если не возражаешь, что я спрашиваю.~ */ GOTO 10
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
!Global("bd_dosia_story","global",1)
!GlobalGT("bd_halasan_story","global",1)
!Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 18
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
Global("bd_dosia_story","global",1)
!GlobalGT("bd_halasan_story","global",1)
!Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 19
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
!Global("bd_dosia_story","global",1)
GlobalGT("bd_halasan_story","global",1)
!Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 19
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
!Global("bd_dosia_story","global",1)
!GlobalGT("bd_halasan_story","global",1)
Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 19
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
Global("bd_dosia_story","global",1)
GlobalGT("bd_halasan_story","global",1)
!Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 20
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
Global("bd_dosia_story","global",1)
!GlobalGT("bd_halasan_story","global",1)
Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 20
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
!Global("bd_dosia_story","global",1)
GlobalGT("bd_halasan_story","global",1)
Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 20
  IF ~  Global("bd_sdd326_battles_past","GLOBAL",1)
Global("bd_dosia_story","global",1)
GlobalGT("bd_halasan_story","global",1)
Global("bd_belegram_story","global",1)
~ THEN REPLY #51097 /* ~Как ты и советовала, я пообщался с народом в лагере.~ */ GOTO 21
  IF ~~ THEN REPLY #48597 /* ~Нет, спасибо.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #48598 /* ~Ах да. По эльфам трудно сказать.~ */
  IF ~  Global("SDD303","GLOBAL",1)
OR(2)
Global("SDD303_PAPER","GLOBAL",1)
Global("SDD303_PAPER","GLOBAL",2)
Global("SDD303_NOT_HELPING","LOCALS",0)
~ THEN REPLY #48599 /* ~Этот лист бумаги принадлежит тебе?~ */ GOTO 3
  IF ~  GlobalLT("bd_sdd326_battles_past","GLOBAL",1)
~ THEN REPLY #48600 /* ~Могу я спросить, что ты здесь делаешь?~ */ GOTO 10
  IF ~~ THEN REPLY #48601 /* ~Мне нужно идти.~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #48605 /* ~Как...? Где ты это взял? Отвечай мне.~ [BD48605] */
  IF ~~ THEN REPLY #48606 /* ~Я не могу тебе сказать. Мне просто нужно знать, отдавала ли ты её кому-нибудь ещё, или кто-то стащил её у тебя.~ */ GOTO 5
  IF ~~ THEN REPLY #48607 /* ~А что, что-то не так?~ */ GOTO 5
  IF ~~ THEN REPLY #48610 /* ~Эта страница была найдена среди вещей шпиона. Как ты объяснишь это?~ */ GOTO 5
  IF ~~ THEN REPLY #48608 /* ~Я тут задаю вопросы, предательница.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.3 5.4
  SAY #48609 /* ~Предательница...? Стража! Стража, ко мне!~ */
  IF ~~ THEN DO ~SetGlobal("SDD303_PAPER","GLOBAL",3)
SetGlobal("SDD303_simonetta_muerta","bd3000",1)
ChangeSpecifics("SIMONETTA_GUARD1",THIEF)
ActionOverride("SIMONETTA_GUARD1",Enemy())
ChangeSpecifics("SIMONETTA_GUARD2",THIEF)
ActionOverride("SIMONETTA_GUARD2",Enemy())
ChangeSpecifics(Myself,THIEF)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1 3.2
  SAY #48613 /* ~Это из кодовой книги, используемой для перевода военных шифров. Ты не должен был её видеть. Верни её немедленно.~ [BD48613] */
  IF ~  Global("BD_TROOP_TRAIN","BD3000",2)
~ THEN REPLY #48614 /* ~Я помогаю офицерам в лагере и даже тренирую войска дозорной Халасан. Ты можешь доверять мне.~ */ GOTO 7
  IF ~  Class(Player1,FIGHTER_ALL)
~ THEN REPLY #48615 /* ~Я понимаю важность сохранения тактики в секрете. Я клянусь своим оружием, что хочу только найти личность, у которой была эта страница.~ */ GOTO 7
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #48616 /* ~Клянусь честью рыцаря, что ты можешь мне доверять. Пожалуйста, поверь мне, когда я говорю, что это очень важно, чтобы я смог выследить тех, у кого была эта страница.~ */ GOTO 7
  IF ~~ THEN REPLY #48617 /* ~Должен быть какой-то способ изменить твоё решение.~ */ GOTO 6
  IF ~~ THEN REPLY #48618 /* ~Попытка возложить вину в этом на меня, не поможет тебе, предательница.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.3
  SAY #48619 /* ~Уверяю тебя, нет такого. Всего хорошего.~ */
  IF ~~ THEN DO ~AddJournalEntry(61866,QUEST)
SetGlobal("SDD303_NOT_HELPING","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0 5.1 5.2
  SAY #48620 /* ~Хорошо. Я поверю тебе. Не заставляй меня пожалеть об этом. Я одолжила эту книгу одному из лейтенантов Недерлока. Мужчине по имени Малден Кол.~ [BD48620] */
  IF ~~ THEN REPLY #48622 /* ~Благодарю. Ты очень помогла.~ */ DO ~SetGlobal("SDD303_TWOEDGED_COL","GLOBAL",1)
SetGlobal("SDD303_PAPER","GLOBAL",3)
AddJournalEntry(58638,QUEST)
~ GOTO 8
  IF ~~ THEN REPLY #58539 /* ~Кол, ты говоришь. Я думаю, мне надо поговорить с ним.~ */ DO ~SetGlobal("SDD303_TWOEDGED_COL","GLOBAL",1)
SetGlobal("SDD303_PAPER","GLOBAL",3)
AddJournalEntry(58638,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 1.11 2.2 7.0 7.1
  SAY #48623 /* ~Будь осторожен. Мы живём в опасные времена.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #48624 /* ~У меня много работы. Прошу меня извинить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.2 2.1
  SAY #50957 /* ~Даю консультации по тактическим движениям и развертыванию войск. Я в отставке годами, но мой ум всё ещё отлично соображает.~ [BD50957] */
  IF ~~ THEN REPLY #50958 /* ~Ясно. Что ты делала до того, как ушла в отставку?~ */ GOTO 11
  IF ~~ THEN REPLY #58673 /* ~Простите, мэм. Мне пора идти.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #50960 /* ~Я была часовым городской стражи Вотердипа. Я вступила в ряды, когда мне было 18 лет и прослужила больше 30 лет.~ */
  IF ~~ THEN REPLY #50961 /* ~Три десятилетия - ты заработала свой выход в отставку. Всё же ты здесь, прямо в гуще событий.~ */ GOTO 12
  IF ~~ THEN REPLY #50962 /* ~Значит, Освободительный поход заставил тебя вернуться из отставки? Это, должно быть, раздражает.~ */ GOTO 12
  IF ~~ THEN REPLY #50963 /* ~Очень интересно, но мне нужно идти.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1
  SAY #50964 /* ~Я не против помочь в плане стратегии - на самом деле, мне это нравится. Однако, я сама не увижу никаких действий. Теперь мои бои в прошлом.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 10.1 11.2
  SAY #50965 /* ~Подожди, пожалуйста. Я хочу спросить тебя о чём-то.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.0 13.0
  SAY #50966 /* ~Ты тот, о ком все говорят - герой Врат Балдура. Ты видел много битв. Что ты думаешь о войне?~ [BD50966] */
  IF ~~ THEN REPLY #50967 /* ~Это ужасная вещь, которую следует избегать любой ценой.~ */ GOTO 16
  IF ~  Class(Player1,FIGHTER_ALL)
~ THEN REPLY #50968 /* ~Пока мужчины и женщины стремяться контролировать жизнь других, войны неизбежны. А желание контролировать других, как я вижу, не закончится в ближайшем будущем.~ */ GOTO 16
  IF ~~ THEN REPLY #50969 /* ~Иногда война нужна для обеспечения перемен в мире.~ */ GOTO 16
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #50970 /* ~Война служит достойному делу и это величайшее дело. Не может быть никакой большой цели, кроме как взять оружие против легионов зла.~ */ GOTO 16
  IF ~  OR(2)
Race(Player1,ELF)
Race(Player1,GNOME)
~ THEN REPLY #50972 /* ~Иногда война нужна, но большинство конфликтов со временем решаются сами по себе. Как правило, короткоживущие расы первыми рвутся в бой.~ */ GOTO 16
  IF ~  OR(3)
Kit(Player1,BARBARIAN)
Kit(Player1,Blackguard)
Race(Player1,HALFORC)
~ THEN REPLY #50973 /* ~Битва разделяет сильных и почётных от слабых и трусливых. Война - отличная вещь.~ */ GOTO 16
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #50974 /* ~Выгода от войны должна быть сопоставлена с потерями, которые она несёт в страданиях своих жертв.~ */ GOTO 16
  IF ~~ THEN REPLY #50975 /* ~Приятно видеть, когда враги лежат мёртвыми у твоих ног.~ */ GOTO 16
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #50976 /* ~Война, да. Что в ней хорошего? Абсолютно ничего.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.8
  SAY #58674 /* ~Скажи ещё раз. Это интересная точка зрения. Ты слышал выражение «знай своего врага»? Некоторые считают, что знание всего, что возможно, о своём враге даёт тебе преимущество. Но, я думаю, не менее важно понимать мысли и мотивы тех, кто будет сражаться рядом с тобой.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 14.0 14.1 14.2 14.3 14.4 14.5 14.6 14.7
  SAY #50977 /* ~Интересная перспектива. Ты слышал выражение «знай своего врага»? Некоторые считают, что изучение всего, что можешь узнать о своём враге, даёт тебе преимущество. Но я думаю, что так же важно понимать умы и мотивы тех, с кем будешь сражаться.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 15.0 16.0
  SAY #50978 /* ~Почему бы тебе не поговорить с кем-нибудь из лагеря? Выясни, почему они здесь, за что сражаются. Тогда возвращайся ко мне и скажи, узнал ли ты что-нибудь.~ [BD50978] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd326_battles_past","GLOBAL",1)
AddJournalEntry(61450,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 1.3
  SAY #51108 /* ~Ты не долго пропадал. Возвращайся ко мне, когда ты поговоришь ещё с несколькими.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 1.4 1.5 1.6
  SAY #51109 /* ~Ты совсем не долго отсуствовал. Попробуй поговорить хотя бы ещё с одним, прежде чем вернуться ко мне.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 1.7 1.8 1.9
  SAY #51110 /* ~Я рада слышать это. Скажи мне, что ты узнал о своих союзниках?~ */
  IF ~~ THEN REPLY #51111 /* ~У каждого есть своя причина быть частью этих усилий, и каждая причина обоснованна по-своему.~ */ GOTO 21
  IF ~~ THEN REPLY #51112 /* ~Некоторые здесь по профессиональным соображениям, другие из чувства долга или любопытства. Нет единого мнения.~ */ GOTO 21
  IF ~~ THEN REPLY #51113 /* ~Народ сам придумывает себе истории, чтобы найти причину своих действий. Они не совсем понимают, зачем они здесь.~ */ GOTO 21
  IF ~~ THEN REPLY #51114 /* ~Не все захотели говорить со мной. Может быть, им стыдно признаться, почему они здесь.~ */ GOTO 21
  IF ~~ THEN REPLY #51115 /* ~Я не совсем уверен, что они были честны со мной. Мне интересно, доверяют ли они мне.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 1.10 20.0 20.1 20.2 20.3 20.4
  SAY #51116 /* ~Я рада, что ты всерьёз воспринял мою просьбу. Поиск информации о своих союзниках поможет тебе понять их. Это также поможет тебе понять себя. Вот, возьми мою старую медаль. Когда-то я её зачаровала. Уверена, что ты извлечёшь из неё больше пользы, чем я.~ [BD51116] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd326_battles_past","GLOBAL",2)
AddJournalEntry(70426,QUEST_DONE)
AddexperienceParty(6000)
GiveItemCreate("BDMISC32",Player1,0,0,0)
~ EXIT
  IF ~  Global("bd_dosia_story","GLOBAL",1)
Global("bd_belegram_story","GLOBAL",1)
Global("bd_halasan_story","GLOBAL",2)
~ THEN DO ~SetGlobal("bd_sdd326_battles_past","GLOBAL",2)
AddJournalEntry(61455,QUEST_DONE)
AddexperienceParty(6000)
GiveItemCreate("BDMISC32",Player1,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #51118 /* ~Тогда, продолжай. ~ */
  IF ~~ THEN EXIT
END
