// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKHALID.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKHALID~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67445 /* ~Я не б-брошу тебя в этот тяжёлый ч-час. Я о-остаюсь с тобой!~ */
  IF ~~ THEN DO ~SetGlobal("bd_khalid_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60649 /* ~Мне очень жаль, <CHARNAME>, но я-я не могу следовать за тобой дальше.~ [BD60649] */
  IF ~~ THEN REPLY #60650 /* ~Это мне должно быть жаль. Я пытался оправдать твои ожидания, Кхалид, но я не смог. Надеюсь, когда-нибудь ты простишь меня.~ */ GOTO 3
  IF ~~ THEN REPLY #60651 /* ~Прощай, Кхалид. Я буду скучать по тебе, но только потому, что стрелок из меня никудышный.~ */ GOTO 5
  IF ~~ THEN REPLY #60652 /* ~Я боялся, что так и будет. Я надеялся, что ты сможешь закрыть глаза на некоторые мои проступки во имя великого блага. Не стоило быть таким наивным.~ */ GOTO 2
  IF ~~ THEN REPLY #60653 /* ~Тогда возвращайся к себе в лес. Нам обоим будет лучше, когда ты окажешься там.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #60654 /* ~Добро не р-рождается о-от зла. Тому, ч-что ты сделал, н-нет оправдания. Я больше н-не стану п-принимать в этом участия. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDJAHEIJ~ 105
END

IF ~~ THEN BEGIN 3 // from: 1.0 5.0
  SAY #60656 /* ~Нечего п-прощать. Мы те, к-кем являемся. В конце концов, мы с-слишком разные. Такова ж-жизнь. П-прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDJAHEIJ~ 105
END

IF ~~ THEN BEGIN 4 // from: 1.3 5.1 5.2
  SAY #60657 /* ~Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDJAHEIJ~ 106
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #60659 /* ~Н-не понял. Ты хочешь п-пристрелить меня?~ */
  IF ~~ THEN REPLY #60660 /* ~Прости, я пытался пошутить, но, похоже, неудачно.~ */ GOTO 3
  IF ~~ THEN REPLY #60661 /* ~Вначале я не хотел, но теперь...~ */ GOTO 4
  IF ~~ THEN REPLY #60662 /* ~Убирайся. Живо.~ */ GOTO 4
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66297 /* ~Т-ты хочешь, чтобы я ушёл?~ [BD66297] */
  IF ~  IsValidForPartyDialogue("jaheira")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("khalid")
~ THEN REPLY #66298 /* ~Иди ко входу в склеп и жди меня там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 7
  IF ~  !IsValidForPartyDialogue("jaheira")
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("khalid")
~ THEN REPLY #66298 /* ~Иди ко входу в склеп и жди меня там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #66299 /* ~Подожди меня здесь. Когда ты мне понадобишься, я вернусь.~ */ GOTO 7
  IF ~  !IsValidForPartyDialogue("jaheira")
~ THEN REPLY #66299 /* ~Подожди меня здесь. Когда ты мне понадобишься, я вернусь.~ */ GOTO 8
  IF ~~ THEN REPLY #66300 /* ~Вовсе нет. Мне пригодится любая помощь, которую я могу получить здесь...~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2
  SAY #66301 /* ~Ты хочешь р-разделить меня и Джахейру?~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 3
  IF ~  Gender(Player1,MALE)
~ THEN EXTERN ~BDJAHEIJ~ 2
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.3
  SAY #66303 /* ~Я сделаю, как ты просишь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.4
  SAY #66304 /* ~Т-тогда я останусь с т-тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 10 // from:
  SAY #57122 /* ~Чего же ты хочешь от меня, <CHARNAME>?~ [BD57122] */
  IF ~  !IsValidForPartyDialogue("jaheira")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("khalid")
~ THEN REPLY #57123 /* ~Возвращайся в лагерь, Кхалид. На данный момент, там твоя помощь будет полезнее.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 12
  IF ~  IsValidForPartyDialogue("jaheira")
GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("khalid")
~ THEN REPLY #57123 /* ~Возвращайся в лагерь, Кхалид. На данный момент, там твоя помощь будет полезнее.~ */ GOTO 11
  IF ~  !IsValidForPartyDialogue("jaheira")
~ THEN REPLY #57124 /* ~Нам нужно временно разделиться. Подожди меня здесь.~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #57124 /* ~Нам нужно временно разделиться. Подожди меня здесь.~ */ GOTO 11
  IF ~~ THEN REPLY #57125 /* ~Хм? Ох, прости, Кхалид. Я лишь сказал то, что вижу.~ */ GOTO 17
  IF ~~ THEN REPLY #57126 /* ~Держись рядом со мной. И ради всего святого, держи язык за зубами.~ */ GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 10.1 10.3
  SAY #57127 /* ~Я н-немогу, я не брошу Джахейру. Я н-не переживу очередное расставание с н-ней.~ */
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("khalid")
~ THEN REPLY #57128 /* ~Вполне справедливо. Джахейра, возвращайся в лагерь с Кхалидом, пожалуйста.~ */ DO ~ActionOverride("jaheira",SetGlobal("bd_npc_camp","locals",1))
SetGlobal("bd_npc_camp","locals",1)
~ EXTERN ~BDJAHEIJ~ 5
  IF ~~ THEN REPLY #57129 /* ~Этому не бывать. Джахейра, оставайтесь тут с Кхалидом. Я вернусь, когда буду нуждаться в вас.~ */ EXTERN ~BDJAHEIJ~ 6
  IF ~~ THEN REPLY #57130 /* ~Понятно. Если вы такие неразлучные, тогда оставайтесь со мной оба.~ */ GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #57131 /* ~Если с-считаешь, что т-так лучше, тогда я н-немедленно ухожу. До-до свидания.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #57133 /* ~У-увидимся с т-тобой в л-лагере.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("jaheira",SetGlobal("bd_joined","locals",0))
ActionOverride("jaheira",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("jaheira",JumpToObject("khalid"))
ActionOverride("jaheira",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("jaheira",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.2
  SAY #57134 /* ~Ты-ты уверен, что хочешь так р-распорядиться? Хорошо. В этот ра-раз я о-останусь здесь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #57136 /* ~Береги с-се-себя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
ActionOverride("jaheira",SetGlobal("bd_joined","locals",0))
ActionOverride("jaheira",ChangeAIScript("bdparty",DEFAULT))
ActionOverride("jaheira",JumpToObject("khalid"))
ActionOverride("jaheira",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("jaheira",LeaveParty())
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.5
  SAY #57137 /* ~Я по-постараюсь выполнить твою п-просьбу.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 10.4
  SAY #57138 /* ~Значит я о-останусь с то-тобой.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 11.2
  SAY #57139 /* ~Мы в ме-месте. Только это имеет з-значение.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from:
  SAY #65648 /* ~Давай оставим это до д-другого раза, дорогая. Прошло слишком много времени с тех пор, как мы могли проводить время вместе без нависшей над нами тени г-гибели или другой напасти.~ */
  IF ~~ THEN EXTERN ~BDRAYPHU~ 1
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
Global("bd_bridgefort_saved","GLOBAL",1)
~ THEN BEGIN 20 // from:
  SAY #65655 /* ~С-спасибо ещё раз за то, что ты сделал в Бриджфорте, а также здесь. Побережье Меча м-многим тебе обязано.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
Global("bd_bridgefort_saved","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #65656 /* ~Я не был д-доволен тем, как ты поступил в Бриджфорте. Но, в конце концов, было д-достигнуто общее благо. Пусть же прошлое останется в прошлом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #43774 /* ~Джегг? Это твой г-голос я слышу? Что с тобой с-случилось?~ */
  IF ~~ THEN EXTERN ~BDJEGG~ 31
END

IF ~  Global("bd_mdd206","global",1)
~ THEN BEGIN 23 // from:
  SAY #42374 /* ~Джахейра, любовь моя! Прошло уже несколько дней после твоей последней весточки. Я боялся...~ */
  IF ~~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXTERN ~BDJAHEIJ~ 15
END

IF ~~ THEN BEGIN 24 // from:
  SAY #42376 /* ~И ты никогда не избавишься от меня. Клянусь.~ */
  IF ~~ THEN REPLY #42377 /* ~Я дам вам побыть одним. Недалеко отсюда находится лагерь Пламенного Кулака. Встретимся там, когда я вернусь.~ */ EXTERN ~BDJAHEIJ~ 17
  IF ~~ THEN REPLY #42378 /* ~Оставь приветствие на потом... ну же, у нас много работы.~ */ GOTO 25
  IF ~~ THEN REPLY #42379 /* ~Позволю себе не согласиться.~ */ EXTERN ~BDJAHEIJ~ 16
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #42386 /* ~Мне всё равно, куда я иду, до тех пор, пока я-я-я со своей любимой.~ */
  IF ~~ THEN DO ~AddJournalEntry(66739,INFO)
JoinParty()
~ EXIT
  IF ~  Global("chapter","global",9)
~ THEN DO ~AddJournalEntry(59714,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #45252 /* ~Этот тот момент, которого мы т-так ждали. К оружию! Пришло время Бриджфорта нанести ответный удар!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #36838 /* ~Что такое? Что происходит?... Минутку... <CHARNAME>? Это ты?~ [BD36838] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 28 // from:
  SAY #36848 /* ~Что такое? Ч-что происходит?.. Минутку... Джахейра? Это правда ты?~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 23
END

IF ~~ THEN BEGIN 29 // from:
  SAY #36851 /* ~Может и нет... но мне кажется прошла вечность.~ */
  IF ~~ THEN GOTO 30
END

IF ~  GlobalLT("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
~ THEN BEGIN 30 // from: 27.0 29.0
  SAY #57924 /* ~Мой друг! Я рад тебя видеть. Что ты здесь делаешь?~ [BD57924] */
  IF ~~ THEN REPLY #57925 /* ~Мы с компанией Пламенного Кулака пришли, чтобы освободить Бриджфорт, а затем двинуться на Замок Драконьего Копья.~ */ DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ GOTO 35
  IF ~  !IsValidForPartyDialogue("jaheira")
GlobalGT("bd_jaheira_join","global",0)
~ THEN REPLY #57926 /* ~Я принёс новости о твоей жене. Она в лагере Пламенного Кулака недалеко отсюда.~ */ DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ GOTO 34
  IF ~  Dead("jaheira")
GlobalGT("bd_jaheira_join","global",0)
~ THEN REPLY #57927 /* ~Боюсь, я принёс печальную новость о Джахейре.~ */ DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ GOTO 31
  IF ~~ THEN REPLY #57928 /* ~Делаю первый шаг на моём пути, чтобы уничтожить Каэлар и её «Освободительный поход».~ */ DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ GOTO 35
  IF ~~ THEN REPLY #57929 /* ~А ты что тут делаешь?~ */ DO ~SetGlobal("bd_bridgefort_plot","global",5)
~ GOTO 36
END

IF ~~ THEN BEGIN 31 // from: 30.2
  SAY #57930 /* ~О чём ты говоришь? Говори прямо.~ [BD57930] */
  IF ~~ THEN REPLY #57931 /* ~Она мертва. Мне жаль.~ */ GOTO 32
  IF ~~ THEN REPLY #57932 /* ~Я бы отдал всё, чтобы не говорить тебе этого. Кхалид. Её больше нет. Она мертва.~ */ GOTO 32
  IF ~~ THEN REPLY #57933 /* ~Джахейра мертва. Постарайся пережить эту это, у нас есть более важные дела.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0 31.1 31.2
  SAY #57934 /* ~Мертва. Я не могу в это поверить... нет. Я здесь командир, и я должен думать только об этом.~ [BD57934] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #57935 /* ~Я найду способ воскресить её, когда это всё закончится. А пока что я нужен этим людям. Но, наверняка, у тебя была другая цель прийти сюда?~ [BD57935] */
  IF ~~ THEN REPLY #57936 /* ~Сначала я бы хотел узнать, что ты здесь делаешь.~ */ GOTO 36
  IF ~~ THEN REPLY #57937 /* ~Да. Мы в компании Пламенного Кулака из Врат Балдура пришли сюда, чтобы освободить Бриджфорт, а затем двинуться на Замок Драконьего Копья.~ */ GOTO 35
  IF ~~ THEN REPLY #57938 /* ~Это место - шаг на моём пути, чтобы уничтожить Каэлар Аргент и её так называемый «Освободительный поход».~ */ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 30.1
  SAY #57939 /* ~Джахейра жива? Слава богам. Я за неё так волновался. Но, наверняка, у тебя была другая цель прийти сюда?~ [BD57939] */
  IF ~~ THEN REPLY #57940 /* ~Сначала я бы хотел узнать, что ты здесь делаешь.~ */ GOTO 36
  IF ~~ THEN REPLY #57941 /* ~Да. Меня сопровождает войско Врат Балдура. Мы должны освободить Бриджфорт, а затем двинуться на Замок Драконьего Копья.~ */ GOTO 35
  IF ~~ THEN REPLY #57942 /* ~Это место - шаг на моём пути, чтобы уничтожить Каэлар Аргент и её так называемый «Освободительный поход».~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 30.0 30.3 33.1 33.2 34.1 34.2
  SAY #57943 /* ~Это отличные новости. У нас почти закончились р-ресурсы, и ваша помощь будет неоценимой. П-позволь мне рассказать тебе, что тут случилось.~ [BD57943] */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 30.4 33.0 34.0 35.0
  SAY #57944 /* ~Джахейра и я прибыли на север, чтобы найти спокойное место и приятно провести время вместе. Когда освободители напали на Бриджфорт, мы оказались разделены. Поскольку у меня было здесь больше всех опыта, я принял командование на себя.~ [BD57944] */
  IF ~  OR(3)
CheckStatGT(Player1,14,INT)
CheckStatGT(Player1,13,WIS)
Class(Player1,BARD_ALL)
~ THEN REPLY #57945 /* ~Кхалид, я знаю, что ты с Джахейрой Арфисты. Ты думаешь, я поверю, что вы оказались здесь случайно?~ */ GOTO 37
  IF ~~ THEN REPLY #57946 /* ~И ты оказался внутри в ловушке?~ */ GOTO 39
  IF ~~ THEN REPLY #57947 /* ~Это, должно быть, трудно для вас двоих.~ */ GOTO 39
  IF ~~ THEN REPLY #57948 /* ~Жаль, что здесь не было настоящего генерала, когда началась осада.~ */ GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #57949 /* ~Я не знаю, что ты имеешь в виду. Мы просто искали место для п-пикника...~ [BD57949] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #57950 /* ~Не б-буду тебе врать, Арфисты знали, что Освободительный поход может пройти этой дорогой. Они п-послали нас сюда, чтобы п-перехватить Освободительный поход и задержать его до прибытия Пламенного Кулака.~ [BD57950] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 36.1 36.2 36.3 38.0
  SAY #57951 /* ~Д-действительно. Я оказался у руля тонущего корабля, если ты понимаешь, о чём я. Мы были немедленно окружены и оказались внутри в ловушке. Освободители добираются до запасов, которые мы здесь держим.~ [BD57951] */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #57952 /* ~Наша положение таково: у главных ворот множество освободителей заблокировали проход по мосту. Они называют своего лидера Баргестом.~ [BD57952] */
  IF ~~ THEN GOTO 41
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 122
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #57954 /* ~При поддержке войска Пламенного Кулака, которое ты привёл, у нас может быть шанс в лобовой атаке.~ [BD57954] */
  IF ~~ THEN REPLY #57955 /* ~Отлично. Я поведу Кулак с востока. Твои силы нанесут удар с севера. Мы раздавим лагерь противника с двух сторон, а затем перейдём через Мост Боарескира.~ */ GOTO 42
  IF ~~ THEN REPLY #57956 /* ~Освободительный поход хочет добраться до запасов крепости? Почему бы просто не отдать им их?~ */ GOTO 43
  IF ~~ THEN REPLY #57957 /* ~Возможно. Надо рассмотреть этот вариант.~ */ GOTO 42
  IF ~  !IsValidForPartyDialogue("jaheira")
~ THEN REPLY #57958 /* ~Ты командир, так ведь? Вот и командуй. Принимай решение.~ */ GOTO 42
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #57958 /* ~Ты командир, так ведь? Вот и командуй. Принимай решение.~ */ EXTERN ~BDJAHEIJ~ 24
END

IF ~~ THEN BEGIN 42 // from: 41.0 41.2 41.3 43.0
  SAY #57962 /* ~Я ценю твоё мнение, <CHARNAME>. Осмотри форт и ты увидишь, с чем нам нужно ещё разобраться. А потом скажи мне, какой план действий ты рекомендуешь.~ [BD57962] */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 43 // from: 41.1
  SAY #65914 /* ~Это именно то, что мы пытаемся предотвратить. П-получив запасы Бриджфорта, Освободительный поход сможет выставить больше в-войск в Драконьем Копье.~ [BD65914] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 44 // from: 42.0
  SAY #57963 /* ~Н-начни с волшебника Уинана Гесса. Ты найдёшь его в задней части форта. Он знает состояние нашей обороны. Также поговори с Джегг Хиллкарвер, нашим кузнецом. Она может рассказать тебе о наших з-запасах.~ [BD57963] */
  IF ~~ THEN REPLY #57964 /* ~Я немедленно найду Гесса и Хиллкарвер.~ */ GOTO 45
  IF ~~ THEN REPLY #57965 /* ~Я поговорю с Гессом и Хиллкарвер, но ещё я хочу разведать лагерь освободителей.~ */ GOTO 46
  IF ~~ THEN REPLY #57966 /* ~Если ты не можешь принять решение без меня, я думаю, мне самому придётся найти лучший способ справиться с этим беспорядком.~ */ GOTO 47
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #57967 /* ~Спасибо, <CHARNAME>. Судьба улыбнулась нам, приведя тебя сюда.~ [BD57967] */
  IF ~~ THEN DO ~AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 44.1
  SAY #57968 /* ~Ты можешь покинуть форт так же, как и вошёл, но остерегайся патрулей освободителей. Если ты проберёшься в их лагерь, не высовывайся и не используй своё настоящее имя. Ты можешь спровоцировать войну.~ [BD57968] */
  IF ~~ THEN DO ~AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
END

IF ~~ THEN BEGIN 47 // from: 44.2
  SAY #57969 /* ~Я был бы плохим командиром, если бы не стал принимать во внимание мнение кого-то столь опытного, как ты. Поступай, как пожелаешь, <CHARNAME>, но поторопись.~ [BD57969] */
  IF ~~ THEN DO ~AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59762,QUEST)
ActionOverride("bdbfort",EscapeArea())
EscapeAreaMove("bd2000",2900,1310,E)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
GlobalGT("bd_jegg_plot","global",0)
GlobalLT("bd_wynan_plot","global",2)
~ THEN BEGIN 48 // from:
  SAY #65915 /* ~Ты должен п-поговорить с Уинаном Гессом, когда будешь оценивать наше положение. Я рад, что ты здесь, чтобы п-помочь нам.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
Global("bd_jegg_plot","global",0)
!GlobalLT("bd_wynan_plot","global",2)
~ THEN BEGIN 49 // from:
  SAY #65916 /* ~Поговори с Джегг Хиллкарвер, нашим кузнецом. Я рад, что ты здесь, чтобы помочь нам.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
Global("bd_jegg_plot","global",0)
GlobalLT("bd_wynan_plot","global",2)
~ THEN BEGIN 50 // from:
  SAY #57970 /* ~Тебе надо поговорить с Уинаном Гессом и Джегг Хиллкарвер в форте. Я рад, что ты здесь, чтобы помочь нам.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
GlobalGT("bd_jegg_plot","global",0)
!GlobalLT("bd_wynan_plot","global",2)
GlobalLT("bd_bf_action_plan","global",2)
~ THEN BEGIN 51 // from:
  SAY #57971 /* ~Мой друг, ты вернулся.~ [BD57971] */
  IF ~  Global("bd_bf_action_plan","global",0)
~ THEN REPLY #65917 /* ~Я поговорил с Гессом о наших защитниках и с Хиллкарвер о наших запасах.~ */ DO ~SetGlobal("bd_bf_action_plan","global",1)
AddJournalEntry(65934,QUEST)
~ GOTO 52
  IF ~  !Global("bd_bf_action_plan","global",0)
Global("bd_fists_attack","global",2)
~ THEN REPLY #59763 /* ~Пришло время атаковать, Кхалид. Пламенный Кулак готов присоединиться к нам.~ */ GOTO 56
  IF ~  !Global("bd_bf_action_plan","global",0)
~ THEN REPLY #57972 /* ~Я обдумал план наших действий, Кхалид. Я знаю, что мы должны делать с Освободительным походом.~ */ GOTO 55
  IF ~  !Global("bd_bf_action_plan","global",0)
Global("BD2100GL","GLOBAL",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57973 /* ~Мне надо поговорить с тобой о том, что камень заклинаний отравляет крепость.~ */ GOTO 75
  IF ~  False()
!Global("bd_bf_action_plan","global",0)
Global("BD_SDD223","GLOBAL",0)
!Dead("JAHEIRA")
~ THEN REPLY #57974 /* ~Ты, кажется, чем-то обеспокоен, Кхалид. Ты хочешь у меня что-то спросить?~ */ GOTO 79
  IF ~  False()
!Global("bd_bf_action_plan","global",0)
Global("BD_SDD223","GLOBAL",1)
PartyHasItem("BDSILK01")
~ THEN REPLY #57975 /* ~Я нашёл шёлк паука, который был тебе нужен, Кхалид.~ */ GOTO 85
  IF ~~ THEN REPLY #65918 /* ~Одну минуту. Я сейчас вернусь.~ */ GOTO 54
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #65919 /* ~И что ты н-надумал?~ */
  IF ~  Global("bd_fists_attack","global",2)
~ THEN REPLY #59763 /* ~Пришло время атаковать, Кхалид. Пламенный Кулак готов присоединиться к нам.~ */ GOTO 56
  IF ~~ THEN REPLY #57972 /* ~Я обдумал план наших действий, Кхалид. Я знаю, что мы должны делать с Освободительным походом.~ */ GOTO 55
  IF ~  Global("BD2100GL","GLOBAL",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57973 /* ~Мне надо поговорить с тобой о том, что камень заклинаний отравляет крепость.~ */ GOTO 75
  IF ~  False()
Global("BD_SDD223","GLOBAL",0)
!Dead("JAHEIRA")
~ THEN REPLY #57974 /* ~Ты, кажется, чем-то обеспокоен, Кхалид. Ты хочешь у меня что-то спросить?~ */ GOTO 79
  IF ~  False()
Global("BD_SDD223","GLOBAL",1)
PartyHasItem("BDSILK01")
~ THEN REPLY #57975 /* ~Я нашёл шёлк паука, который был тебе нужен, Кхалид.~ */ GOTO 85
  IF ~~ THEN REPLY #57976 /* ~Я хотел свериться с твоим мнением, пока я продолжаю оценивать варианты.~ */ GOTO 53
  IF ~~ THEN REPLY #57977 /* ~Мне надо ещё подумать. Мы поговорим позже.~ */ GOTO 54
END

IF ~~ THEN BEGIN 53 // from: 52.5
  SAY #57978 /* ~Мы продолжаем сдерживать Освободительный поход, но время у нас на исходе. Поторопись, мой друг.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 54 // from: 51.6 52.6
  SAY #57979 /* ~Прощай.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 51.2 52.1
  SAY #57980 /* ~Что ты решил?~ */
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #57981 /* ~Чем дольше мы ждём, тем больше вероятность того, что Освободительный поход получит подкрепление. Пришло время сразится с нашим врагом.~ */ GOTO 56
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #57981 /* ~Чем дольше мы ждём, тем больше вероятность того, что Освободительный поход получит подкрепление. Пришло время сразится с нашим врагом.~ */ EXTERN ~BDMINSCJ~ 81
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #57982 /* ~Я оценил силы нашего врага и считаю, что мы должны заключить с ним перемирие. Я рекомендую тебе присоединиться к моей группе. Мы пойдем на разводной мост и начнём переговоры о сдаче форта.~ */ GOTO 62
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #57982 /* ~Я оценил силы нашего врага и считаю, что мы должны заключить с ним перемирие. Я рекомендую тебе присоединиться к моей группе. Мы пойдем на разводной мост и начнём переговоры о сдаче форта.~ */ EXTERN ~BDVICONJ~ 25
  IF ~~ THEN REPLY #57983 /* ~Я постараюсь договориться о мирной сдаче форта. Я пойду один на подъёмный мост, но мои люди будут наготове на случай, если всё пойдёт плохо.~ */ GOTO 66
END

IF ~~ THEN BEGIN 56 // from: 51.1 52.0 55.0 70.7
  SAY #57985 /* ~Ты уверен? Мы пойдём в атаку на освободителей прямо сейчас?~ */
  IF ~  Global("bd_fists_attack","global",2)
!Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57986 /* ~Да, прямо сейчас. Пламенный Кулак готов присоединиться к нам.~ */ GOTO 57
  IF ~  Global("bd_fists_attack","global",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57986 /* ~Да, прямо сейчас. Пламенный Кулак готов присоединиться к нам.~ */ GOTO 60
  IF ~  Global("bd_fists_attack","global",2)
!Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #60132 /* ~У нас больше не будет шанса. Пламенный Кулак готов присоединиться к нам. И если вы согласны, то я хочу, чтобы вы сражались на моей стороне в этой битве.~ */ GOTO 58
  IF ~  Global("bd_fists_attack","global",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #60132 /* ~У нас больше не будет шанса. Пламенный Кулак готов присоединиться к нам. И если вы согласны, то я хочу, чтобы вы сражались на моей стороне в этой битве.~ */ GOTO 61
  IF ~  Global("bd_bf_attack","global",0)
GlobalLT("bd_fists_attack","global",2)
~ THEN REPLY #65920 /* ~Сейчас самое время. Хотя Пламенный Кулак не готов, но мы можем сделать это без них.~ */ DO ~SetGlobal("bd_bf_attack","global",1)
~ GOTO 59
  IF ~  Global("bd_bf_attack","global",0)
GlobalLT("bd_fists_attack","global",2)
!Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57987 /* ~Я пойду, чтобы предупредить лагерь Пламенного Кулака. Если ты услышишь звук боя, присоединяйтесь к битве.~ */ DO ~SetGlobal("bd_bf_attack","global",1)
~ GOTO 68
  IF ~  Global("bd_bf_attack","global",0)
GlobalLT("bd_fists_attack","global",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57987 /* ~Я пойду, чтобы предупредить лагерь Пламенного Кулака. Если ты услышишь звук боя, присоединяйтесь к битве.~ */ DO ~SetGlobal("bd_bf_attack","global",1)
~ GOTO 69
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57988 /* ~Сначала я должен подготовиться к бою. Подожди немного. Я вернусь, когда придёт время начинать атаку.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 68
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57988 /* ~Сначала я должен подготовиться к бою. Подожди немного. Я вернусь, когда придёт время начинать атаку.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 69
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57989 /* ~В самом деле, ещё нужно кое-что сделать, прежде чем мы нападём. Подожди ещё немного.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 68
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57989 /* ~В самом деле, ещё нужно кое-что сделать, прежде чем мы нападём. Подожди ещё немного.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 69
END

IF ~~ THEN BEGIN 57 // from: 56.0 59.2 60.0 60.1 70.0
  SAY #57990 /* ~П-победа в наших руках! К оружию, защитники Бриджфорта!~ [BD57990] */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",30)
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
SetGlobal("bd_bridgefort_plot","global",30)
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 56.2 59.4 61.0 61.1
  SAY #60133 /* ~Конечно, <CHARNAME>. К оружию, друзья! Пришло в-время нам одержать п-победу!~ [BD60133] */
  IF ~~ THEN DO ~AddJournalEntry(59714,INFO)
SetGlobal("bd_bridgefort_plot","global",30)
JoinParty()
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59714,INFO)
SetGlobal("bd_bridgefort_plot","global",30)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 56.4 70.2
  SAY #65921 /* ~Ч-что? Но без помощи Кулака мы будем разбиты.~ */
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65922 /* ~Ты прав. Я пойду оповещу лагерь. Если вы услышите звук боя, присоединяйтесь к битве.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 68
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65922 /* ~Ты прав. Я пойду оповещу лагерь. Если вы услышите звук боя, присоединяйтесь к битве.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 69
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65923 /* ~Доверься мне. Я знаю, что мы сможем это сделать.~ */ GOTO 57
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65923 /* ~Доверься мне. Я знаю, что мы сможем это сделать.~ */ GOTO 60
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65924 /* ~Не волнуйся, мы сможем победить вместе. Присоединяйся к моей группе и давай сразимся с врагом.~ */ GOTO 58
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65924 /* ~Не волнуйся, мы сможем победить вместе. Присоединяйся к моей группе и давай сразимся с врагом.~ */ GOTO 61
  IF ~  !Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65925 /* ~Я подумаю об этом. Всё равно у меня осталось ещё пара незаконченных дел до атаки. Подождите здесь ещё немного.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 68
  IF ~  Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65925 /* ~Я подумаю об этом. Всё равно у меня осталось ещё пара незаконченных дел до атаки. Подождите здесь ещё немного.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 69
END

IF ~~ THEN BEGIN 60 // from: 56.1 59.3 70.1
  SAY #70531 /* ~Я в-все еще чувствую ауру от этого магического камня, истощающего силу из моих конечностей. Я сильно с-сомневаюсь, что мои люди могут помочь вам в битве.~ */
  IF ~~ THEN REPLY #70532 /* ~Все, что мне нужно, это прикрытие от ваших товарищей-защитников. Труби атаку, Кхалид.~ */ GOTO 57
  IF ~~ THEN REPLY #70533 /* ~Не спрашивайте меня. Я победил Саревока, я могу иметь дело с фанатиками, находящимися вне этих стен.~ */ GOTO 57
  IF ~~ THEN REPLY #70534 /* ~Возможно, вы правы. Я посмотрю, что я могу сделать.~ */ GOTO 68
END

IF ~~ THEN BEGIN 61 // from: 56.3 59.5
  SAY #70531 /* ~Я в-все еще чувствую ауру от этого магического камня, истощающего силу из моих конечностей. Я сильно с-сомневаюсь, что мои люди могут помочь вам в битве.~ */
  IF ~~ THEN REPLY #70532 /* ~Все, что мне нужно, это прикрытие от ваших товарищей-защитников. Труби атаку, Кхалид.~ */ GOTO 58
  IF ~~ THEN REPLY #70533 /* ~Не спрашивайте меня. Я победил Саревока, я могу иметь дело с фанатиками, находящимися вне этих стен.~ */ GOTO 58
  IF ~~ THEN REPLY #70534 /* ~Возможно, вы правы. Я посмотрю, что я могу сделать.~ */ GOTO 68
END

IF ~~ THEN BEGIN 62 // from: 55.2 70.6
  SAY #65926 /* ~Но запасы! Мы не можем позволить им попасть в руки к-освободителей.~ */
  IF ~~ THEN REPLY #65927 /* ~Джегг Хиллкарвер уверяет, что большинство запасов может быть уничтожено до того, как освободители войдут в форт. К тому времени, когда они поймут, что мы сделали, нас уже здесь не будет.~ */ GOTO 63
  IF ~~ THEN REPLY #65928 /* ~Хиллкарвер уничтожит всё, что сможет. Освободители не найдут ничего, кроме пустой кладовой.~ */ GOTO 63
  IF ~~ THEN REPLY #65929 /* ~Не спрашивай меня, Кхалид. Я знаю, что я делаю.~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0 62.1 62.2
  SAY #57992 /* ~Ладно, если ты в этом уверен. Как только мы начнём переговоры, нам придётся довести их до конца. Сейчас подходящее время?~ */
  IF ~~ THEN REPLY #57993 /* ~Да. Давай начинать переговоры.~ */ GOTO 64
  IF ~~ THEN REPLY #57994 /* ~Мне нужно время на подготовку. Я вернусь, когда буду готов.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 68
  IF ~~ THEN REPLY #57995 /* ~В самом деле, ещё многое предстоит сделать, прежде чем мы начнём переговоры. Надо выбрать подходящий момент.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 68
END

IF ~~ THEN BEGIN 64 // from: 63.0 70.4
  SAY #57996 /* ~Р-разумное решение. Как скажешь. Я устрою так, чтобы один из с-солдат крикнул, что мы хотим сдаться.~ [BD57996] */
  IF ~~ THEN DO ~AddJournalEntry(59714,INFO)
SetGlobal("bd_no_boot_dialog","myarea",1)
SetGlobal("bd_bridgefort_plot","global",6)
JoinParty()
~ EXIT
  IF ~  !Dead("bdjegg")
~ THEN DO ~AddJournalEntry(59714,INFO)
SetGlobal("bd_no_boot_dialog","myarea",1)
SetGlobal("bd_bridgefort_plot","global",6)
CreateCreature("bdjegg",[3180.1375],SW)
JoinParty()
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59714,INFO)
SetGlobal("bd_no_boot_dialog","myarea",1)
SetGlobal("bd_bridgefort_plot","global",6)
JoinParty()
~ EXIT
  IF ~  !Dead("bdjegg")
!Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
AddJournalEntry(59714,INFO)
SetGlobal("bd_no_boot_dialog","myarea",1)
SetGlobal("bd_bridgefort_plot","global",6)
CreateCreature("bdjegg",[3180.1375],SW)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 67.0 70.3
  SAY #57997 /* ~Мы будем готовы. Я устрою так, чтобы один из солдат крикнул, что мы сдаёмся. Удачи, мой друг.~ [BD57997] */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",6)
~ EXIT
  IF ~  !Dead("bdjegg")
~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",6)
CreateCreature("bdjegg",[3180.1375],SW)
~ EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
SetGlobal("bd_bridgefort_plot","global",6)
~ EXIT
  IF ~  !Dead("bdjegg")
!Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
SetGlobal("bd_bridgefort_plot","global",6)
CreateCreature("bdjegg",[3180.1375],SW)
~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 55.4
  SAY #65930 /* ~Но запасы! Мы не можем позволить им попасть в руки к-освободителей.~ */
  IF ~~ THEN REPLY #65931 /* ~Джегг Хиллкарвер уверяет, что большинство запасов может быть уничтожено до того, как освободители войдут в форт. К тому времени, когда они поймут, что мы сделали, нас уже здесь не будет.~ */ GOTO 67
  IF ~~ THEN REPLY #65932 /* ~Хиллкарвер уничтожит всё, что сможет. Освободители не найдут ничего, кроме пустой кладовой.~ */ GOTO 67
  IF ~~ THEN REPLY #65933 /* ~Не спрашивай меня, Кхалид. Я знаю, что я делаю.~ */ GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.1 66.2
  SAY #57998 /* ~Если ты так считаешь. Как только ты начнёшь переговоры, тебе придётся довести их до конца. Сейчас подходящее время?~ */
  IF ~~ THEN REPLY #57999 /* ~Да. Я собираюсь начать переговоры.~ */ GOTO 65
  IF ~~ THEN REPLY #58000 /* ~Мне нужно время на подготовку. Я вернусь, когда буду готов.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 68
  IF ~~ THEN REPLY #58001 /* ~В самом деле, ещё многое предстоит сделать, прежде чем мы начнём переговоры. Надо выбрать подходящий момент.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 56.5 56.7 56.9 59.0 59.6 60.2 61.2 63.1 63.2 67.1 67.2 70.8
  SAY #58002 /* ~Как хочешь, мой друг.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 56.6 56.8 56.10 59.1 59.7
  SAY #70535 /* ~Как хочешь, мой друг. Что-то, тем не менее, необходимо сделать с этим волшебным камнем. Мы не сможем нормально сражаться, если он будет и дальше истощать наши силы.~ */
  IF ~~ THEN EXIT
  IF ~  !Global("bd_mdd206","global",2)
See("Jaheira")
IsValidForPartyDialogue("Jaheira")
~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",5)
AreaCheck("bd2000")
~ THEN BEGIN 70 // from:
  SAY #65935 /* ~Какие новости, мой друг?~ [BD65935] */
  IF ~  Global("bd_bf_action_plan","global",2)
Global("bd_fists_attack","global",2)
!Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65936 /* ~Настало время для атаки. Пламенный Кулак готов присоединиться к нам.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 57
  IF ~  Global("bd_bf_action_plan","global",2)
Global("bd_fists_attack","global",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #65936 /* ~Настало время для атаки. Пламенный Кулак готов присоединиться к нам.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 60
  IF ~  Global("bd_bf_action_plan","global",2)
GlobalLT("bd_fists_attack","global",2)
~ THEN REPLY #65937 /* ~Настало время для атаки. Пламенный Кулак не предупреждён, но нам не нужна их помощь.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 59
  IF ~  Global("bd_bf_action_plan","global",3)
~ THEN REPLY #65938 /* ~Я собираюсь начать переговоры немедленно. Следуй за мной, но позволь говорить мне.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 65
  IF ~  Global("bd_bf_action_plan","global",3)
~ THEN REPLY #65939 /* ~Я попробую договориться о мирной сдаче форта. Я буду один на подъёмном мосту, но мои люди будут наготове на случай, если всё пойдёт плохо.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 64
  IF ~  Global("BD2100GL","GLOBAL",2)
Global("BD_SDD200","GLOBAL",1)
~ THEN REPLY #57973 /* ~Мне надо поговорить с тобой о том, что камень заклинаний отравляет крепость.~ */ GOTO 75
  IF ~  Global("bd_bf_action_plan","global",2)
~ THEN REPLY #65940 /* ~Я передумал. Мы должны сдаться.~ */ DO ~SetGlobal("bd_bf_action_plan","global",3)
~ GOTO 62
  IF ~  Global("bd_bf_action_plan","global",3)
~ THEN REPLY #65941 /* ~Я передумал. Надо атаковать.~ */ DO ~SetGlobal("bd_bf_action_plan","global",2)
~ GOTO 56
  IF ~~ THEN REPLY #65942 /* ~Пока никаких. Продолжай ждать и сохраняй терпение.~ */ GOTO 68
END

IF ~  Global("bd_bridgefort_plot","global",30)
AreaCheck("bd2000")
~ THEN BEGIN 71 // from:
  SAY #38222 /* ~Опустить мост! Немедленно!~ [BD38222] */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",31)
~ EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #43418 /* ~Винан? Я думал, ты оберегаешь форт от таких нападений?~ [BD43418] */
  IF ~~ THEN EXTERN ~BDWYNAN~ 4
END

IF ~~ THEN BEGIN 73 // from:
  SAY #43433 /* ~Винан! Ч-что с ним произошло?~ */
  IF ~~ THEN EXTERN ~BDWYNAN~ 7
END

IF ~~ THEN BEGIN 74 // from:
  SAY #43454 /* ~Если с-свиток с заклинанием и может быть где-то, т-т-так это в лагере освободителей.~ */
  IF ~~ THEN EXTERN ~BDBF2~ 3
END

IF ~~ THEN BEGIN 75 // from: 51.3 52.2 70.5
  SAY #43465 /* ~Какие н-новости?~ [BD43465] */
  IF ~  PartyHasItem("BDSCRL02")
~ THEN REPLY #43466 /* ~У меня есть свиток, который нам нужен, чтобы снять проклятие с Бриджфорта.~ */ GOTO 76
  IF ~~ THEN REPLY #43467 /* ~Боюсь, никаких. Я вскоре отправляюсь на поиски свитка, который необходим для обезвреживания камня.~ */ GOTO 77
  IF ~~ THEN REPLY #43469 /* ~Пока никаких. Мне еще так много нужно сделать, прежде чем займусь твоими делами.~ */ GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #43470 /* ~Мы все с-спасены! Быстрее, отнеси свиток к к-камню!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from: 75.1 75.2
  SAY #43471 /* ~Если ты не п-поможешь, то мы обречены. П-пожалуйста, поторопись. Мы р-рассчитываем на тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from:
  SAY #49348 /* ~П-пожалуйста, поспеши. Мы все р-рассчитываем на тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 79 // from: 51.4 52.3 119.4
  SAY #50714 /* ~Разве э-это так очевидно? У меня к тебе п-просьба. Мы с Джахейрой с-сообщили всем, что пришли на север, чтобы о-отдохнуть. На самом деле мы здесь по делам арфиста. Тем не менее, я н-надеялся, что у нас будет время на самих себя.~ */
  IF ~~ THEN REPLY #50715 /* ~Вы определённо заслужили это.~ */ GOTO 80
  IF ~~ THEN REPLY #50716 /* ~Это захватывает. Серьёзно. Продолжай.~ */ GOTO 80
  IF ~~ THEN REPLY #50717 /* ~Глупая надежда. Таким, как мы редко разрешается отдыхать.~ */ GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0 79.1 79.2
  SAY #50719 /* ~Наша годовщина подходит. Я хочу подарить Джахейре подарок, который покажет ей, к-как много она для меня значит. Ты мог бы достать мне паутину от гигантского паука?~ */
  IF ~~ THEN REPLY #50720 /* ~Паутина не очень романтична.~ */ GOTO 81
  IF ~  !Class(Player1,SHAMAN)
OR(2)
Class(Player1,RANGER_ALL)
Class(Player1,DRUID_ALL)
~ THEN REPLY #50718 /* ~Возможно. Однако, мне хочется спросить, зачем ты хочешь, чтобы я сделал это.~ */ GOTO 81
  IF ~~ THEN REPLY #50721 /* ~Что-то от гигантского паука покажет Джахейре, как много она для тебя значит? Я должен спросить, как МНОГО она для тебя значит...?~ */ GOTO 81
  IF ~~ THEN REPLY #50722 /* ~Ты вручаешь ей помёт паука в качестве подарка? Ты по ходу плохо разбираешься в женщинах, не так ли?~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0 80.1 80.2 80.3
  SAY #50724 /* ~Когда мы с Джахейрой встретились, я никогда не покидал города. Никогда не был в дикой местности. Джахейра пришла в ужас, когда узнала, как мало я знаю о п-природе. Она показала мне, как отслеживать следы животных, распознавать растения...~ */
  IF ~~ THEN GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #50725 /* ~Она показала мне хитрость, как можно лечиться с помощью паутины. Если я смогу достать её, то я смогу превратить её в красивую сверкающую нить и сплести ей ожерелье.~ */
  IF ~~ THEN REPLY #50726 /* ~Это звучит неплохо. Если я смогу найти паутину гигантского паука, я принесу тебе её.~ */ GOTO 83
  IF ~~ THEN REPLY #50727 /* ~Хорошо, это звучит не так страшно, как это было вначале. Я постараюсь отыскать тебе её.~ */ GOTO 83
  IF ~~ THEN REPLY #50728 /* ~В нынешние времена, мы не можем позволить себе чувства. Может быть, я смогу найти тебе эту паутину, но ты должен пообещать мне, что сосредоточишься на делах, а только потом будешь тратить время на создание безделушек.~ */ GOTO 84
END

IF ~~ THEN BEGIN 83 // from: 82.0 82.1
  SAY #50729 /* ~В-весьма благодарен, друг мой. Когда есть возможность, мы должны пользоваться случаем, чтобы показать нашу привязанность. Н-никто из нас не живёт вечно.~ [BD50729] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",1)
~ UNSOLVED_JOURNAL #56833 /* ~Подарок на годовщину

Кхалид попросил найти меня шёлк гигантского паука.

Даже в разгар войны Кхалид думает о свей жене, Джахейре. Их годовщина уже на носу, и он собирается сделать для неё ожерелье. Его преданность восхищает меня, но я сомневаюсь в его способностях. Нужно поговорить с ним об этом. ~ */ EXIT
END

IF ~~ THEN BEGIN 84 // from: 82.2
  SAY #58652 /* ~Д-да, да, конечно, мой друг. Первым делом битва, а чувства потом. Но дай мне знать, если ты всё-таки найдёшь где-нибудь паучий шёлк.~ [BD58652] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",1)
~ UNSOLVED_JOURNAL #56833 /* ~Подарок на годовщину

Кхалид попросил найти меня шёлк гигантского паука.

Даже в разгар войны Кхалид думает о свей жене, Джахейре. Их годовщина уже на носу, и он собирается сделать для неё ожерелье. Его преданность восхищает меня, но я сомневаюсь в его способностях. Нужно поговорить с ним об этом. ~ */ EXIT
END

IF ~~ THEN BEGIN 85 // from: 51.5 52.4 119.5
  SAY #50732 /* ~Серьёзно? Я не был уверен, что ты... я имею в виду, теперь, это похоже на г-глупую просьбу.~ */
  IF ~~ THEN REPLY #50733 /* ~Ты хотел показать Джахейре знак своей любви. Я считаю, что это достойно восхищения.~ */ GOTO 86
  IF ~~ THEN REPLY #50734 /* ~Все твои просьбы кажутся мне немного глупыми. Но кто я такой, чтобы судить?~ */ GOTO 86
  IF ~  CheckStatGT(Player1,11,WIS)
~ THEN REPLY #50730 /* ~Искать расположения Джахейры совсем не глупо. Она грозная женщина. Лучше не ссориться с ней насколько это возможно.~ */ GOTO 86
  IF ~~ THEN REPLY #50735 /* ~Так и есть. Несмотря на это, я сделал, как ты просил.~ */ GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0 85.1 85.2 85.3
  SAY #50736 /* ~Ч-что ж, спасибо тебе... я возьму паутину, но не думаю, что сделаю из неё ожерелье после всего.~ */
  IF ~~ THEN REPLY #50737 /* ~Я думаю, что тебе стоит. Это хорошая идея.~ */ GOTO 87
  IF ~~ THEN REPLY #50738 /* ~Теперь у тебя есть паутина. Почему бы не сделать ожерелье?~ */ GOTO 87
  IF ~~ THEN REPLY #50739 /* ~Тогда я зря потратил своё время.~ */ GOTO 88
END

IF ~~ THEN BEGIN 87 // from: 86.0 86.1
  SAY #50740 /* ~Н-нет, нет. На данный момент, есть более важные дела, которые нужно выполнить. Благодарю тебя, друг мой, но я должен сосредоточиться на текущих делах.~ [BD50740] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",2)
SetGlobalTimer("bd_sdd223_timer","global",ONE_HOUR)
TakePartyItem("BDSILK01")
DestroyItem("BDSILK01")
AddJournalEntry(56838,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 88 // from: 86.2
  SAY #50741 /* ~Я прошу прощения. Я только что понял, что у меня есть более важные дела, требующие моего внимания. Спасибо тебе, друг мой. Я должен вернуться к делам.~ [BD50741] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",2)
SetGlobalTimer("bd_sdd223_timer","global",ONE_HOUR)
TakePartyItem("BDSILK01")
DestroyItem("BDSILK01")
AddJournalEntry(56838,QUEST)
~ EXIT
END

IF ~  !Dead("JAHEIRA")
AreaCheck("bd3000")
Global("BD_SDD223","GLOBAL",2)
GlobalLT("chapter","global",11)
~ THEN BEGIN 89 // from:
  SAY #50742 /* ~Прости, что снова тебя беспокою, друг мой.~ */
  IF ~~ THEN REPLY #50743 /* ~Что такое, Кхалид?~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 91
  IF ~~ THEN REPLY #50744 /* ~Позволь мне догадаться. Ты снова поменял своё мнение.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 90
  IF ~~ THEN REPLY #50745 /* ~Если бы ты действительно сожалел об этом, ты бы меня больше не беспокоил.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 91
END

IF ~~ THEN BEGIN 90 // from: 89.1
  SAY #50746 /* ~Ах. Ты видишь меня прямо насквозь.~ */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 89.0 89.2 90.0
  SAY #50752 /* ~Т-тебе надо кое-что понять насчёт Джахейры. Она всегда знает, чего хочет и к-как это заполучить. Это меня пугало, когда мы впервые встретились. Я в-влюбился в неё - я п-поклонялся ей, но я не осмеливался что-либо сказать. Что я могу предложить такой женщине?~ */
  IF ~~ THEN REPLY #50753 /* ~Немного есть вещей тяжелее, чем любить кого-то, кто не чувствует то же самое.~ */ GOTO 92
  IF ~~ THEN REPLY #50754 /* ~Я задавал себе тот же вопрос.~ */ GOTO 92
  IF ~~ THEN REPLY #50755 /* ~Если тебе не хватило смелости, чтобы её покорить, ты её не заслужил.~ */ GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 91.0 91.1 91.2
  SAY #50756 /* ~Однажды я узнал, что она была ранена на задании. Целитель не хотел меня впускать в убежище арфистов. Я в-вырубил его и ворвался внутрь, чтобы увидеть её. Я высказал всё. Рассказал ей о своих чувствах. И... она сказала, что она испытывает те же чувства ко мне...~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #50758 /* ~Иногда её трудно понять. Я до сих пор не уверен, понравится ли ей ожерелье. Но... лучше рискнуть, чем скрывать свои чувства.~ */
  IF ~~ THEN REPLY #50759 /* ~Это хороший способ, чтобы проверить.~ */ GOTO 94
  IF ~~ THEN REPLY #50760 /* ~Она любит тебя достаточно сильно, чтобы выйти замуж за тебя. Я уверен, что ей понравится любой подарок, который ты ей вручишь.~ */ GOTO 94
  IF ~~ THEN REPLY #50761 /* ~Наконец-то, ты осознал очевидное. Лучше быть смелым и рискнуть неудачей, чем потерпеть неудачу, не рискуя вообще.~ */ GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0 93.1 93.2
  SAY #50762 /* ~Я приступил к работе над ожерельем. Всё, что мне нужно сейчас - это драгоценный камень, который я вставлю туда. Джахейре нравится аквамарин.~ */
  IF ~~ THEN REPLY #50763 /* ~Я найду для тебя аквамарин, друг.~ */ GOTO 101
  IF ~~ THEN REPLY #50764 /* ~Ты безнадёжный романтик. Хорошо, я буду смотреть в оба.~ */ GOTO 101
  IF ~  PartyHasItem("misc33")
~ THEN REPLY #50765 /* ~Вообще-то, аквамарин уже у меня.~ */ GOTO 95
  IF ~~ THEN REPLY #50766 /* ~Если я найду его, возможно, я сообщу тебе.~ */ GOTO 101
END

IF ~~ THEN BEGIN 95 // from: 94.2 102.0 119.6
  SAY #50767 /* ~З-замечательно. Могу я его получить?~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #50768 /* ~Вот, держи.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 100
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #50757 /* ~Если это сделает Джахейру счастливой? Конечно. Вот, возьми.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 100
  IF ~~ THEN REPLY #50769 /* ~За 200 золотых ты можешь.~ */ GOTO 96
  IF ~~ THEN REPLY #50770 /* ~Возможно. Мне нужно подумать над этим.~ */ GOTO 99
END

IF ~~ THEN BEGIN 96 // from: 95.2
  SAY #50771 /* ~Ч-что? Ты хочешь оставить подарок жены у себя?~ */
  IF ~~ THEN REPLY #50772 /* ~Нет, конечно нет. Я просто поиздевался над тобой. Вот драгоценный камень.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 100
  IF ~  !CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #50773 /* ~Это совсем не так, как я бы сформулировал. Этот драгоценный камень стоит больших денег.~ */ GOTO 97
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #50773 /* ~Это совсем не так, как я бы сформулировал. Этот драгоценный камень стоит больших денег.~ */ GOTO 98
  IF ~  !CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #50774 /* ~Нет, я бы хотел получить справедливую цену за то, что мне так тяжело досталось.~ */ GOTO 97
  IF ~  CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #50774 /* ~Нет, я бы хотел получить справедливую цену за то, что мне так тяжело досталось.~ */ GOTO 98
END

IF ~~ THEN BEGIN 97 // from: 96.1 96.3
  SAY #50775 /* ~Горайон был бы очень разочарован в тебе, <CHARNAME>. Я поищу другой подарок для Джахейры.~ [BD50775] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",5)
~ SOLVED_JOURNAL #50750 /* ~Подарок на годовщину

Кхалид отказался заплатить мне за аквамарин.

По-видимому, Кхалид больше беспокоится о своём золоте, чем о своей жене. Он отказался заплатить мне за аквамарин, необходимый для завершения ожерелья, которое он создавал для Джахейры.~ */ EXIT
END

IF ~~ THEN BEGIN 98 // from: 96.2 96.4
  SAY #50751 /* ~Ты прав, тебя следует в-вознаградить за твою работу. Возьми з-золото.~ */
  IF ~~ THEN DO ~GiveGoldForce(200)
TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 100
END

IF ~~ THEN BEGIN 99 // from: 95.3
  SAY #50776 /* ~Н-не думай слишком долго, друг. Я хочу вскоре вручить это ожерелье Джахейре.~ [BD50776] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 100 // from: 95.0 95.1 96.0 98.0
  SAY #50777 /* ~Спасибо тебе! Я закончу это ожерелье и немедленно подарю его Джахейре.~ [BD50777] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",6)
SetGlobalTimer("bd_sdd223_end_timer","global",SIX_HOURS)
~ SOLVED_JOURNAL #56840 /* ~Подарок на годовщину

Кхалид изготовил ожерелье для Джахейры.

Ожерелье готово, и Кхалид подарит его Джахейре на их годовщину. Это случится довольно скоро.~ */ EXIT
END

IF ~~ THEN BEGIN 101 // from: 94.0 94.1 94.3
  SAY #50778 /* ~Ты хороший друг. С-спасибо тебе.~ [BD50778] */
  IF ~~ THEN UNSOLVED_JOURNAL #56839 /* ~Подарок на годовщину

Мне нужно поискать аквамарин для Кхалида.

Кхалид говорит, что аквамарин будет завершающим штрихом в работе над ожерельем.~ */ EXIT
END

IF ~  !Dead("JAHEIRA")
Global("BD_SDD223","GLOBAL",3)
GlobalLT("chapter","global",13)
PartyHasItem("MISC33")
~ THEN BEGIN 102 // from:
  SAY #50779 /* ~П-посчастливилось ли тебе найти этот камень для меня?~ [BD50779] */
  IF ~~ THEN REPLY #51905 /* ~Да, у меня как-раз один собой.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",4)
~ GOTO 95
END

IF ~~ THEN BEGIN 103 // from:
  SAY #45252 /* ~Этот тот момент, которого мы т-так ждали. К оружию! Пришло время Бриджфорта нанести ответный удар!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 104 // from:
  SAY #39716 /* ~Не д-думай, что мне приятно быть здесь, <CHARNAME>. То, что я делаю, я делаю ради Гориона и Имоен. Если смерть Ски Сильвершилд твоих рук дело, то ты ответишь за это.~ [BD39716] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 100
END

IF ~~ THEN BEGIN 105 // from:
  SAY #69875 /* ~Рад в-встрече, дружище. Не унывай, что т-так произошло. Горайон верил в твою д-доброту, а те, кто обвиняет тебя - б-были, есть и будут. Я уверен в этом.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 101
END

IF ~~ THEN BEGIN 106 // from:
  SAY #39740 /* ~Н-но кто?~ [BD39740] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 108
END

IF ~~ THEN BEGIN 107 // from:
  SAY #68991 /* ~Как и-и я.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
END

IF ~~ THEN BEGIN 108 // from:
  SAY #68992 /* ~Т-Тимора благоволит тебе, <CHARNAME>. Я б-бы оставил тебя на усмотрение Великих Герцогов, если бы Имоен н-не напомнила мне об обещание, которое я дал твоему приёмному отцу.~ */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #68993 /* ~Я о-ответил ему, что помогу тебе, как только смогу, и поэтому я д-должен... хотя я сомневаюсь в целесообразности этого.~ */
  IF ~~ THEN EXTERN ~BDIMOEN~ 119
  IF ~  !Dead("DYNAHEIR")
InMyArea("DYNAHEIR")
!InParty("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHE~ 49
END

IF ~~ THEN BEGIN 110 // from:
  SAY #39747 /* ~Не д-думай, что мне приятно быть здесь, <CHARNAME>. То, что я делаю, я делаю ради Гориона и Имоен. Если смерть Ски Сильвершилд твоих рук дело, то ты ответишь за это.~ [BD39747] */
  IF ~~ THEN DO ~JoinParty()
~ EXTERN ~BDIMOEN~ 121
END

IF ~~ THEN BEGIN 111 // from:
  SAY #39777 /* ~Н-но кто?~ [BD39777] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
END

IF ~~ THEN BEGIN 112 // from:
  SAY #64967 /* ~Когда ты г-говоришь «ты,» ты имеешь ввиду нас, верно?~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 93
END

IF ~~ THEN BEGIN 113 // from:
  SAY #64972 /* ~Здорово. Эт-то здорово.~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 94
END

IF ~~ THEN BEGIN 114 // from:
  SAY #64975 /* ~Где найти НАС. Всего хорошего, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 115 // from:
  SAY #66305 /* ~Приятная встреча, <CHARNAME>. Как идёт исследование с-склепа?~ [BD66305] */
  IF ~~ THEN REPLY #66306 /* ~Не так хорошо, как с тобой на моей стороне.~ */ GOTO 118
  IF ~~ THEN REPLY #66307 /* ~Неплохо, Кхалид, спасибо, что спросил.~ */ GOTO 117
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN REPLY #66308 /* ~Говори, когда тебя спрашивают, Калишит. Сейчас я ничего не скажу тебе.~ */ EXTERN ~BDJAHEIJ~ 4
  IF ~  See("jaheira")
!Dead("jaheira")
!InParty("jaheira")
~ THEN REPLY #66308 /* ~Говори, когда тебя спрашивают, Калишит. Сейчас я ничего не скажу тебе.~ */ EXTERN ~BDJAHEIR~ 100
  IF ~  !IsValidForPartyDialogue("jaheira")
OR(3)
!See("jaheira")
Dead("jaheira")
InParty("jaheira")
~ THEN REPLY #66308 /* ~Говори, когда тебя спрашивают, Калишит. Сейчас я ничего не скажу тебе.~ */ GOTO 117
END

IF ~~ THEN BEGIN 116 // from:
  SAY #66310 /* ~Пожалуйста, не н-нужно спорить. Просто продолжай свою р-работу, <CHARNAME>, а я буду ждать вас з-здесь, если понадоблюсь тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from: 115.1 115.4
  SAY #66311 /* ~Если это изменится, ты найдёшь меня здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from: 115.0
  SAY #66312 /* ~Ты хочешь, чтобы я снова присоединился к тебе? Очень хорошо.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 119 // from:
  SAY #57104 /* ~Да? Ты чт-что-то хотел?~ [BD57104] */
  IF ~  OR(3)
!See("jaheira")
InParty("jaheira")
Dead("jaheira")
~ THEN REPLY #57105 /* ~Впереди меня ожидают трудности, и когда я с ними столкнусь, я хочу, чтобы ты был рядом.~ */ GOTO 120
  IF ~  See("jaheira")
!InParty("jaheira")
!Dead("jaheira")
~ THEN REPLY #57105 /* ~Впереди меня ожидают трудности, и когда я с ними столкнусь, я хочу, чтобы ты был рядом.~ */ GOTO 121
  IF ~  OR(3)
!See("jaheira")
InParty("jaheira")
Dead("jaheira")
~ THEN REPLY #57106 /* ~Мне нужна твоя компания и твои советы, если ты конечно готов предоставить мне их.~ */ GOTO 120
  IF ~  See("jaheira")
!InParty("jaheira")
!Dead("jaheira")
~ THEN REPLY #57106 /* ~Мне нужна твоя компания и твои советы, если ты конечно готов предоставить мне их.~ */ GOTO 121
  IF ~  Global("BD_SDD223","GLOBAL",0)
GlobalLT("chapter","global",11)
!Dead("JAHEIRA")
~ THEN REPLY #57974 /* ~Ты, кажется, чем-то обеспокоен, Кхалид. Ты хочешь у меня что-то спросить?~ */ GOTO 79
  IF ~  Global("BD_SDD223","GLOBAL",1)
GlobalLT("chapter","global",11)
PartyHasItem("BDSILK01")
!Dead("JAHEIRA")
~ THEN REPLY #57975 /* ~Я нашёл шёлк паука, который был тебе нужен, Кхалид.~ */ GOTO 85
  IF ~  OR(2)
Global("BD_SDD223","GLOBAL",3)
Global("BD_SDD223","GLOBAL",4)
GlobalLT("chapter","global",13)
PartyHasItem("MISC33")
!Dead("JAHEIRA")
~ THEN REPLY #58651 /* ~Ты ищешь драгоценный камень аквамарин, не так ли? У меня есть такой.~ */ GOTO 95
  IF ~  OR(3)
!See("jaheira")
InParty("jaheira")
Dead("jaheira")
~ THEN REPLY #57107 /* ~Да вот хотел спросить твоё мнение по кое-каким вопросам, но не думаю, что у меня есть время выслушивать тебя.~ */ GOTO 124
  IF ~  See("jaheira")
!InParty("jaheira")
!Dead("jaheira")
~ THEN REPLY #57107 /* ~Да вот хотел спросить твоё мнение по кое-каким вопросам, но не думаю, что у меня есть время выслушивать тебя.~ */ EXTERN ~BDJAHEIR~ 99
  IF ~~ THEN REPLY #57108 /* ~На данный момент, ничего.~ */ GOTO 124
END

IF ~~ THEN BEGIN 120 // from: 119.0 119.2
  SAY #57109 /* ~Конечно, я п-присоединюсь к тебе. Мой м-меч - т-твой меч.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 121 // from: 119.1 119.3
  SAY #57110 /* ~А к-как же моя возлюбленная?~ */
  IF ~~ THEN REPLY #57111 /* ~Невыносимо думать о том, что вы расстанетесь. Джахейра, ты тоже должна пойти с нами.~ */ EXTERN ~BDJAHEIR~ 97
  IF ~  OR(3)
!See("jaheira")
InParty("jaheira")
Dead("jaheira")
~ THEN REPLY #57112 /* ~Ты про Джахейру? Она тоже может пойти, наверное.~ */ GOTO 122
  IF ~  See("jaheira")
!InParty("jaheira")
!Dead("jaheira")
~ THEN REPLY #57112 /* ~Ты про Джахейру? Она тоже может пойти, наверное.~ */ EXTERN ~BDJAHEIR~ 96
  IF ~~ THEN REPLY #57113 /* ~Это она-то?~ */ EXTERN ~BDJAHEIR~ 98
  IF ~~ THEN REPLY #57114 /* ~Она будет только мешать нам.~ */ GOTO 123
END

IF ~~ THEN BEGIN 122 // from: 121.1
  SAY #57116 /* ~Да б-брось, дорогая. Уверен, что это было сказано без н-намерений кого-либо оскорбить. Нет н-необходимости быть такой с-серьёзной. Конечно же мы присоединимся к тебе, <CHARNAME>. Веди нас.~ */
  IF ~~ THEN DO ~ActionOverride("jaheira",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 123 // from: 121.4
  SAY #57118 /* ~Я не расстанусь со своей женой. Только не снова. Если пе-передумаешь, ты знаешь, где н-нас искать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 124 // from: 119.7 119.9
  SAY #57121 /* ~Ясно... Что ж, д-думаю тебе л-лучше уйти.~ */
  IF ~~ THEN EXIT
END
