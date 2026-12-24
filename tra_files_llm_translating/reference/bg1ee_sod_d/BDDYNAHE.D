// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDYNAHE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDYNAHE~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67443 /* ~Мы с тобой закончим это вместе. Я остаюсь на твоей стороне!~ */
  IF ~~ THEN DO ~SetGlobal("bd_dynaheir_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60531 /* ~Я предупреждал тебя, <CHARNAME>. Я сказал тебе, что случится, если ты не сойдёшь с пути тьмы, но ты не послушал меня, и теперь у меня есть только один выход - оставить тебя.~ [BD60531] */
  IF ~~ THEN REPLY #60532 /* ~Я услышал тебя, Динахейр. Я просто не могу поступить так, как ты хотела. Я очень раскаиваюсь за это.~ */ GOTO 2
  IF ~~ THEN REPLY #60533 /* ~Всегда есть выбор.~ */ GOTO 3
  IF ~~ THEN REPLY #60534 /* ~Прости, ты что-то сказала? Я не слышал.~ */ GOTO 4
  IF ~~ THEN REPLY #60535 /* ~Тогда иди. Я не буду скучать.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #60536 /* ~И я тоже. Но сожаление ничего не изменит. Что сделано, то сделано. Я должен идти.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDMINSCJ~ 131
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #60538 /* ~Разумеется. Но своими действиями ты вынуждаешь меня так поступать.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDMINSCJ~ 131
END

IF ~~ THEN BEGIN 4 // from: 1.2 1.3
  SAY #60539 /* ~Твоя самонадеянность погубит тебя, но я не стану стоять и беспомощно смотреть, как ты отказываешься от подарков, дарованных тебе богами.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDMINSCJ~ 131
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 5 // from:
  SAY #66214 /* ~Ты хочешь, чтобы я покинула твою компанию?~ [BD66214] */
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #66215 /* ~В общем, да. Оставайся здесь и жди моего возвращения.~ */ EXTERN ~BDMINSCJ~ 0
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #66215 /* ~В общем, да. Оставайся здесь и жди моего возвращения.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("minsc")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #66216 /* ~Мне будет проще исследовать это место без тебя. Вернись ко входу и жди меня там.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDMINSCJ~ 0
  IF ~  !IsValidForPartyDialogue("minsc")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #66216 /* ~Мне будет проще исследовать это место без тебя. Вернись ко входу и жди меня там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 6
  IF ~~ THEN REPLY #66217 /* ~Нет. Поразмыслив, я передумал.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.3
  SAY #66219 /* ~Я сделаю, как ты просишь. Прощай, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #66220 /* ~Ты этого правда хочешь, <CHARNAME>?~ */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #66221 /* ~Да. Ты, Минск и Бу - возвращайтесь ко входу.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 8
  IF ~~ THEN REPLY #66222 /* ~Да. Останься здесь с Минском и Бу в качестве охраны. Я скоро вернусь.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",0))
SetGlobal("bd_npc_camp","locals",0)
~ GOTO 8
  IF ~~ THEN REPLY #66223 /* ~Нет. Мне нужен Минск, и если он не может расстаться с тобой, то и я не расстанусь.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #66224 /* ~Как скажешь. Прощай, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("minsc",SetGlobal("bd_joined","locals",0))
ActionOverride("minsc",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("minsc",JumpToObject("dynaheir"))
ActionOverride("minsc",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.4 7.2
  SAY #66225 /* ~Тогда давай прекратим этот разговор, а лучше посмотрим, что тут есть в этом месте.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #56887 /* ~Хочешь, чтобы я покинула группу, <CHARNAME>?~ [BD56887] */
  IF ~  !IsValidForPartyDialogue("minsc")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #56888 /* ~Я не думаю, что ты мне понадобишься для того, что ждёт меня впереди, Динахейр. Почему бы тебе не вернуться в лагерь?~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 13
  IF ~  IsValidForPartyDialogue("minsc")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #56888 /* ~Я не думаю, что ты мне понадобишься для того, что ждёт меня впереди, Динахейр. Почему бы тебе не вернуться в лагерь?~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDMINSCJ~ 4
  IF ~  IsValidForPartyDialogue("minsc")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #56889 /* ~Мне нужно, чтобы вы с Минском вернулись в лагерь. увидимся там.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 13
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #56890 /* ~Вобщем, да. Я хочу, чтобы ты побыла тут, пока я не вернусь.~ */ GOTO 13
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #56891 /* ~Да, но это не надолго. Подождите меня с Минском здесь.~ */ GOTO 13
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #56892 /* ~Хватит этой пустой болтовни, она мне не интересна. Оставайся здесь. Возможно, я вернусь за тобой в нужный момент.~ */ GOTO 13
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #56892 /* ~Хватит этой пустой болтовни, она мне не интересна. Оставайся здесь. Возможно, я вернусь за тобой в нужный момент.~ */ EXTERN ~BDMINSCJ~ 1
  IF ~~ THEN REPLY #56893 /* ~Я? Нет. И что же тебя навело на такую мысль?~ */ GOTO 12
  IF ~~ THEN REPLY #56894 /* ~Не сейчас. Мне нужно, чтобы ты осталась со мной.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from:
  SAY #56896 /* ~Мы останемся здесь. Возможно к твоему возвращению Минск забудет о твоём проявлении неуважения.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("minsc",SetGlobal("bd_joined","locals",0))
ActionOverride("minsc",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("minsc",JumpToObject("dynaheir"))
ActionOverride("MINSC",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("MINSC",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.7 10.8
  SAY #56897 /* ~Мне казалось ты... Ах, не важно. Пойдёмте уже.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.0 10.2 10.3 10.4 10.5 14.0 14.1
  SAY #56898 /* ~Если ты хочешь этого, так тому и быть. Прощай.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN EXTERN ~BDMINSCJ~ 2
END

IF ~~ THEN BEGIN 14 // from:
  SAY #56902 /* ~Ты должен сделать выбор, <CHARNAME>. Согласен ли ты взять нас обоих, или же ни одного из нас?~ */
  IF ~~ THEN REPLY #56903 /* ~На данный момент, ни то, ни другое. Вы вдвоём оставайтесь тут, и ждите меня.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",0))
SetGlobal("bd_npc_camp","locals",0)
~ GOTO 13
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dynaheir")
~ THEN REPLY #56904 /* ~Возвращайся в лагерь с Минском. Надеюсь, в скором времени мы снова сможем поговорить.~ */ DO ~ActionOverride("minsc",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ GOTO 13
  IF ~~ THEN REPLY #56905 /* ~Я нуждаюсь в следопыте. Оставайтесь оба.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #56906 /* ~Прекрасно.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #65651 /* ~Ты не можешь оставаться выше этих забот, не смягчив своего высокомерия.~ [BD65651] */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 1
  IF ~  !Dead("minsc")
!InParty("minsc")
Range("minsc",30)
~ THEN EXTERN ~BDMINSC~ 14
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 17 // from:
  SAY #65657 /* ~Я слишком долго гонялась за тенью. Я должна сосредоточить своё внимание на задаче, которую поставили мне мои сёстры.~ [BD65657] */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_minsc_followup","global",3)
AreaCheck("bd0108")
~ THEN BEGIN 18 // from:
  SAY #56946 /* ~Хватит, друг мой. Расскажи лучше в подробностях про своего хомячка, мне он так нравится... О, кто это? Погодите ка, да я знаю тебя, ты <CHARNAME>, верно?~ [BD56946] */
  IF ~~ THEN REPLY #56947 /* ~Так и есть. Рад снова встретить тебя, Динахейр.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 19
  IF ~~ THEN REPLY #56948 /* ~Вижу моя слава идёт впереди меня. Обычно она плетётся где-то позади. ~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 19
  IF ~~ THEN REPLY #56949 /* ~Ты думаешь что знаешь меня, но это не так.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0 18.1 18.2
  SAY #56950 /* ~Чем я могу тебе помочь сегодня?~ */
  IF ~~ THEN REPLY #56951 /* ~Я иду на север, присоединяйся ко мне. На рассвете у меня встреча с Каэлар, Сияющей Леди.~ */ GOTO 23
  IF ~~ THEN REPLY #56952 /* ~Вскоре мне предстоит встретиться с Каэлар Аргент, Сияющей Леди. Ты можешь что-нибудь рассказать про неё?~ */ GOTO 20
  IF ~~ THEN REPLY #56953 /* ~Крайне мало, миледи. Думаю будет лучше, если ты просто отдохнёшь сегодня как следует, и ни о чём не будешь беспокоиться, ведь ты и так уже сделала всё, что могла.~ */ GOTO 29
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #56954 /* ~Я знаю кое-что про эту женщину. Некоторые думают, что она может быть дочкой какого-нибудь божества... возможно даже Баала... Она привлекает слишком много внимания и нужно выяснить кто она, и это именно та причина, по которой я всё ещё здесь. Когда ты выдвигаешься ей на встречу?~ [BD56954] */
  IF ~~ THEN REPLY #56955 /* ~Ты присоединишься ко мне?~ */ GOTO 21
  IF ~~ THEN REPLY #56956 /* ~Скоро. Дворец Герцогов послал сюда солдат Пламенного Кулака. У меня еще куча дел с которыми мне нужно разобраться перед их приходом. Если хочешь, можешь присоединиться к моей группе, буду рад.~ */ EXTERN ~BDMINSC~ 39
  IF ~~ THEN REPLY #56957 /* ~Я пойду прямо сейчас, подальше от тебя. Остальное тебя не касается.~ */ GOTO 29
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #56958 /* ~Хотелось бы. Я должна выяснить кто такая эта Каэлар.~ [BD56958] */
  IF ~~ THEN REPLY #56959 /* ~Тогда собирай вещички, и сразу в путь.~ */ EXTERN ~BDMINSC~ 41
  IF ~~ THEN REPLY #56960 /* ~Отряд Пламенного Кулака уже отправился от Дворца Герцогов, и вскоре будет тут. Мне нужно разобраться с некоторыми проблемами, пока они не прибыли. Увидимся после всей этой суматохи.~ */ EXTERN ~BDMINSC~ 39
  IF ~~ THEN REPLY #56961 /* ~Пламенному Кулаку нужна будет твоя помощь, а мне нет. Оставайся здесь.~ */ GOTO 29
END

IF ~~ THEN BEGIN 22 // from:
  SAY #34745 /* ~Сколько раз я должна повторять твоей, Минск, что я не собираюсь спорить с Бу о... <CHARNAME>? Всё в порядке? Почему твоя здесь?~ [BD34745] */
  IF ~~ THEN REPLY #34746 /* ~Мне нужна твоя помощь, Динахейр.~ */ GOTO 28
  IF ~~ THEN REPLY #34747 /* ~Давненько не доводилось слышать такого старательного коверканья всеобщего языка. Мне этого не хватало.~ */ GOTO 27
  IF ~~ THEN REPLY #34748 /* ~Завтра утром я отправлюсь на север в Замок Драконьего Копья. Я хочу, чтобы ты присоединилась ко мне.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 19.0 22.2 27.2 28.1 28.3 30.0
  SAY #34749 /* ~Твоя собирается сразиться с Сияющей Леди, да?~ [BD34749] */
  IF ~~ THEN REPLY #34750 /* ~Она пыталась убить не только меня, но и того, кто мне очень дорог. Я не могу это так оставить.~ */ GOTO 24
  IF ~~ THEN REPLY #34751 /* ~Мне не приходиться выбирать. Она подослала ко мне ассасинов сегодня утром.~ */ GOTO 24
  IF ~~ THEN REPLY #34752 /* ~Я причиню ей гораздо больше страданий, если получится.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0 23.1 23.2 31.0
  SAY #34753 /* ~Я знаю об этой женщине. Есть люди, которые верят, что она дочь божества, возможно, даже дитя Баала... Ее следует получше изучить, поэтому я до сих пор остаюсь в регионе.~ [BD34753] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0 32.1
  SAY #34754 /* ~Предложение принимается. Минск и я отправимся с твоею на север.~ [BD34754] */
  IF ~~ THEN EXTERN ~BDMINSC~ 40
END

IF ~~ THEN BEGIN 26 // from:
  SAY #34756 /* ~Конечно. Мы бы пропали без того хомяка.~ [BD34756] */
  IF ~~ THEN EXTERN ~BDMINSC~ 41
END

IF ~~ THEN BEGIN 27 // from: 22.1
  SAY #34763 /* ~Не понимаю о чём ты. Слова на всеобщем не могут звучать лучше, чем из моих уст.~ [BD34763] */
  IF ~~ THEN REPLY #34764 /* ~Я говорю о том, что ты обладаешь уникальной способностью обращаться со словами. Далеко не привлекательной.~ */ GOTO 28
  IF ~~ THEN REPLY #34765 /* ~Я даже не стану пробовать говорить этим стилем.~ */ GOTO 28
  IF ~~ THEN REPLY #34766 /* ~Скоро я отправлюсь в путешествие на север в Замок Драконьего Копья. Я хочу, чтобы ты присоединилась ко мне.~ */ GOTO 23
END

IF ~~ THEN BEGIN 28 // from: 22.0 27.0 27.1
  SAY #34767 /* ~Что твоя хочет от меня?~ [BD34767] */
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #34768 /* ~Составь мне компанию. Скоро я отправлюсь на север и хочу, чтобы ты присоединилась ко мне.~ */ EXTERN ~BDSAFANJ~ 4
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #34768 /* ~Составь мне компанию. Скоро я отправлюсь на север и хочу, чтобы ты присоединилась ко мне.~ */ GOTO 23
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN REPLY #34769 /* ~Мне нужна помощь. Даже Минск уже понял: ОЧЕВИДНО, что мне нужна помощь. Но более того, мне нужны люди, которым я могу доверять в путешествии в Замок Драконьего Копья.~ */ EXTERN ~BDSAFANJ~ 4
  IF ~  !IsValidForPartyDialogue("Safana")
~ THEN REPLY #34769 /* ~Мне нужна помощь. Даже Минск уже понял: ОЧЕВИДНО, что мне нужна помощь. Но более того, мне нужны люди, которым я могу доверять в путешествии в Замок Драконьего Копья.~ */ GOTO 23
  IF ~~ THEN REPLY #34770 /* ~Даже не знаю. Прости за вторжение, Динахейр. Теперь я оставлю тебя и Минска заниматься своими делами.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 19.2 20.2 21.2 28.4
  SAY #52679 /* ~Прощай, тогда, каковы бы ни были твои планы на будущее.~ [BD52679] */
  IF ~~ THEN DO ~AddJournalEntry(59697,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #34771 /* ~Путешествие?~ */
  IF ~~ THEN REPLY #34772 /* ~Завтра утром я отправляюсь на север с Пламенным Кулаком.~ */ GOTO 23
  IF ~~ THEN REPLY #34773 /* ~Каэлар, Сияющая Леди, пыталась убить меня и Имоен. Я не могу так это оставить.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #34774 /* ~Каэлар, Сияющая Леди...~ */
  IF ~~ THEN GOTO 24
END

IF ~  AreaCheck("bd0108")
Global("bd_minsc_followup","global",3)
Global("bd_minsc_join","global",0)
~ THEN BEGIN 32 // from:
  SAY #38724 /* ~Да? Тебе еще что-то нужно?~ [BD38724] */
  IF ~~ THEN REPLY #38725 /* ~Нет, нет. Могу ли я что-то сделать для тебя?~ */ GOTO 33
  IF ~~ THEN REPLY #52680 /* ~Я передумал<PRO_HIMHER>, Динахейр. Поразмыслив, я считаю, что в моих поисках может пригодиться помощь от тебя и Минска.~ */ GOTO 25
  IF ~~ THEN REPLY #38727 /* ~Нет. Я как раз обдумываю свой следующий шаг.~ */ GOTO 36
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #38728 /* ~Хм-м. Знаешь ли ты своего врага? Я хочу узнать больше об этой Каэлар Аргент.~ [BD38728] */
  IF ~~ THEN REPLY #38729 /* ~Как и я. К сожалению, всё что я знаю, так это то, что она выгнала тысячи жителей из своих домов и пыталась убить меня и Имоен.~ */ GOTO 34
  IF ~~ THEN REPLY #38730 /* ~Ты знаешь столько же, сколько и я. Возможно, чуть больше.~ */ GOTO 34
  IF ~~ THEN REPLY #38731 /* ~Она попыталась убить меня и Имоен и заплатит за свою ошибку. Это всё, что тебе нужно знать.~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 33.0 33.1 35.0
  SAY #38732 /* ~Возможно, спустя какое-то время ее мотивы станут яснее. Удачи тебе в твоем деле. Если тебе потребуется моя помощь — просто скажи об этом.~ [BD38732] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from: 33.2
  SAY #38736 /* ~Уверенность твоя сильна, но некоторые из нас не разделяют желания убивать тех, о ком мы ничего не знаем.~ [BD38736] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 36 // from: 32.2
  SAY #38740 /* ~Мудро. Дай знать, когда примешь решение.~ [BD38740] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",57)
See("Minsc")
!InParty("Minsc")
~ THEN BEGIN 37 // from:
  SAY #35404 /* ~Скоро мы отправимся? Минск уже рвется в путешествие. Боюсь, его энтузиазм вызовет некоторые... проблемы.~ */
  IF ~~ THEN REPLY #35405 /* ~Скоро.~ */ GOTO 40
  IF ~~ THEN REPLY #35406 /* ~Не нужно упрекать его за энтузиазм.~ */ GOTO 41
  IF ~~ THEN REPLY #35407 /* ~Пылающий Кулак удержит его от глупостей.~ */ GOTO 41
  IF ~~ THEN REPLY #56319 /* ~Пойдем со мной. Я буду присматривать за ним.~ */ GOTO 42
END

IF ~  Global("bd_plot","global",57)
OR(2)
!See("Minsc")
InParty("Minsc")
~ THEN BEGIN 38 // from:
  SAY #56320 /* ~Мы скоро выступим? Я хочу увидеть эту Каэлар Аргент как можно скорее.~ [BD56320] */
  IF ~~ THEN REPLY #35405 /* ~Скоро.~ */ GOTO 40
  IF ~~ THEN REPLY #56321 /* ~Тогда пойдём со мной. Я планирую увидеться с Сияющей Леди при первой возможности.~ */ GOTO 43
  IF ~~ THEN REPLY #56322 /* ~Как и я, но легендарный Пламенный Кулак, похоже, не в состоянии подготовиться быстрее, чем сонные черепахи.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.2
  SAY #66847 /* ~Большие колеса вращаются медленно. Так всегда бывает.~ [BD66847] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 37.0 38.0
  SAY #35408 /* ~Хорошо. Это хорошо.~ [BD35408] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 37.1 37.2
  SAY #35409 /* ~Ну раз ты так говоришь...~ [BD35409] */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 37.3
  SAY #56323 /* ~Да... если кто-нибудь и может сдержать его рвение, так это ты. Очень хорошо, мы с тобой.~ [BD56323] */
  IF ~~ THEN DO ~ActionOverride("MINSC",JoinParty())
JoinParty()
~ EXIT
  IF ~  Global("bd_minsc_join","global",0)
~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
SetGlobal("bd_minsc_join","global",1)
AddJournalEntry(59635,INFO)
ActionOverride("MINSC",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 38.1
  SAY #56324 /* ~Она заинтересована тобой... Да. Присоединившись к тебе, вероятно, поможет достигнуть мои цели, так что я присоединяюсь.~ [BD56324] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
  IF ~  Global("bd_minsc_join","global",0)
~ THEN DO ~SetGlobal("bd_minsc_followup","global",3)
SetGlobal("bd_minsc_join","global",1)
AddJournalEntry(59637,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #39713 /* ~Я уже думала, что никогда тебя не увижу, <CHARNAME>. Учитывая то, что мне известно, я бы предпочла именно это. Тебе повезло иметь опору, такую упорную, как Имоен.~ [BD39713] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 100
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 104
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 50
  IF ~  !Dead("MINSC")
InMyArea("MINSC")
~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.3
  SAY #39714 /* ~Если бы не она, ни я, ни Минск не пошли бы искать тебя, и уж точно бы не стали помогать избежать правосудия.~ [BD39714] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 100
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 104
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 50
END

IF ~~ THEN BEGIN 46 // from:
  SAY #69873 /* ~Приятно видеть тебя, <CHARNAME>. Я рада, что Совет видит не только наследственность твоей крови, но и твои дела.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 101
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 105
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 51
END

IF ~~ THEN BEGIN 47 // from:
  SAY #39733 /* ~Имоен? Это ты организовала освобождение?~ [BD39733] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 107
END

IF ~~ THEN BEGIN 48 // from:
  SAY #39736 /* ~Не так тревожно, как снова оказаться за решеткой, не так ли?~ [BD39736] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 108
END

IF ~~ THEN BEGIN 49 // from:
  SAY #68988 /* ~Мои сёстры велели мне узнать всё, что могу об отпрыске Баала. Твоя подруга Имоен посулила, что я мало узнаю, если ты умрёшь, вот поэтому я согласилась помочь в этом приключении, несмотря на то что я нахожу его неприятным.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
  IF ~  !Dead("MINSC")
InMyArea("MINSC")
!InParty("MINSC")
~ THEN EXTERN ~BDMINSC~ 51
END

IF ~~ THEN BEGIN 50 // from:
  SAY #39744 /* ~Я уже думала, что никогда тебя не увижу, <CHARNAME>. Учитывая то, что мне известно, я бы предпочла именно это. Тебе повезло иметь опору, такую упорную, как Имоен.~ [BD39744] */
  IF ~~ THEN DO ~JoinParty()
~ EXTERN ~BDIMOEN~ 121
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN DO ~JoinParty()
~ EXTERN ~BDKHALID~ 110
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN DO ~JoinParty()
~ EXTERN ~BDJAHEIR~ 55
  IF ~  !Dead("MINSC")
InMyArea("MINSC")
~ THEN DO ~JoinParty()
~ GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.3
  SAY #39745 /* ~Если бы не она, ни я, ни Минск не пошли бы искать тебя, и уж точно бы не стали помогать избежать правосудия.~ [BD39745] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 121
  IF ~  !Dead("KHALID")
InMyArea("KHALID")
!InParty("KHALID")
~ THEN EXTERN ~BDKHALID~ 110
  IF ~  !Dead("JAHEIRA")
InMyArea("JAHEIRA")
!InParty("JAHEIRA")
~ THEN EXTERN ~BDJAHEIR~ 55
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39757 /* ~Имоен? Это ты организовала освобождение?~ [BD39757] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 123
END

IF ~~ THEN BEGIN 53 // from:
  SAY #39775 /* ~С ней бы ты не попал<PRO_HIMHER> в заключение, а невинная девочка осталась бы жива.~ [BD39775] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 54 // from:
  SAY #66226 /* ~Да? Что ты от меня хочешь?~ [BD66226] */
  IF ~  See("Minsc")
!InParty("Minsc")
!Dead("minsc")
~ THEN REPLY #66227 /* ~Твоей компании, Динахейр. Ты присоединишься ко мне снова?~ */ GOTO 55
  IF ~  OR(3)
!See("Minsc")
InParty("Minsc")
Dead("minsc")
~ THEN REPLY #66227 /* ~Твоей компании, Динахейр. Ты присоединишься ко мне снова?~ */ GOTO 56
  IF ~~ THEN REPLY #66228 /* ~Я ничего не хочу от тебя, ведьма. По крайней мере, не сейчас.~ */ GOTO 57
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #66229 /* ~Ты должен знать, что я не могу присоединиться к тебе без Минска.~ */
  IF ~~ THEN REPLY #66230 /* ~Я это знаю. Я хочу, чтобы вы оба присоединились ко мне ещё раз.~ */ GOTO 56
  IF ~~ THEN REPLY #66231 /* ~Ох, чёрт возьми. Я и забыл про безумца. Ладно, тогда оставайся здесь, я справлюсь сам.~ */ GOTO 57
  IF ~~ THEN REPLY #66232 /* ~Я подумаю. А пока я не решил, оставайся здесь, хорошо?~ */ GOTO 58
END

IF ~~ THEN BEGIN 56 // from: 54.1 55.0
  SAY #66233 /* ~Ты очаровательный экземпляр, <CHARNAME>. За время, проведённое с тобой, я узнаю всё больше о потомстве Баала. Конечно, я присоединюсь к тебе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
  IF ~  See("Minsc")
!InParty("Minsc")
!Dead("minsc")
~ THEN DO ~JoinParty()
ActionOverride("minsc",JoinParty())
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 54.2 55.1
  SAY #66234 /* ~Пусть будет так. Если ты изменишь своё мнение, ты знаешь, где меня можно найти. А до тех пор, прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from: 55.2
  SAY #66235 /* ~Как хочешь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_minsc_followup","global",3)
~ THEN BEGIN 59 // from:
  SAY #65863 /* ~Да? И чем он может быть полезен для тебя?~ [BD65863] */
  IF ~  BeenInParty("dynaheir")
~ THEN REPLY #65864 /* ~Ты хорошо послужила мне в прошлом, Динахейр. Я хотел бы, чтобы ты присоединилась ко мне снова.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 61
  IF ~~ THEN REPLY #65865 /* ~Ты - явно волшебница немалой силы. Я хотел бы, чтобы ты сопровождала меня в моем путешествии.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 60
  IF ~  !BeenInParty("dynaheir")
~ THEN REPLY #65866 /* ~Ты Рашеми, да? Как тебя зовут?~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 62
  IF ~~ THEN REPLY #65867 /* ~У меня нет ни времени, ни желания говорить с тобой сейчас.~ */ DO ~SetGlobal("bd_minsc_followup","global",3)
~ GOTO 63
END

IF ~~ THEN BEGIN 60 // from: 59.1
  SAY #65868 /* ~Я много слышала о тебе во Вратах Балдура - я многому могла бы научиться у тебя. Но я не могу присоединиться к тебе одна. Я не могу разлучиться с моим другом Минском.~ */
  IF ~~ THEN EXTERN ~BDMINSC~ 70
END

IF ~~ THEN BEGIN 61 // from: 59.0
  SAY #65870 /* ~Если ты хочешь, чтобы я была в твоей группе, ты должен взять Минска тоже.~ */
  IF ~  !BeenInParty("minsc")
~ THEN REPLY #65871 /* ~Я буду рад предложить вам обоим сражаться вместе со мной.~ */ EXTERN ~BDMINSC~ 69
  IF ~  BeenInParty("minsc")
~ THEN REPLY #65872 /* ~Твоего телохранителя? Я бы и сам хотел, чтобы он присоединился ко мне.~ */ EXTERN ~BDMINSC~ 69
  IF ~~ THEN REPLY #65873 /* ~Подожди меня здесь. Я должен подумать об этом.~ */ GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 59.2
  SAY #65874 /* ~Да, я ведьма из Рашемена. Меня зовут Динахейр. А это мой компаньон, Минск.~ */
  IF ~~ THEN EXTERN ~BDMINSC~ 71
END

IF ~~ THEN BEGIN 63 // from: 59.3 61.2
  SAY #65875 /* ~Если так хочешь, пусть так и будет. Прощай.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 64 // from:
  SAY #65844 /* ~Это к лучшему.~ */
  IF ~~ THEN EXTERN ~BDMINSC~ 65
END

IF ~~ THEN BEGIN 65 // from:
  SAY #65857 /* ~Приятно познакомиться. Я много слышала о тебе, <CHARNAME>, с тех пор, как мы пришли во Врата Балдура. Рада наконец с тобой встретиться.~ */
  IF ~~ THEN REPLY #65858 /* ~Я тоже. Не могла бы ты присоединиться ко мне вместе с Минском?~ */ EXTERN ~BDMINSC~ 69
  IF ~~ THEN REPLY #65859 /* ~Я рад, что вы оба приняли участие в этом походе. Возможно, мы позже ещё поговорим.~ */ GOTO 67
END

IF ~~ THEN BEGIN 66 // from:
  SAY #65861 /* ~Если ты хочешь, чтобы мы были с тобой, мы присоединимся к тебе на время.~ */
  IF ~~ THEN DO ~SetGlobal("bd_minsc_join","global",1)
ActionOverride("Minsc",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 65.1
  SAY #65862 /* ~Я надеюсь на это. И надеюсь многому у тебя научиться.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 68 // from:
  SAY #56852 /* ~Твоя любезность не знает границ, <CHARNAME>. Прекрасно. Мы временно составим тебе компанию.~ */
  IF ~~ THEN DO ~ActionOverride("minsc",JoinParty())
JoinParty()
~ EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 69 // from:
  SAY #56870 /* ~Что <CHARNAME>? Ты что-то хотел от меня?~ [BD56870] */
  IF ~  See("Minsc")
!InParty("Minsc")
!Dead("minsc")
~ THEN REPLY #56871 /* ~Я бы хотел, чтобы ты и Минск, присоединились ко мне.~ */ GOTO 70
  IF ~  OR(3)
!See("Minsc")
InParty("Minsc")
Dead("minsc")
~ THEN REPLY #56872 /* ~Я хочу, чтобы ты пошла со мной, Динахейр.~ */ GOTO 71
  IF ~  OR(3)
!See("Minsc")
InParty("Minsc")
Dead("minsc")
~ THEN REPLY #56873 /* ~Моя леди, рад видеть вас.~ */ GOTO 71
  IF ~  See("Minsc")
!InParty("Minsc")
!Dead("minsc")
~ THEN REPLY #56873 /* ~Моя леди, рад видеть вас.~ */ EXTERN ~BDMINSC~ 78
  IF ~~ THEN REPLY #56874 /* ~Именно сейчас? Я не нуждаюсь в тебе, и во всём что ты можешь мне предложить.~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 69.0 73.0
  SAY #56875 /* ~Ты мудр. Конечно же мы пойдём с тобой.~ */
  IF ~~ THEN DO ~ActionOverride("minsc",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 69.1 69.2
  SAY #56876 /* ~Мудрое решение. Я присоединюсь к тебе на время, по крайней мере.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 72 // from: 69.4
  SAY #56877 /* ~Если ты передумаешь, ты знаешь где меня искать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #56879 /* ~Я не расстанусь со своим другом. Возьмешь ли ты его тоже?~ */
  IF ~~ THEN REPLY #56880 /* ~Разумеется.~ */ GOTO 70
  IF ~~ THEN REPLY #56881 /* ~Боюсь, это невозможно. Увидимся с тобой позже... с вами обоими... наверное.~ */ EXTERN ~BDMINSC~ 79
  IF ~~ THEN REPLY #56882 /* ~Только в том случае, если ты останешься последней из вичларан, на всём Ториле.~ */ GOTO 75
  IF ~~ THEN REPLY #56883 /* ~Я не хочу, чтобы в моей команде был этот слабоумный.~ */ GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.3 75.0
  SAY #56885 /* ~Прощай. Если будет нужда во мне, ты знаешь где искать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from: 73.2
  SAY #56886 /* ~Удивительно глупый поступок, о котором ты пожалеешь. Но решение твоё, оспаривать его не буду.~ */
  IF ~~ THEN GOTO 74
END
