// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKHALIJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKHALIJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #66317 /* ~А я? Что мне нужно сделать?~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66319 /* ~М-мне это не нравится. Но я сделаю так, как ты говоришь, дорогая.~ */
  IF ~~ THEN DO ~ActionOverride("jaheira",SetGlobal("bd_joined","locals",0))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #66322 /* ~Это п-правда. Поверь мне, я з-знаю.~ */
  IF ~~ THEN DO ~ActionOverride("jaheira",JoinParty())
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #57092 /* ~Я х-хочу пойти с тобой, любовь моя. Было бы п-прекрасно провести хоть немного, хоть чуточку времени н-наедине.~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #57098 /* ~Я останусь и с-составлю тебе к-компанию. Мы прекрасно проведём в-в-время наедине.~ */
  IF ~~ THEN EXTERN ~BDJAHEIR~ 12
END

IF ~~ THEN BEGIN 5 // from:
  SAY #45933 /* ~Ещё предстоит много н-надрать з-задниц.~ */
  IF ~~ THEN EXTERN ~BDFF1000~ 14
END

IF ~~ THEN BEGIN 6 // from:
  SAY #65046 /* ~Я слышал, что меч Саревока исчез из Дворца Герцогов. Может быть, это то л-лезвие, о котором он г-говорит?~ */
  IF ~~ THEN EXTERN ~BDPORIOS~ 2
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46068 /* ~<CHARNAME>! Она... Она же просто ребенок. Прояви немного сострадания.~ */
  IF ~~ THEN EXTERN ~BDCHILD~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #59602 /* ~Это зависит от т-того, что ты п-понимаешь под осквернением.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 22
END

IF ~~ THEN BEGIN 9 // from:
  SAY #46134 /* ~Ч-что ты делаешь, <CHARNAME>? Она же с-сдалась!~ */
  IF ~~ THEN EXTERN ~BDKORLAS~ 9
  IF ~  IsValidForPartyDialogue("Eldoth")
~ THEN EXTERN ~BDELDOTJ~ 2
END

IF ~~ THEN BEGIN 10 // from:
  SAY #46154 /* ~Это ж-жизни людей, о которых ты говоришь, <CHARNAME>. Н-некоторые из них играют на сцене для твоего развлечения.~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 13
END

IF ~~ THEN BEGIN 11 // from:
  SAY #46165 /* ~Э-это было не н-нужно, <CHARNAME>. Корлаз была побеждена. Не было никакой причины у-убивать её.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #43674 /* ~К-освободители снова выдвинулись на форт?~ */
  IF ~~ THEN EXTERN ~BDROARK~ 1
END

IF ~~ THEN BEGIN 13 // from:
  SAY #43678 /* ~Ч-что там написано?~ */
  IF ~~ THEN EXTERN ~BDBFORT4~ 7
END

IF ~~ THEN BEGIN 14 // from:
  SAY #43686 /* ~Возможно, В-винан Хесс с-с-сможет в нём разобраться. Он мудрее всех в Бриджфорте. Он должен быть на н-нижнем уровне форта.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #49537 /* ~П-пожалуйста, <CHARNAME>. Такое отно... отношение никому не поможет.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 11
END

IF ~  Global("bd_mdd206","global",1)
~ THEN BEGIN 16 // from:
  SAY #42374 /* ~Джахейра, любовь моя! Прошло уже несколько дней после твоей последней весточки. Я боялся...~ */
  IF ~~ THEN DO ~SetGlobal("bd_mdd206","global",2)
~ EXTERN ~BDJAHEIR~ 45
END

IF ~~ THEN BEGIN 17 // from:
  SAY #42376 /* ~И ты никогда не избавишься от меня. Клянусь.~ */
  IF ~~ THEN REPLY #42377 /* ~Я дам вам побыть одним. Недалеко отсюда находится лагерь Пламенного Кулака. Встретимся там, когда я вернусь.~ */ DO ~DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXTERN ~BDJAHEIR~ 46
  IF ~~ THEN REPLY #42378 /* ~Оставь приветствие на потом... ну же, у нас много работы.~ */ EXTERN ~BDJAHEIR~ 47
  IF ~~ THEN REPLY #42379 /* ~Позволю себе не согласиться.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #42383 /* ~Я не видел Джахейру несколько дней, <CHARNAME>. Ты не м-можешь снова нас разлучить.~ */
  IF ~~ THEN REPLY #42384 /* ~Прости меня, Кхалид. Конечно, вы с Джахейрой должны быть вместе сейчас. Недалеко отсюда находится лагерь Пламенного Кулака. Встретимся там, когда я вернусь.~ */ GOTO 19
  IF ~~ THEN REPLY #42385 /* ~Если ты отойдешь от Джахейры, то мы возьмем ее с собой.~ */ EXTERN ~BDJAHEIR~ 47
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #42388 /* ~Мы отправимся туда немедленно. Прощай.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #42435 /* ~Т-т-ты говоришь, что знаешь этого человека? Как х-хорошо ты его знаешь?~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 74
END

IF ~~ THEN BEGIN 21 // from:
  SAY #42437 /* ~Мне это не к-кажется особенно утешительным. Еще раз: кто ты?~ */
  IF ~~ THEN EXTERN ~BDVOGHIL~ 69
END

IF ~~ THEN BEGIN 22 // from:
  SAY #47539 /* ~М-мы хотим узнать правду о том, что произошло в Иннисфолле.~ */
  IF ~~ THEN EXTERN ~BDCORINT~ 5
END

IF ~~ THEN BEGIN 23 // from:
  SAY #36434 /* ~Учитывая обстоятельства, она с-справляется как может. Как и все мы.~ */
  IF ~~ THEN EXTERN ~BDNEERA~ 53
END

IF ~~ THEN BEGIN 24 // from:
  SAY #36443 /* ~Необузданный маг.~ */
  IF ~~ THEN EXTERN ~BDNEERA~ 57
END

IF ~~ THEN BEGIN 25 // from:
  SAY #36445 /* ~Половина разрушений, которые т-ты здесь видишь, ее рук дело. Когда мы с Джахейрой прибыли сюда, она сидела в к-клетке. Но она к-компенсировала то, что причинила. Ее магия держит освободителей на расстоянии.~ */
  IF ~~ THEN EXTERN ~BDNEERA~ 64
END

IF ~~ THEN BEGIN 26 // from:
  SAY #36455 /* ~Она, э-э-э... это не очень хорошая идея. Тебе нравятся бушующие, не-неконтролируемые стены пламени?~ */
  IF ~~ THEN EXTERN ~BDNEERA~ 60
END

IF ~~ THEN BEGIN 27 // from:
  SAY #36878 /* ~Да, Баргест коварен, но, судя по всему, он не лишен чести. Если вы сможете придержать свое оснащение, мы можем попробовать пересечь мост, когда народ из Бриджфорта благополучно покинет это место.~ [BD36878] */
  IF ~  Global("bd_charname_revealed","global",0)
NumInPartyGT(2)
~ THEN REPLY #36879 /* ~Баргест! Защитники оставят все свои припасы, но я и несколько моих товарищей не разоружимся. Мы должны убедиться в безопасности отхода.~ */ EXTERN ~BDBARGHE~ 37
  IF ~  Global("bd_charname_revealed","global",1)
NumInPartyGT(2)
~ THEN REPLY #36879 /* ~Баргест! Защитники оставят все свои припасы, но я и несколько моих товарищей не разоружимся. Мы должны убедиться в безопасности отхода.~ */ EXTERN ~BDBARGHE~ 32
  IF ~  Global("bd_charname_revealed","global",0)
NumInPartyLT(3)
~ THEN REPLY #65945 /* ~Баргест! Защитники оставят все свои вещи там, но мои личные вещи я оставлю при себе, чтобы обеспечить безопасный проход этих людей.~ */ EXTERN ~BDBARGHE~ 37
  IF ~  Global("bd_charname_revealed","global",1)
NumInPartyLT(3)
~ THEN REPLY #65945 /* ~Баргест! Защитники оставят все свои вещи там, но мои личные вещи я оставлю при себе, чтобы обеспечить безопасный проход этих людей.~ */ EXTERN ~BDBARGHE~ 32
  IF ~~ THEN REPLY #36880 /* ~У фанатиков нет и не может быть никакой чести. ЗАБУДЬ ОБ ЭТОМ, БАРГЕСТ! ТЫ ПОЛУЧИШЬ НАШЕ ОРУЖИЕ, ТОЛЬКО КОГДА ВЫРВЕШЬ ЕГО ИЗ НАШИХ МЕРТВЫХ РУК!~ */ EXTERN ~BDBARGHE~ 30
END

IF ~~ THEN BEGIN 28 // from:
  SAY #36911 /* ~Меня з-зовут Кхалид. Я представитель Бриджфорта. Я готов сдать тебе крепость, если ты гарантируешь моим людям свободный отход.~ [BD36911] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 35
END

IF ~~ THEN BEGIN 29 // from:
  SAY #36919 /* ~Защитники оставят свои припасы в форте. Я и мои товарищи с-сохраним оружие при себе, чтобы гарантировать безопасность защитникам форта, разумеется.~ [BD36919] */
  IF ~~ THEN EXTERN ~BDBFORT2~ 1
END

IF ~~ THEN BEGIN 30 // from:
  SAY #65947 /* ~Мои друзья, защитники Бриджфорта! Настал час нашего освобождения! Когда подъемный мост будет опущен, мы начнем сражение!~ [BD65947] */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",30)
ActionOverride("bdjegg",DestroySelf())
~ EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #44036 /* ~Я уже достаточно н-наблюдал за Освободительным походом в э-этой жизни.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 153
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~BDMINSCJ~ 83
END

IF ~~ THEN BEGIN 32 // from:
  SAY #40328 /* ~З-здесь требуется наша помощь, любимая. Мы не можем просто так их оставить...~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 43
END

IF ~  GlobalLT("bd_betrayal_discussion","bd2000",4)
Global("bd_plot","global",260)
~ THEN BEGIN 33 // from:
  SAY #37250 /* ~Все эти жизни отданы крестовому походу. Как ты это позволил<PRO_HIMHER>, <CHARNAME>?~ [BD37250] */
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #37251 /* ~Я надеюсь, что когда-нибудь ты простишь меня за то, что нужно было сделать.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ GOTO 34
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #37251 /* ~Я надеюсь, что когда-нибудь ты простишь меня за то, что нужно было сделать.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ EXTERN ~BDRASAAJ~ 22
  IF ~  !IsValidForPartyDialogue("NEERA")
~ THEN REPLY #37252 /* ~Каэлар пыталась убить меня. Она пыталась убить Имоен. Я не получил<PRO_HIMHER> удовольствия от того, что сделал<PRO_HIMHER>, но знай я, что это приблизит меня на шаг ближе к Ослепительной Леди, поверь, я не задумываясь повторил<PRO_HIMHER> бы это снова, не жалея ни о чём.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ GOTO 34
  IF ~  IsValidForPartyDialogue("NEERA")
~ THEN REPLY #37252 /* ~Каэлар пыталась убить меня. Она пыталась убить Имоен. Я не получил<PRO_HIMHER> удовольствия от того, что сделал<PRO_HIMHER>, но знай я, что это приблизит меня на шаг ближе к Ослепительной Леди, поверь, я не задумываясь повторил<PRO_HIMHER> бы это снова, не жалея ни о чём.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ EXTERN ~BDNEERAJ~ 57
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #37253 /* ~Пешки для того и существуют, чтобы ими жертвовать.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ GOTO 34
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #37253 /* ~Пешки для того и существуют, чтобы ими жертвовать.~ */ DO ~SetGlobal("bd_betrayal_discussion","bd2000",4)
~ EXTERN ~BDDYNAHJ~ 100
END

IF ~~ THEN BEGIN 34 // from: 33.0 33.2 33.4
  SAY #37255 /* ~Если бы не клятва, которую я д-дал Гориону, ты бы уже испробовал<PRO_HIMHER> моего лезвия. Но я поклялся сопровождать тебя в твоих путешествиях и останусь верным своему слову.~ [BD37255] */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 31
END

IF ~~ THEN BEGIN 35 // from:
  SAY #37631 /* ~Осторожно, <CHARNAME>. Тебе н-не стоит оскорблять бедную д-д-девочку.~ */
  IF ~~ THEN EXTERN ~BDBENCE~ 43
END

IF ~~ THEN BEGIN 36 // from:
  SAY #51139 /* ~Я видел такое раньше, когда солдаты брали трофеи в память о битве.~ */
  IF ~~ THEN EXTERN ~BDWAIZAH~ 18
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN EXTERN ~BDJAHEIJ~ 49
END

IF ~~ THEN BEGIN 37 // from:
  SAY #58820 /* ~Это б-бесполезно. С тем же успехом мы могли бы разговаривать со стеной.~ */
  IF ~~ THEN EXTERN ~BDULORI~ 2
  IF ~  IsValidForPartyDialogue("glint")
~ THEN EXTERN ~BDGLINTJ~ 96
END

IF ~~ THEN BEGIN 38 // from:
  SAY #38075 /* ~С-сейчас мы покончим с этим.~ */
  IF ~~ THEN EXTERN ~BDNEDERL~ 51
END

IF ~~ THEN BEGIN 39 // from:
  SAY #62412 /* ~Б-будь внимательнее, <CHARNAME>. Д-девочка явно ужасно п-пострадала.~ */
  IF ~~ THEN EXTERN ~BDSKIE~ 56
END

IF ~~ THEN BEGIN 40 // from:
  SAY #38751 /* ~Давай сделаем то, зачем мы п-п-пришли, и покинем это место.~ [BD38751] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #41674 /* ~Сначала я прикончу тебя, дьявол, тебя и все эти огненные адские копи!~ [BD41674] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 78
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 79
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 80
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 81
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 42 // from:
  SAY #58091 /* ~С-спасибо тебе, мой друг. Я не хотел бы остаться и на час в этом месте, не г-говоря уже о вечности.~ [BD58091] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 74
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 75
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 76
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 77
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 43 // from:
  SAY #41703 /* ~Этот д-дьявол может забрать мою душу, но он ее не получит без боя!~ [BD41703] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  !Global("bd_thrix_mark_khalid","global",1)
Global("BD_Sacrifice_Khalid","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 44 // from:
  SAY #41708 /* ~Я н-не знаю, о чём ты думал<PRO_HIMHER>, ставя мою жизнь на кон... хоть дьявол и не забрал ее. В следующий раз спрашивай, прежде чем действовать.~ [BD41708] */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Khalid","bd4500",3)
~ EXIT
END

IF ~  Global("bd_thrix_mark_khalid","global",1)
Global("BD_Sacrifice_Khalid","bd4500",1)
GlobalLT("bd_plot","global",550)
~ THEN BEGIN 45 // from:
  SAY #70000 /* ~К-как ты мог позволить этому д-дьяволу иметь права на мою д-д-душу? Ты перешёл все границы, <CHARNAME>! Те-теперь мне всегда п-придётся оглядываться.~ */
  IF ~~ THEN DO ~SetGlobal("BD_Sacrifice_Khalid","bd4500",3)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from:
  SAY #39228 /* ~Расскажи ему обо всех невинных мужчинах и женщинах, которые погибли в Б-бриджфорте.~ [BD39228] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 76
END

IF ~~ THEN BEGIN 47 // from:
  SAY #39341 /* ~Д-дело с-сделано. Авернус больше нам не страшен.~ [BD39341] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #39401 /* ~Зачем ты это с-сделал<PRO_HIMHER>? Должно быть к-к-какое-то объяснение, <CHARNAME>. Пожалуйста, скажи мне, я-я-я должен знать!~ [BD39401] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from:
  SAY #39747 /* ~Не д-думай, что мне приятно быть здесь, <CHARNAME>. То, что я делаю, я делаю ради Гориона и Имоен. Если смерть Ски Сильвершилд твоих рук дело, то ты ответишь за это.~ [BD39747] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #39772 /* ~Имоен? Ты не упоминала, что имеешь отношение к побегу. Не з-з-знаю, что и думать об этом.~ [BD39772] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 124
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~BDJAHEIJ~ 71
END

IF ~~ THEN BEGIN 51 // from:
  SAY #39777 /* ~Н-но кто?~ [BD39777] */
  IF ~~ THEN EXTERN ~BDIMOEN~ 127
END

IF ~~ THEN BEGIN 52 // from:
  SAY #39780 /* ~Я д-д-думаю, нам всем нужно... отдохнуть.~ [BD39780] */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","global",599)
GlobalLT("bd_plot","global",685)
~ THEN BEGIN 53 // from:
  SAY #39782 /* ~У Энтара Сильвершилда д-длинные руки. Было бы неплохо иметь хоть какой-то п-п-план, чтобы не попасться ему.~ [BD39782] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #39795 /* ~Следите за тылом! Враги повсюду!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #39796 /* ~Может я и погибну этой ночью, но прихвачу с собой некоторых из вас!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 56 // from:
  SAY #39797 /* ~Джахейра, любовь моя! Я буду с тобой всегда!~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 74
END

IF ~~ THEN BEGIN 57 // from:
  SAY #39802 /* ~ДЖАХЕЙРА! Любовь моя! Будь сильной, я с тобой!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #40696 /* ~Боги! Э-это п-лохой конец для стражей пещеры.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("jaheira")
~ THEN EXTERN ~BDJAHEIJ~ 83
END

IF ~  !Dead("JAHEIRA")
Global("BD_SDD223","GLOBAL",0)
GlobalLT("chapter","global",11)
GlobalGT("bd_plot","global",250)
~ THEN BEGIN 59 // from:
  SAY #50705 /* ~Дружище? Ч-чуточку твоего внимания?~ [BD50705] */
  IF ~~ THEN REPLY #50706 /* ~Конечно, Кхалид. Что такое?~ */ GOTO 60
  IF ~~ THEN REPLY #50707 /* ~Я занят. Давай только по-быстрому.~ */ GOTO 60
  IF ~~ THEN REPLY #50708 /* ~Я уверен, что ты и так обратишься, соглашусь я или нет.~ */ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0 59.1 59.2
  SAY #50709 /* ~О да, ну... я хотел сказать, что... к-как ты? Всё идёт к-как надо?~ */
  IF ~~ THEN REPLY #50710 /* ~Кхалид, ты же не остановил меня, чтобы спросить, как у меня дела.~ */ GOTO 61
  IF ~~ THEN REPLY #50711 /* ~Было бы лучше, если бы ты сказал, что ты действительно хочешь.~ */ GOTO 61
  IF ~~ THEN REPLY #50712 /* ~Я так понимаю, что у тебя есть какая-то важная причина. Переходи к делу.~ */ GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0 60.1 60.2
  SAY #50714 /* ~Разве э-это так очевидно? У меня к тебе п-просьба. Мы с Джахейрой с-сообщили всем, что пришли на север, чтобы о-отдохнуть. На самом деле мы здесь по делам арфиста. Тем не менее, я н-надеялся, что у нас будет время на самих себя.~ */
  IF ~~ THEN REPLY #50715 /* ~Вы определённо заслужили это.~ */ GOTO 62
  IF ~~ THEN REPLY #50716 /* ~Это захватывает. Серьёзно. Продолжай.~ */ GOTO 62
  IF ~~ THEN REPLY #50717 /* ~Глупая надежда. Таким, как мы редко разрешается отдыхать.~ */ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0 61.1 61.2
  SAY #50719 /* ~Наша годовщина подходит. Я хочу подарить Джахейре подарок, который покажет ей, к-как много она для меня значит. Ты мог бы достать мне паутину от гигантского паука?~ */
  IF ~~ THEN REPLY #50720 /* ~Паутина не очень романтична.~ */ GOTO 63
  IF ~  !Class(Player1,SHAMAN)
OR(2)
Class(Player1,RANGER_ALL)
Class(Player1,DRUID_ALL)
~ THEN REPLY #50718 /* ~Возможно. Однако, мне хочется спросить, зачем ты хочешь, чтобы я сделал это.~ */ GOTO 63
  IF ~~ THEN REPLY #50721 /* ~Что-то от гигантского паука покажет Джахейре, как много она для тебя значит? Я должен спросить, как МНОГО она для тебя значит...?~ */ GOTO 63
  IF ~~ THEN REPLY #50722 /* ~Ты вручаешь ей помёт паука в качестве подарка? Ты по ходу плохо разбираешься в женщинах, не так ли?~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0 62.1 62.2 62.3
  SAY #50724 /* ~Когда мы с Джахейрой встретились, я никогда не покидал города. Никогда не был в дикой местности. Джахейра пришла в ужас, когда узнала, как мало я знаю о п-природе. Она показала мне, как отслеживать следы животных, распознавать растения...~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #50725 /* ~Она показала мне хитрость, как можно лечиться с помощью паутины. Если я смогу достать её, то я смогу превратить её в красивую сверкающую нить и сплести ей ожерелье.~ */
  IF ~~ THEN REPLY #50726 /* ~Это звучит неплохо. Если я смогу найти паутину гигантского паука, я принесу тебе её.~ */ GOTO 65
  IF ~~ THEN REPLY #50727 /* ~Хорошо, это звучит не так страшно, как это было вначале. Я постараюсь отыскать тебе её.~ */ GOTO 65
  IF ~~ THEN REPLY #50728 /* ~В нынешние времена, мы не можем позволить себе чувства. Может быть, я смогу найти тебе эту паутину, но ты должен пообещать мне, что сосредоточишься на делах, а только потом будешь тратить время на создание безделушек.~ */ GOTO 66
END

IF ~~ THEN BEGIN 65 // from: 64.0 64.1
  SAY #50729 /* ~В-весьма благодарен, друг мой. Когда есть возможность, мы должны пользоваться случаем, чтобы показать нашу привязанность. Н-никто из нас не живёт вечно.~ [BD50729] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",1)
~ UNSOLVED_JOURNAL #56833 /* ~Подарок на годовщину

Кхалид попросил найти меня шёлк гигантского паука.

Даже в разгар войны Кхалид думает о свей жене, Джахейре. Их годовщина уже на носу, и он собирается сделать для неё ожерелье. Его преданность восхищает меня, но я сомневаюсь в его способностях. Нужно поговорить с ним об этом. ~ */ EXIT
END

IF ~~ THEN BEGIN 66 // from: 64.2
  SAY #58652 /* ~Д-да, да, конечно, мой друг. Первым делом битва, а чувства потом. Но дай мне знать, если ты всё-таки найдёшь где-нибудь паучий шёлк.~ [BD58652] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",1)
~ UNSOLVED_JOURNAL #56833 /* ~Подарок на годовщину

Кхалид попросил найти меня шёлк гигантского паука.

Даже в разгар войны Кхалид думает о свей жене, Джахейре. Их годовщина уже на носу, и он собирается сделать для неё ожерелье. Его преданность восхищает меня, но я сомневаюсь в его способностях. Нужно поговорить с ним об этом. ~ */ EXIT
END

IF ~  Global("BD_SDD223","GLOBAL",1)
PartyHasItem("BDSILK01")
~ THEN BEGIN 67 // from:
  SAY #50736 /* ~Ч-что ж, спасибо тебе... я возьму паутину, но не думаю, что сделаю из неё ожерелье после всего.~ */
  IF ~~ THEN REPLY #50737 /* ~Я думаю, что тебе стоит. Это хорошая идея.~ */ GOTO 68
  IF ~~ THEN REPLY #50738 /* ~Теперь у тебя есть паутина. Почему бы не сделать ожерелье?~ */ GOTO 68
  IF ~~ THEN REPLY #50739 /* ~Тогда я зря потратил своё время.~ */ GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 67.0 67.1
  SAY #50740 /* ~Н-нет, нет. На данный момент, есть более важные дела, которые нужно выполнить. Благодарю тебя, друг мой, но я должен сосредоточиться на текущих делах.~ [BD50740] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",2)
SetGlobalTimer("bd_sdd223_timer","global",ONE_HOUR)
TakePartyItem("BDSILK01")
DestroyItem("BDSILK01")
AddJournalEntry(56838,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 67.2
  SAY #50741 /* ~Я прошу прощения. Я только что понял, что у меня есть более важные дела, требующие моего внимания. Спасибо тебе, друг мой. Я должен вернуться к делам.~ [BD50741] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",2)
SetGlobalTimer("bd_sdd223_timer","global",ONE_HOUR)
TakePartyItem("BDSILK01")
DestroyItem("BDSILK01")
AddJournalEntry(56838,QUEST)
~ EXIT
END

IF ~  !Dead("JAHEIRA")
Global("BD_SDD223","GLOBAL",2)
GlobalLT("chapter","global",11)
GlobalGT("bd_plot","global",304)
~ THEN BEGIN 70 // from:
  SAY #50742 /* ~Прости, что снова тебя беспокою, друг мой.~ */
  IF ~~ THEN REPLY #50743 /* ~Что такое, Кхалид?~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 72
  IF ~~ THEN REPLY #50744 /* ~Позволь мне догадаться. Ты снова поменял своё мнение.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 71
  IF ~~ THEN REPLY #50745 /* ~Если бы ты действительно сожалел об этом, ты бы меня больше не беспокоил.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",3)
~ GOTO 72
END

IF ~~ THEN BEGIN 71 // from: 70.1
  SAY #50746 /* ~Ах. Ты видишь меня прямо насквозь.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 70.0 70.2 71.0
  SAY #50752 /* ~Т-тебе надо кое-что понять насчёт Джахейры. Она всегда знает, чего хочет и к-как это заполучить. Это меня пугало, когда мы впервые встретились. Я в-влюбился в неё - я п-поклонялся ей, но я не осмеливался что-либо сказать. Что я могу предложить такой женщине?~ */
  IF ~~ THEN REPLY #50753 /* ~Немного есть вещей тяжелее, чем любить кого-то, кто не чувствует то же самое.~ */ GOTO 73
  IF ~~ THEN REPLY #50754 /* ~Я задавал себе тот же вопрос.~ */ GOTO 73
  IF ~~ THEN REPLY #50755 /* ~Если тебе не хватило смелости, чтобы её покорить, ты её не заслужил.~ */ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0 72.1 72.2
  SAY #50756 /* ~Однажды я узнал, что она была ранена на задании. Целитель не хотел меня впускать в убежище арфистов. Я в-вырубил его и ворвался внутрь, чтобы увидеть её. Я высказал всё. Рассказал ей о своих чувствах. И... она сказала, что она испытывает те же чувства ко мне...~ */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #50758 /* ~Иногда её трудно понять. Я до сих пор не уверен, понравится ли ей ожерелье. Но... лучше рискнуть, чем скрывать свои чувства.~ */
  IF ~~ THEN REPLY #50759 /* ~Это хороший способ, чтобы проверить.~ */ GOTO 75
  IF ~~ THEN REPLY #50760 /* ~Она любит тебя достаточно сильно, чтобы выйти замуж за тебя. Я уверен, что ей понравится любой подарок, который ты ей вручишь.~ */ GOTO 75
  IF ~~ THEN REPLY #50761 /* ~Наконец-то, ты осознал очевидное. Лучше быть смелым и рискнуть неудачей, чем потерпеть неудачу, не рискуя вообще.~ */ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0 74.1 74.2
  SAY #50762 /* ~Я приступил к работе над ожерельем. Всё, что мне нужно сейчас - это драгоценный камень, который я вставлю туда. Джахейре нравится аквамарин.~ */
  IF ~~ THEN REPLY #50763 /* ~Я найду для тебя аквамарин, друг.~ */ GOTO 82
  IF ~~ THEN REPLY #50764 /* ~Ты безнадёжный романтик. Хорошо, я буду смотреть в оба.~ */ GOTO 82
  IF ~  PartyHasItem("misc33")
~ THEN REPLY #50765 /* ~Вообще-то, аквамарин уже у меня.~ */ GOTO 76
  IF ~~ THEN REPLY #50766 /* ~Если я найду его, возможно, я сообщу тебе.~ */ GOTO 82
END

IF ~  !Dead("JAHEIRA")
Global("BD_SDD223","GLOBAL",4)
Global("BD_SDD223_MAY_I","LOCALS",1)
GlobalLT("chapter","global",13)
HasItem("MISC33",Myself)
~ THEN BEGIN 76 // from: 75.2 83.0
  SAY #50767 /* ~З-замечательно. Могу я его получить?~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #50768 /* ~Вот, держи.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 81
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #50757 /* ~Если это сделает Джахейру счастливой? Конечно. Вот, возьми.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 81
  IF ~~ THEN REPLY #50769 /* ~За 200 золотых ты можешь.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",4)
~ GOTO 77
  IF ~~ THEN REPLY #50770 /* ~Возможно. Мне нужно подумать над этим.~ */ DO ~SetGlobal("BD_SDD223","GLOBAL",4)
~ GOTO 80
END

IF ~~ THEN BEGIN 77 // from: 76.2
  SAY #50771 /* ~Ч-что? Ты хочешь оставить подарок жены у себя?~ */
  IF ~~ THEN REPLY #50772 /* ~Нет, конечно нет. Я просто поиздевался над тобой. Вот драгоценный камень.~ */ DO ~TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 81
  IF ~  !CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #50773 /* ~Это совсем не так, как я бы сформулировал. Этот драгоценный камень стоит больших денег.~ */ GOTO 78
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #50773 /* ~Это совсем не так, как я бы сформулировал. Этот драгоценный камень стоит больших денег.~ */ GOTO 79
  IF ~  !CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #50774 /* ~Нет, я бы хотел получить справедливую цену за то, что мне так тяжело досталось.~ */ GOTO 78
  IF ~  CheckStatGT(LastTalkedToBy,11,CHR)
~ THEN REPLY #50774 /* ~Нет, я бы хотел получить справедливую цену за то, что мне так тяжело досталось.~ */ GOTO 79
END

IF ~~ THEN BEGIN 78 // from: 77.1 77.3
  SAY #50775 /* ~Горайон был бы очень разочарован в тебе, <CHARNAME>. Я поищу другой подарок для Джахейры.~ [BD50775] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",5)
~ SOLVED_JOURNAL #50750 /* ~Подарок на годовщину

Кхалид отказался заплатить мне за аквамарин.

По-видимому, Кхалид больше беспокоится о своём золоте, чем о своей жене. Он отказался заплатить мне за аквамарин, необходимый для завершения ожерелья, которое он создавал для Джахейры.~ */ EXIT
END

IF ~~ THEN BEGIN 79 // from: 77.2 77.4
  SAY #50751 /* ~Ты прав, тебя следует в-вознаградить за твою работу. Возьми з-золото.~ */
  IF ~~ THEN DO ~GiveGoldForce(200)
TakePartyItemNum("misc33",1)
DestroyItem("misc33")
~ GOTO 81
END

IF ~~ THEN BEGIN 80 // from: 76.3
  SAY #50776 /* ~Н-не думай слишком долго, друг. Я хочу вскоре вручить это ожерелье Джахейре.~ [BD50776] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 81 // from: 76.0 76.1 77.0 79.0
  SAY #50777 /* ~Спасибо тебе! Я закончу это ожерелье и немедленно подарю его Джахейре.~ [BD50777] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD223","GLOBAL",6)
SetGlobalTimer("bd_sdd223_end_timer","global",SIX_HOURS)
~ SOLVED_JOURNAL #56840 /* ~Подарок на годовщину

Кхалид изготовил ожерелье для Джахейры.

Ожерелье готово, и Кхалид подарит его Джахейре на их годовщину. Это случится довольно скоро.~ */ EXIT
END

IF ~~ THEN BEGIN 82 // from: 75.0 75.1 75.3
  SAY #50778 /* ~Ты хороший друг. С-спасибо тебе.~ [BD50778] */
  IF ~~ THEN UNSOLVED_JOURNAL #56839 /* ~Подарок на годовщину

Мне нужно поискать аквамарин для Кхалида.

Кхалид говорит, что аквамарин будет завершающим штрихом в работе над ожерельем.~ */ EXIT
END

IF ~  !Dead("JAHEIRA")
OR(2)
Global("BD_SDD223","GLOBAL",3)
Global("BD_SDD223","GLOBAL",4)
GlobalLT("chapter","global",13)
PartyHasItem("MISC33")
~ THEN BEGIN 83 // from:
  SAY #50779 /* ~П-посчастливилось ли тебе найти этот камень для меня?~ [BD50779] */
  IF ~~ THEN REPLY #51905 /* ~Да, у меня как-раз один собой.~ */ GOTO 76
END

IF ~~ THEN BEGIN 84 // from:
  SAY #50807 /* ~Эта с-собака выглядит так, как будто уже путешествует некоторое время. Может быть, завтра она захочет остановиться?~ [BD50807] */
  IF ~~ THEN EXTERN ~BDDOGW01~ 1
END

IF ~~ THEN BEGIN 85 // from:
  SAY #48966 /* ~Поговорить с к-освободителями неплохая идея. Мы с-сможем проникнуть в умы наших врагов.~ */
  IF ~~ THEN EXTERN ~BDDENELD~ 9
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN EXTERN ~BDDORNJ~ 151
END

IF ~~ THEN BEGIN 86 // from:
  SAY #49121 /* ~Солдаты д-должны оставаться сосредоточенными, даже в период между б-битвами.~ */
  IF ~~ THEN EXTERN ~BDZARE~ 4
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 213
END

IF ~~ THEN BEGIN 87 // from:
  SAY #51329 /* ~С-солдаты часто носят такие жетоны-безделушки, которые, по их м-мнению, предоставляют им у-удачу.~ */
  IF ~~ THEN EXTERN ~BDHELVDA~ 7
END

IF ~~ THEN BEGIN 88 // from:
  SAY #52290 /* ~Всегда н-нелегко потерять друга в б-битве.~ */
  IF ~~ THEN EXTERN ~BDVOGHIJ~ 164
END

IF ~~ THEN BEGIN 89 // from:
  SAY #48502 /* ~Я н-не уверен, но это похоже на военный кодекс. Страница может быть шифром, используемая для перевода сообщений в-военной разведки.~ */
  IF ~~ THEN EXTERN ~BDSAFANA~ 92
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 231
END

IF ~~ THEN BEGIN 90 // from:
  SAY #48549 /* ~С-солдат проявляет такую беззаботность к своему долгу, что всю ночь пьёт. Позор.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN EXTERN ~BDVOGHIJ~ 197
END

IF ~~ THEN BEGIN 91 // from:
  SAY #51049 /* ~Каждый солдат - чей-то друг. Чьё-то д-дитя.~ */
  IF ~~ THEN EXTERN ~BDHALASA~ 33
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 322
END

IF ~  Global("bd_khalid_reputation_warning","GLOBAL",1)
~ THEN BEGIN 92 // from:
  SAY #60641 /* ~Я д-д-должен сказать тебе... Некоторые вещи, которые мы делали в последнее время... они беспокоят меня. Мы с-с-собираемся продолжать в том же духе?~ [BD60641] */
  IF ~~ THEN REPLY #60642 /* ~Честно говоря, некоторые из моих недавних поступков не дают покоя моей совести. Я сделаю всё, что в моих силах, чтобы этого не случилось снова. Идёт?~ */ DO ~SetGlobal("bd_khalid_reputation_warning","GLOBAL",2)
~ GOTO 95
  IF ~~ THEN REPLY #60643 /* ~Я не хочу давать обещаний, которых не смогу сдержать из-за определённых обстоятельств.~ */ DO ~SetGlobal("bd_khalid_reputation_warning","GLOBAL",2)
~ GOTO 94
  IF ~~ THEN REPLY #60644 /* ~Пока не дойдём до конца.~ */ DO ~SetGlobal("bd_khalid_reputation_warning","GLOBAL",2)
~ GOTO 93
  IF ~~ THEN REPLY #60645 /* ~Мы будем продолжать столько, сколько я захочу. У тебя с этим какие-то проблемы?~ */ DO ~SetGlobal("bd_khalid_reputation_warning","GLOBAL",2)
~ GOTO 94
END

IF ~~ THEN BEGIN 93 // from: 92.2
  SAY #60646 /* ~Я п-прошу тебя подумать ещё раз, <CHARNAME>. Если ты не передумаешь, боюсь, н-нам придётся расстаться. Я этого не хочу, а ты?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 94 // from: 92.1 92.3
  SAY #60647 /* ~С-сейчас непростые времена, поверь мне, я знаю. Но в-выбор есть всегда. Б-боюсь, мы слишком часто о-ошибаемся. Если мы не х-хотим стать тем, с чем мы сражаемся, н-нам нужно быть осторожнее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from: 92.0
  SAY #60648 /* ~О б-большем я и просить не могу. С-спасибо тебе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from:
  SAY #60628 /* ~Ты угрожаешь моей жене? Ты заходишь слишком далеко, <CHARNAME>. И вот, что тебе скажу: один из нас не сможет продолжить свой путь. Защищайся!~ */
  IF ~~ THEN DO ~ActionOverride("jaheira",DestroyAllFragileEquipment(ADAMANTINE))
ActionOverride("jaheira",LeaveParty())
ActionOverride("jaheira",Enemy())
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 97 // from:
  SAY #60638 /* ~П-прощай, мой друг. В этом деле я должен поддержать свою л-любимую жену.~ */
  IF ~~ THEN DO ~SetGlobal("bd_npc_camp","locals",1)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdparty",DEFAULT)
JumpToObject("jaheira")
DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
~ EXIT
END
