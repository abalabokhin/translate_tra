// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGF21.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGF21~

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
OR(2)
GlobalGT("BD_SDD215_PRITCHARD","GLOBAL",5)
Dead("bdpritch")
~ THEN BEGIN 0 // from:
  SAY #60789 /* ~Ничего никому не говорить.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #56563 /* ~Эй, там. Я Дамиус из Даггерфорда. А это мой друг - Семпек. Давай, выпей с нами.~ */
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49794 /* ~Рад встрече, Семпек, Дамиус. Я бы с радостью присоединился к вам, но, к сожалению, у меня есть дела.~ */ EXTERN ~BDVOGHIJ~ 4
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49794 /* ~Рад встрече, Семпек, Дамиус. Я бы с радостью присоединился к вам, но, к сожалению, у меня есть дела.~ */ EXTERN ~BDDAGF22~ 3
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49795 /* ~Звучит неплохо.~ */ EXTERN ~BDVOGHIJ~ 3
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49795 /* ~Звучит неплохо.~ */ GOTO 5
  IF ~  Race([PC],GNOME)
~ THEN REPLY #49796 /* ~Я не стану тратить своё время на вас.~ */ GOTO 2
  IF ~  !Race([PC],GNOME)
~ THEN REPLY #49796 /* ~Я не стану тратить своё время на вас.~ */ EXTERN ~BDDAGF22~ 3
END

IF ~~ THEN BEGIN 2 // from: 1.4
  SAY #49797 /* ~Видишь? Ты видишь? Ещё один чёртов гном... они все одинаковы.~ */
  IF ~~ THEN EXTERN ~BDDAGF22~ 2
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN DO ~SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 23
END

IF ~~ THEN BEGIN 3 // from:
  SAY #49803 /* ~Да, именно он. Притчард Гарднерсон.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 24
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49805 /* ~Она станет намного короче, если некоторые чёртовы гномы не закроют свои чёртовы рты и не прекратят вести себя, как будто командуют парадом Стоунхенд.~ */
  IF ~~ THEN REPLY #49806 /* ~Вы не знаете, где я могу найти этого Гарднерсонсон?~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDDAGF22~ 4
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #49807 /* ~Пойдём отсюда, Глинт. Мне кажется, что эти мужчины не являются друзьями семьи Гардерсонсон.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 25
  IF ~~ THEN REPLY #49808 /* ~С меня хватит. Мы уходим.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDDAGF22~ 3
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #49811 /* ~Послушай... похоже, ты видел достаточно жестокости. И ты до сих пор ещё жив и в хорошем состоянии, судя по тебе, поэтому я предполагаю, что ты хорош во всех эти убивающих штучках. Я прав?~ */
  IF ~~ THEN REPLY #49812 /* ~Я убиваю, когда приходится, и не получаю от этого удовольствия. Мне не нравится направление, которое принимает этот разговор. Я ухожу.~ */ EXTERN ~BDDAGF22~ 3
  IF ~~ THEN REPLY #49813 /* ~Почему ты спрашиваешь?~ */ GOTO 6
  IF ~~ THEN REPLY #49814 /* ~Кого ты хочешь убить и сколько ты дашь?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2
  SAY #49815 /* ~В нашем контингенте есть гном... из Даггерфорда... зовут Гарднерсон.~ */
  IF ~  Global("bd_glint_plot","global",1)
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #49816 /* ~Ты имеешь в виду Глинт?~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #49817 /* ~Продолжай.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #49818 /* ~Мне не нравиться то, куда ведёт этот разговор. Давай закончим этот разговор.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 25
  IF ~  OR(2)
!IsValidForPartyDialogue("GLINT")
!Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #49818 /* ~Мне не нравиться то, куда ведёт этот разговор. Давай закончим этот разговор.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDDAGF22~ 3
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #49819 /* ~Ты хочешь этому Гарднерсону смерти? Я могу это сделать... если в цене сойдёмся.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ EXTERN ~BDGLINTJ~ 26
  IF ~  OR(2)
!IsValidForPartyDialogue("GLINT")
!Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #49819 /* ~Ты хочешь этому Гарднерсону смерти? Я могу это сделать... если в цене сойдёмся.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #49820 /* ~Что? Нет. Его зовут Притчард. Осёл надутый, он думает, что он лучше всех нас. Он думает, что он тут командир. Ну, заместитель командира, после генеральши Стоунхенд.~ */
  IF ~~ THEN GOTO 9
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN DO ~SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 27
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #49821 /* ~Его зовут Притчард. Осёл надутый, он думает, что он лучше всех нас. Он ДУМАЕТ, что он тут командир. Ну, заместитель командира, после генеральши Стоунхенд.~ */
  IF ~~ THEN GOTO 9
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN DO ~SetGlobal("bd_glint_pritchard","bd3000",1)
~ EXTERN ~BDGLINTJ~ 27
END

IF ~~ THEN BEGIN 9 // from: 7.0 8.0
  SAY #49822 /* ~Ему следует преподать урок, и мне кажется, что ты подходишь для этого. Что скажешь? Заинтересован?~ */
  IF ~  OR(2)
NumInPartyAliveGT(1)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #49823 /* ~В убийстве того, кто сражается против Каэлар? Нет. Я совершенно не заинтересован.~ */ EXTERN ~BDDAGF22~ 5
  IF ~  NumInPartyAlive(1)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #49823 /* ~В убийстве того, кто сражается против Каэлар? Нет. Я совершенно не заинтересован.~ */ GOTO 11
  IF ~~ THEN REPLY #49824 /* ~Может быть.~ */ GOTO 10
  IF ~~ THEN REPLY #49825 /* ~Я могу убить этого Гарднерсона для тебя. А что я получу взамен?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 6.5 9.2 9.3 13.5
  SAY #49826 /* ~Несколько дней назад я наткнулся на освободителя, у которого при себе было несколько интересных зелий - одно силы огненного великана, остальные - стойкости. Я берёг их для окончательного нападения на Драконье Копьё, но я с радостью расстанусь с ними, если это избавит меня от Гарднерсона.~ */
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #49827 /* ~Ты планируешь покушение на одного из своих и ожидаешь от меня помощи? Нет, нет, я не собираюсь одобрять такое. Не сейчас, никогда.~ */ EXTERN ~BDDAGF22~ 5
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #49827 /* ~Ты планируешь покушение на одного из своих и ожидаешь от меня помощи? Нет, нет, я не собираюсь одобрять такое. Не сейчас, никогда.~ */ GOTO 11
  IF ~~ THEN REPLY #49828 /* ~Я убивал и за меньшее. По рукам.~ */ GOTO 12
  IF ~~ THEN REPLY #49829 /* ~Считай, что это уже сделано.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.1 10.1
  SAY #49831 /* ~Мне жаль это слышать. Однако, не так жалко, как ты скоро будешь жалеть. Умри!~ */
  IF ~~ THEN DO ~AddJournalEntry(71134,QUEST)
AddJournalEntry(71135,QUEST)
SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",2)
ChangeSpecifics("bddagf22",THIEF)
ChangeSpecifics(Myself,THIEF)
ActionOverride("bddagf22",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.2 10.3
  SAY #49832 /* ~Рад слышать это. Последнее, что я слышал, Гарднерсон приставал к генеральше Стоунхенд насчёт стратегии... как будто он что-то знает о ней. Дождись, пока он останется один, потом с ним разберись.~ */
  IF ~~ THEN DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",3)
AddJournalEntry(71135,QUEST)
~ EXIT
  IF ~  InParty("glint")
~ THEN DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",3)
AddJournalEntry(52039,QUEST)
AddJournalEntry(71135,QUEST)
~ EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #65385 /* ~О, это снова ты. Ты передумал помогать нам с этим напыщенным ослом Гарднерсоном?~ */
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65386 /* ~Сохрани свою желчь для Каэлар, друг. Она здесь враг.~ */ EXTERN ~BDGLINTJ~ 27
  IF ~  OR(2)
!IsValidForPartyDialogue("GLINT")
!Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65386 /* ~Сохрани свою желчь для Каэлар, друг. Она здесь враг.~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65387 /* ~Я не собираюсь убивать кого-то, кто борется с Сияющей Леди, независимо от того, насколько сильно он вас раздражает.~ */ EXTERN ~BDGLINTJ~ 27
  IF ~  OR(2)
!IsValidForPartyDialogue("GLINT")
!Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65387 /* ~Я не собираюсь убивать кого-то, кто борется с Сияющей Леди, независимо от того, насколько сильно он вас раздражает.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("GLINT")
Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65388 /* ~Я бы мог. Что ты дашь мне за то, что жизнь червя погаснет?~ */ EXTERN ~BDGLINTJ~ 26
  IF ~  OR(2)
!IsValidForPartyDialogue("GLINT")
!Global("bd_glint_pritchard","bd3000",0)
~ THEN REPLY #65388 /* ~Я бы мог. Что ты дашь мне за то, что жизнь червя погаснет?~ */ GOTO 10
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #65389 /* ~Ты прав, я это знаю. Просто... мелкий плешивец всем лезет под шкуру, понимаешь? Ну, как хочешь. Дай мне этот бурдюк, Семпек.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.3
  SAY #65390 /* ~Тогда ты мне не нужен. Иди своей дорогой.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",3)
~ THEN BEGIN 16 // from:
  SAY #49974 /* ~Ты уже выполнил задачу? Этот ковыляющий мешок с гноем Притчард всё ещё с нами?~ */
  IF ~~ THEN REPLY #49975 /* ~Ещё раз где я могу найти Притчарда?~ */ GOTO 19
  IF ~~ THEN REPLY #49976 /* ~Пока ещё. Я работаю над этим.~ */ GOTO 18
  IF ~~ THEN REPLY #49977 /* ~Когда он будет, я тебе сообщу. А пока не разговаривай со мной.~ */ GOTO 17
  IF ~  Global("BD_SDD215_PRITCHARD","GLOBAL",7)
~ THEN REPLY #49978 /* ~Нет. Он ушёл, и в ближайшее время он не вернётся.~ */ GOTO 20
  IF ~  !Dead("BDPRITCH")
Global("BD_SDD215_PRITCHARD","GLOBAL",7)
~ THEN REPLY #49979 /* ~Скажем так, Притчард Гарднерсон не будет вам больше досаждать.~ */ GOTO 21
  IF ~  Dead("BDPRITCH")
~ THEN REPLY #49979 /* ~Скажем так, Притчард Гарднерсон не будет вам больше досаждать.~ */ GOTO 21
  IF ~  !Dead("BDPRITCH")
Global("BD_SDD215_PRITCHARD","GLOBAL",7)
~ THEN REPLY #49980 /* ~Я убил его. Дай мне то, что мне обещали, или я сделаю то же самое с тобой.~ */ GOTO 21
  IF ~  Dead("BDPRITCH")
~ THEN REPLY #49980 /* ~Я убил его. Дай мне то, что мне обещали, или я сделаю то же самое с тобой.~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 16.2
  SAY #49981 /* ~Верно-верно. На всякий случай, не хочешь быть связанным друг с другом. Хорошая идея.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #49982 /* ~В любое время сейчас было бы неплохо.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #49983 /* ~Он скорее всего находится где-то неподалёку от палатки генеральши Стоунхенд, надоедая ей своими блестящими планами покончить с этим кровавым противостоянием. Попробуй поискать там.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 16.3
  SAY #49984 /* ~Ты сделал это? Отлично! Вот зелья. Стоило того, чтобы увидеть, как эта бесполезная балда исчезнет.~ */
  IF ~~ THEN DO ~AddJournalEntry(71141,QUEST)
AddJournalEntry(71142,QUEST_DONE)
SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",5)
GiveItem("POTN05",LastTalkedToBy)
GiveItem("POTN28",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.4 16.5 16.6 16.7
  SAY #49984 /* ~Ты сделал это? Отлично! Вот зелья. Стоило того, чтобы увидеть, как эта бесполезная балда исчезнет.~ */
  IF ~~ THEN DO ~AddJournalEntry(71141,QUEST)
AddJournalEntry(71142,QUEST_DONE)
SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",5)
GiveItem("POTN05",LastTalkedToBy)
GiveItem("POTN28",LastTalkedToBy)
~ EXIT
  IF ~  Dead("BDPRITCH")
InParty("glint")
~ THEN DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",5)
AddJournalEntry(52047,QUEST)
AddJournalEntry(71142,QUEST_DONE)
GiveItem("POTN05",LastTalkedToBy)
GiveItem("POTN28",LastTalkedToBy)
~ EXIT
  IF ~  !Dead("BDPRITCH")
InParty("glint")
~ THEN DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",5)
AddJournalEntry(52049,QUEST)
AddJournalEntry(71142,QUEST_DONE)
GiveItem("POTN05",LastTalkedToBy)
GiveItem("POTN28",LastTalkedToBy)
~ EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",5)
~ THEN BEGIN 22 // from:
  SAY #60789 /* ~Ничего никому не говорить.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",10)
~ THEN BEGIN 23 // from:
  SAY #60779 /* ~О, смотри, Семпек. Это наш «приятель».~ */
  IF ~~ THEN DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDDAGF22~ 7
END

IF ~~ THEN BEGIN 24 // from:
  SAY #60785 /* ~Нет, пожалуйста. Мы всё поняли. Мы знаем, что делать, а что нет. Клянёмся честью, мы больше ничего никогда никому не скажем.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #60788 /* ~Да. Забавно. Да-да, теперь мы всё поняли. Ничего не говорить и никому не доверять. Мы усвоили урок.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ THEN BEGIN 26 // from:
  SAY #60789 /* ~Ничего никому не говорить.~ */
  IF ~~ THEN EXIT
END
