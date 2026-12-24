// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBARGHE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBARGHE~

IF ~  Global("bd_barghest_plot","global",0)
Global("bd_barghest_battle","locals",0)
Global("bd_enemy_gone_hostile","bd2000",1)
AreaCheck("bd2000")
~ THEN BEGIN 0 // from:
  SAY #42780 /* ~Кто ты, что посмел<PRO_HIMHER> бросить вызов Каэлар?~ */
  IF ~~ THEN REPLY #42781 /* ~Я <CHARNAME>.~ */ DO ~SetGlobal("bd_barghest_battle","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #42782 /* ~Кто я? Я Пламенный Кулак. Я Врата Балдура. Я наследн<PRO_MANWOMAN> Баала. Я <CHARNAME>!~ */ DO ~SetGlobal("bd_barghest_battle","locals",1)
~ GOTO 5
  IF ~~ THEN REPLY #42783 /* ~Тебе не понадобится мое имя. Ты не доживешь до того момента, чтобы произнести его.~ */ DO ~SetGlobal("bd_barghest_battle","locals",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #42785 /* ~Серьезно? Отличные новости. Никогда раньше не убивал дитя бога. Твоя кровь станет подарком для моей леди.~ */
  IF ~~ THEN REPLY #42786 /* ~Попробуй, изверг.~ */ GOTO 2
  IF ~~ THEN REPLY #42787 /* ~В самом деле? Твою леди заводят странные вещи, друг...~ */ GOTO 4
  IF ~~ THEN REPLY #42788 /* ~Ты захлебнешься первым своей, злодей.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.0 6.0
  SAY #42789 /* ~Умри! Умри за тех, кто потерян! Умри, чтобы они снова вернулись!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #42790 /* ~Я пережил две войны Драконьего Копья. Я сталкивался с легионами Девятью Кругами Ада, и всё же стою перед тобой. Ты действительно думаешь, что ты мне ровня?~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #42791 /* ~Оскорбление Сияющей Леди станет твоей последней ошибкой.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 0.1 4.0
  SAY #42792 /* ~Умри, негодяй!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #42793 /* ~Тебе не стоило покидать Врат Балдура, дитя Баала. Но я рад, что ты это сделал<PRO_HIMHER>.~ */
  IF ~~ THEN GOTO 2
END

IF ~  Global("bd_enlightment_plot","bd2000",2)
GlobalLT("bd_plot","global",240)
Global("bd_enlightment","locals",6)
~ THEN BEGIN 7 // from:
  SAY #42745 /* ~Время пришло. Хорморн?~ */
  IF ~~ THEN DO ~SetGlobal("bd_enlightment_plot","bd2000",3)
SetGlobal("bd_pc_knows_about_enlightenment","bd2000",1)
SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ EXTERN ~BDHORMOR~ 0
END

IF ~  OR(2)
Global("bd_enlightment_plot","bd2000",3)
Global("bd_enlightment_plot","bd2000",4)
GlobalLT("bd_plot","global",240)
~ THEN BEGIN 8 // from:
  SAY #42751 /* ~Спасибо, Хорморн, и спасибо вам, слуги Сияющей Леди. Возвращайтесь к своим делам с полной уверенностью, что у нас есть благосклонность богов.~ */
  IF ~~ THEN DO ~SetGlobal("bd_enlightment_plot","bd2000",5)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~SetGlobal("bd_enlightment_plot","bd2000",5)
~ EXTERN ~BDCORWIJ~ 118
END

IF ~  GlobalLT("bd_bridgefort_plot","global",6)
Global("bd_barghest_plot","global",0)
AreaCheck("bd2000")
~ THEN BEGIN 9 // from:
  SAY #42575 /* ~Эй ты. Ты что там делаешь?~ */
  IF ~~ THEN REPLY #42576 /* ~Ничего, сэр.~ */ DO ~SetGlobal("bd_barghest_plot","global",1)
~ GOTO 10
  IF ~~ THEN REPLY #42577 /* ~Мне было поручено доставить сообщение одному из наших людей у ворот, сэр.~ */ DO ~SetGlobal("bd_barghest_plot","global",1)
~ GOTO 13
  IF ~  Global("bd_know_munsch_cordell","global",1)
~ THEN REPLY #42578 /* ~Я ищу человека по имени Манч. Он помощник полковника Корделла.~ */ DO ~SetGlobal("bd_barghest_plot","global",1)
~ GOTO 13
  IF ~~ THEN REPLY #42579 /* ~Это не твое дело.~ */ DO ~SetGlobal("bd_barghest_plot","global",1)
~ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0 27.0
  SAY #42580 /* ~В праздных руках дела наших врагов. Ты выглядишь как воин с опытом. Иди и помоги лейтенанту Кхарму в обучении тех, кому повезло меньше, чем тебе. Я бы хотел, чтобы они выжили после предстоящих испытаний, если это возможно.~ */
  IF ~~ THEN REPLY #42581 /* ~Прорыв в Бриджфорт не будет таким большим испытанием, не так ли?~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 11
  IF ~~ THEN REPLY #42582 /* ~Я сделаю всё, что в моих силах.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 13
  IF ~~ THEN REPLY #42583 /* ~Им понадобится больше, чем я могу предложить.~ */ DO ~SetGlobal("bd_pc_knows_kharm","global",1)
~ GOTO 19
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #42584 /* ~Я говорю о том, что будет после того, как мы достигнем нашей славной цели.~ */
  IF ~~ THEN REPLY #42585 /* ~Как скажете, мой господин. Бриджфорт — это всего лишь небольшой камень на пути, по которому мы идем, чтобы достичь нашей конечной цели.~ */ GOTO 18
  IF ~~ THEN REPLY #42586 /* ~Ах, да. Наша славная цель. Хм, может напомнишь, какая?~ */ GOTO 12
  IF ~~ THEN REPLY #42587 /* ~Каэлар приведет нас к победе.~ */ GOTO 20
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #42588 /* ~Когда придет время, ты узнаешь. Приходи к костру сегодня вечером для твоего идеологического воспитания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 9.1 9.2 10.1 14.4 15.0 16.0 16.2 17.0 19.0
  SAY #42589 /* ~Что ж, тогда, возвращайся к своим делам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.3
  SAY #42591 /* ~Не мое дело? Скажи мне, кто твой старший офицер? Я бы хотел поговорить с ними об отношении их подчиненных.~ */
  IF ~  GlobalGT("bd_munsch_plot","global",1)
~ THEN REPLY #42592 /* ~Делгар Манч.~ */ GOTO 21
  IF ~  Global("bd_know_munsch_cordell","global",1)
~ THEN REPLY #42593 /* ~Я доложу полковнику Корделлу.~ */ GOTO 21
  IF ~  Global("bd_pc_knows_barghest","global",1)
~ THEN REPLY #42594 /* ~Баргест.~ */ GOTO 23
  IF ~  Global("BD_PC_KNOWS_HORMORN","global",1)
~ THEN REPLY #42595 /* ~Я служу Хорморну.~ */ GOTO 16
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #42596 /* ~Я служу Каэлар, как и все мы.~ */ GOTO 13
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #42596 /* ~Я служу Каэлар, как и все мы.~ */ GOTO 15
  IF ~~ THEN REPLY #42597 /* ~Для меня большая честь служить лейтенанту Киндту.~ */ GOTO 22
END

IF ~~ THEN BEGIN 15 // from: 14.5
  SAY #42598 /* ~Это правда, и никто более не предан ее цели, чем я. Но это воля Каэлар, чтобы все в этом лагере отвечали мне. Когда в следующий раз мы встретимся, обязательно прояви должное уважение.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 16 // from: 14.3
  SAY #42599 /* ~Ты не носишь мантию Почтенного.~ */
  IF ~~ THEN REPLY #42600 /* ~Не все из нас носят.~ */ GOTO 13
  IF ~~ THEN REPLY #42601 /* ~Поручения Хорморна заносят меня в такие места, где мантии не приветствуется.~ */ GOTO 17
  IF ~~ THEN REPLY #42602 /* ~Это не меняет того факта, что я подчиняюсь Хорморну.~ */ GOTO 13
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #42603 /* ~Серьезно? Мне нужно поговорить с Почтенным Братом об этом...~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 11.0
  SAY #42604 /* ~Хорошо сказано. Тогда возвращайся к своим делам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 10.2
  SAY #42605 /* ~И они получат ее. Боги благосклонны к нам. Тем не менее, мы обязаны обучать тех, кто нуждается в этом для решения поставленной задачи.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 20 // from: 11.2
  SAY #42606 /* ~Генерал определяется силой своих солдат. Иди и помоги Кхарму.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 14.0 14.1
  SAY #42607 /* ~В следующий раз, когда будешь говорить с вышестоящим офицером, прояви соответствующее уважение. Теперь возвращайся к своим делам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 14.6
  SAY #42608 /* ~В этом лагере нет никакого лейтенанта Киндта. Умри, отступн<PRO_MANWOMAN>!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 14.2
  SAY #42609 /* ~Хорошо лжешь, но всё же не достаточно!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~  GlobalLT("bd_bridgefort_plot","global",6)
Global("bd_barghest_plot","global",1)
AreaCheck("bd2000")
~ THEN BEGIN 24 // from:
  SAY #42610 /* ~Я сказал тебе возвращаться к своим делам.~ */
  IF ~~ THEN REPLY #42611 /* ~Сию минуту, сэр.~ */ GOTO 25
  IF ~~ THEN REPLY #42612 /* ~Ты сказал мне сделать это, и я сделал<PRO_HIMHER> это.~ */ GOTO 27
  IF ~~ THEN REPLY #42613 /* ~Так и сделаю, когда захочу.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #42614 /* ~Если бы ты поступил<PRO_HIMHER> сразу, как я сказал, мне бы не пришлось это повторять еще раз. Не заставляй меня повторять.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.2
  SAY #42615 /* ~Здесь место солдатам, а не шутам. Теперь делай, как я велю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.1
  SAY #42616 /* ~И теперь тебе нечем заняться? Здесь, в лагере, осаждающем вражеский форт? Я не верю в это.~ */
  IF ~~ THEN GOTO 10
END

IF ~  Global("bd_bridgefort_plot","global",6)
~ THEN BEGIN 28 // from:
  SAY #36855 /* ~Меня зовут Баргест. Я удостоен чести командовать Ослепительно Белым батальоном. Кто представляет Бриджфорт?~ [BD36855] */
  IF ~~ THEN REPLY #36856 /* ~Я — <CHARNAME>. Представляю форт!~ */ DO ~SetGlobal("bd_bridgefort_plot","global",10)
SetGlobal("bd_charname_revealed","global",1)
SetGlobal("bd_barghest_plot","global",1)
~ EXTERN ~BDOLONEI~ 5
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #36857 /* ~Давай, Кхалид. Ты сможешь.~ */ DO ~SetGlobal("bd_bridgefort_plot","global",10)
SetGlobal("bd_barghest_plot","global",1)
~ EXTERN ~BDKHALIJ~ 28
  IF ~~ THEN REPLY #36858 /* ~Мое имя не имеет значения. Важно лишь то, что я представляю форт.~ */ DO ~SetGlobal("bd_bridgefort_plot","global",10)
SetGlobal("bd_barghest_plot","global",1)
~ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.2
  SAY #36860 /* ~Мне сообщили, что вы желаете сдаться?~ [BD36860] */
  IF ~~ THEN REPLY #36862 /* ~Да, мы готовы... на определенных условиях. Защитники Бриджфорта достаточно настрадались. Позволь им покинуть форт с миром, и всё, что здесь есть, станет твоим.~ */ GOTO 31
  IF ~~ THEN REPLY #36863 /* ~Боюсь, тебе дезинформировали. Это мы даем ВАМ шанс сдаться.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1 31.5
  SAY #36867 /* ~Какое разочарование. Но, после всего, что произошло за последние недели, я не удивлен. Освободители, в атаку! За Сияющую Леди!~ [BD36867] */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
ActionOverride("bdvichan",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdhormor",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdolonei",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDBFORT2~ 2
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN DO ~ActionOverride("cutspy",DestroySelf())
ActionOverride("bdvichan",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdhormor",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdolonei",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDKHALIJ~ 30
END

IF ~~ THEN BEGIN 31 // from: 29.0 35.2 36.1
  SAY #36868 /* ~Это приемлемо. Оставьте оружие и припасы в форте и опустите мост. Мои войска не будут вам препятствовать.~ [BD36868] */
  IF ~  Global("bd_charname_revealed","global",0)
NumInPartyGT(1)
~ THEN REPLY #36869 /* ~Защитники оставят все свои припасы, но я, и несколько избранных мной человек оставим оружие при себе, чтобы проконтролировать безопасный отход.~ */ GOTO 37
  IF ~  Global("bd_charname_revealed","global",1)
NumInPartyGT(1)
~ THEN REPLY #36869 /* ~Защитники оставят все свои припасы, но я, и несколько избранных мной человек оставим оружие при себе, чтобы проконтролировать безопасный отход.~ */ GOTO 32
  IF ~  Global("bd_charname_revealed","global",0)
NumInParty(1)
~ THEN REPLY #65944 /* ~Защитники оставят все свои вещи там, но мои личные вещи я оставлю при себе. Ими я намерен обеспечивать безопасность защитников.~ */ GOTO 37
  IF ~  Global("bd_charname_revealed","global",1)
NumInParty(1)
~ THEN REPLY #65944 /* ~Защитники оставят все свои вещи там, но мои личные вещи я оставлю при себе. Ими я намерен обеспечивать безопасность защитников.~ */ GOTO 32
  IF ~  IsValidForPartyDialogue("khalid")
~ THEN REPLY #36870 /* ~Кхалид, ты сражался с ними неделями. Можем ли мы быть уверены, что они позволят твоим людям уйти, если они сложат оружие?~ */ EXTERN ~BDKHALIJ~ 27
  IF ~~ THEN REPLY #36871 /* ~Ха! Трус! Мы никогда не сдадимся, крестоносец. Пришло время для битвы!~ */ GOTO 30
END

IF ~~ THEN BEGIN 32 // from: 31.1 31.3
  SAY #36882 /* ~Сделайте это и никто не причинит вреда тебе и твоим товарищам. Клянусь честью Сияющей Леди.~ [BD36882] */
  IF ~~ THEN EXTERN ~BDOLONEI~ 7
END

IF ~~ THEN BEGIN 33 // from:
  SAY #36884 /* ~Сияющая Леди приказала мне завладеть припасами форта. Условия сдачи подразумевают именно это.~ [BD36884] */
  IF ~~ THEN EXTERN ~BDOLONEI~ 8
END

IF ~~ THEN BEGIN 34 // from:
  SAY #36886 /* ~Всё уже подготовлено, Олонейрос. А если тебя что-то не устраивает, обсудишь это с Каэлар, когда мы вернемся в Драконье Копье. А пока что я твой командир, и ты БУДЕШЬ мне подчиняться!~ [BD36886] */
  IF ~~ THEN EXTERN ~BDOLONEI~ 9
END

IF ~~ THEN BEGIN 35 // from:
  SAY #36912 /* ~Ты не в том положении, чтобы вести переговоры.~ [BD36912] */
  IF ~~ THEN REPLY #36913 /* ~Смелее, Кхалид.~ */ EXTERN ~BDKHALIJ~ 29
  IF ~~ THEN REPLY #36914 /* ~Зато я смогу это сделать. И я не позволю тебе вырезать этих людей.~ */ GOTO 36
  IF ~~ THEN REPLY #36915 /* ~Мы не на базаре, Баргест! Ты слышал наши условия, прими их или откажись.~ */ GOTO 31
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #36916 /* ~И кто же это говорит? Чья непомерная гордыня позволяет отрицать волю Каэлар Аргент?~ [BD36916] */
  IF ~~ THEN REPLY #36917 /* ~Я <CHARNAME>, убийца Саревока и спасите<PRO_SONDAUGHTER> Врат Балдура. И я говорю тебе — ты позволишь этим людям уйти или потеряешь по десятку освободителей за каждого убитого защитника!~ */ DO ~SetGlobal("bd_charname_revealed","global",1)
~ EXTERN ~BDOLONEI~ 6
  IF ~~ THEN REPLY #36918 /* ~Мое имя не имеет значения. Ты принимаешь наши условия или нет?~ */ GOTO 31
END

IF ~~ THEN BEGIN 37 // from: 31.0 31.2
  SAY #36922 /* ~Ни один Ослепительно Белый не причинит вреда тем, кто покинет это место немедленно. Клянусь своей честью и честью Каэлар.~ [BD36922] */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
~ EXTERN ~BDBFORT2~ 1
END

IF ~~ THEN BEGIN 38 // from:
  SAY #36989 /* ~Я поклялся своей честью и честью Каэлар, что они смогут покинуть это место. Так и будет.~ */
  IF ~~ THEN EXTERN ~BDOLONEI~ 11
END

IF ~  Global("bd_bridgefort_plot","global",12)
~ THEN BEGIN 39 // from:
  SAY #36992 /* ~Колдунья не принадлежала к Ослепительно Белым. Если бы я знал, что она способна на такое предательство, я бы не подпустил ее к тебе.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #36993 /* ~Условия остаются прежними, <CHARNAME>. Покиньте это место. Никто не будет вам препятствовать.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",13)
AddJournalEntry(59768,QUEST)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",13)
Global("bd_charname_revealed","global",1)
~ THEN BEGIN 41 // from:
  SAY #36994 /* ~Я не могу позволить тебе вернуться в Бриджфорт, <CHARNAME>. Уходи сейчас, пока можешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",15)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",11)
~ THEN BEGIN 42 // from:
  SAY #36996 /* ~Уходи. Сейчас. И не оборачивайся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",13)
~ EXIT
  IF ~  !Dead("bdhormor")
~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",13)
~ EXTERN ~BDHORMOR~ 4
  IF ~  !Dead("bdolonei")
Global("bd_charname_revealed","global",1)
~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",12)
~ EXTERN ~BDOLONEI~ 10
END

IF ~  Global("bd_bridgefort_plot","global",13)
Global("bd_charname_revealed","global",0)
~ THEN BEGIN 43 // from:
  SAY #37001 /* ~Проблемы?~ */
  IF ~~ THEN REPLY #37002 /* ~Не проблема, а вопрос. Ты явно человек чести, хоть и служишь Каэлар.~ */ GOTO 46
  IF ~~ THEN REPLY #37003 /* ~Нет, нет проблем. Мне была нужна минута, чтобы закрепить в памяти то, что произошло сегодня тут.~ */ GOTO 45
  IF ~~ THEN REPLY #37004 /* ~Да. Ты не умер. Это и есть проблема.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.2
  SAY #37005 /* ~Я дал тебе шанс. Нужно было им воспользоваться. А теперь для тебя время расплаты!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
SetGlobal("bd_bf_attack","global",10)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.1
  SAY #37006 /* ~Минута истекла. Убирайся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",15)
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 43.0
  SAY #37007 /* ~Это удивляет тебя?~ */
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37008 /* ~Известия о злодеяниях освободительного похода разлетелось по всему Побережью Меча.~ */ EXTERN ~BDSAFANJ~ 77
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37008 /* ~Известия о злодеяниях освободительного похода разлетелось по всему Побережью Меча.~ */ GOTO 47
  IF ~  IsValidForPartyDialogue("EDWIN")
Gender(Player1,FEMALE)
~ THEN REPLY #37009 /* ~Герцоги Врат Балдура описали твоих сподвижников, как бездумных фанатиков, которые готовы на всё, чтобы достичь поставленных целей.~ */ EXTERN ~BDEDWINJ~ 71
  IF ~  IsValidForPartyDialogue("EDWIN")
Gender(Player1,MALE)
~ THEN REPLY #37009 /* ~Герцоги Врат Балдура описали твоих сподвижников, как бездумных фанатиков, которые готовы на всё, чтобы достичь поставленных целей.~ */ EXTERN ~BDEDWINJ~ 72
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN REPLY #37009 /* ~Герцоги Врат Балдура описали твоих сподвижников, как бездумных фанатиков, которые готовы на всё, чтобы достичь поставленных целей.~ */ GOTO 50
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37010 /* ~Крестовой поход Каэлар не сможет устоять против оппозиционных сил. Эта затея дурно закончится для ее последователей. Тебе еще не поздно примкнуть на сторону победителей.~ */ EXTERN ~BDCORWIJ~ 125
  IF ~  !IsValidForPartyDialogue("CORWIN")
~ THEN REPLY #37010 /* ~Крестовой поход Каэлар не сможет устоять против оппозиционных сил. Эта затея дурно закончится для ее последователей. Тебе еще не поздно примкнуть на сторону победителей.~ */ GOTO 53
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #37012 /* ~Невинность — первая жертва любой войны. Мы делаем то, что должны, чтобы преуспеть.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #37013 /* ~Я честен не назло Каэлар, а БЛАГОДАРЯ ей.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #37014 /* ~Скажи это тем, кто винит крестовый поход в «злодеяниях». А теперь иди.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",15)
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 46.4
  SAY #37016 /* ~Ты пропагандируешь ложь тех, кто недостоин своего положения, кто боится, что свет Каэлар угрожает их власти.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #37017 /* ~Ты называешь меня человеком чести, и это правда... на данный момент. Но пойми: я честен не назло Каэлар, а БЛАГОДАРЯ ей. Скажи это тем, кто считает нас безмозглыми марионетками. А теперь иди.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",15)
~ EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #37020 /* ~Ты хочешь, чтобы я отвернулся от света Каэлар?~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 46.6 52.0
  SAY #37021 /* ~Я поклялся, что ты получишь безопасный переход, поэтому так и будет. Если бы кто-нибудь другой предложил мне то же, что ты только что, был бы уже мертвым. А теперь иди, пока я не забыл наставления Леди и не сразил тебя на месте. УХОДИ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",15)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",21)
~ THEN BEGIN 54 // from:
  SAY #37176 /* ~Было время, когда я бы убил вас всех. Зарезал бы до единого маленького дитя. Даже крысы Бриджфорта не смогли бы увидеть следующий день, если бы я был, таким как раньше. Сейчас вы обязаны своей жизнью другому человеку.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sabotaged_drawbridge","GLOBAL",1)
SetGlobal("bd_bridgefort_plot","global",22)
SetGlobalTimer("bd_barghest_timer","bd2000",FOUR_ROUNDS)
SetGlobal("bd_barghest_plot","global",1)
~ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #37177 /* ~Каэлар Аргент. Сияющей Леди. Женщине, которая разглядела не монстра, что сидит во мне, а потенциал к лучшему. Я не заслуживаю такого доверия. Я не заслуживаю ее милости, которую она мне дала свободно и без колебаний. Как она помиловала меня, так и я помилую тебя.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #37179 /* ~Когда мы закончим с этим местом, Ослепительно Белый батальон вернется в замок Драконье Копье. Если ты сделаешь, как говоришь, то пойдешь с нами. Иначе умрешь.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #37181 /* ~Когда мы достигнем Драконье Копье, ты испытаешь Просветление. Ты переродишься, как и я. И с того дня мы пойдем вперед бок о бок, как друзья и союзники, частью праведного освободительного похода Каэлар. У тебя есть какие-нибудь вопросы?~ */
  IF ~  !Dead("BDVICHAN")
~ THEN REPLY #37182 /* ~У меня есть вопрос. Что дает тебе право делать то, что ты сделал? Как ты оправдаешь зло, которое натворил во имя Каэлар?~ */ EXTERN ~BDVICHAN~ 39
  IF ~  Dead("BDVICHAN")
~ THEN REPLY #37182 /* ~У меня есть вопрос. Что дает тебе право делать то, что ты сделал? Как ты оправдаешь зло, которое натворил во имя Каэлар?~ */ GOTO 66
  IF ~  !Dead("BDKHARM")
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #37183 /* ~У меня есть один. Почему я среди этих других? Мне удалось опустить подъемный мост и впустить тебя согласно инструкциям лейтенанта Кхарма.~ */ DO ~ReputationInc(-2)
~ GOTO 58
  IF ~  OR(2)
Dead("BDKHARM")
GlobalLT("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #37184 /* ~У меня есть один, раз уж тебе интересно. Мне удалось опустить для вас подъемный мост. Так почему же я до сих пор среди этого сброда?~ */ GOTO 71
  IF ~~ THEN REPLY #37185 /* ~Есть. Почему твоя Сияющая Леди пыталась меня убить во Вратах Балдура?~ */ GOTO 69
END

IF ~~ THEN BEGIN 58 // from: 57.2 67.0
  SAY #37186 /* ~Кхарм. Это правда?~ */
  IF ~~ THEN EXTERN ~BDKHARM~ 22
END

IF ~~ THEN BEGIN 59 // from:
  SAY #37188 /* ~Как тебя зовут?~ */
  IF ~~ THEN REPLY #37189 /* ~<CHARNAME>.~ */ GOTO 60
  IF ~  Global("bd_told_kharm_im_charname","bd2000",0)
Gender(Player1,MALE)
~ THEN REPLY #37190 /* ~Меня зовут Лиам Энслер.~ */ GOTO 61
  IF ~  Global("bd_told_kharm_im_charname","bd2000",0)
Gender(Player1,FEMALE)
~ THEN REPLY #37191 /* ~Меня зовут Энслер. Лианн Энслер.~ */ GOTO 61
  IF ~  Dead("BDOLONEI")
~ THEN REPLY #37192 /* ~Ты можешь называть меня смертью. Это то, что я преподнесу тебе и твоей дьявольской госпоже!~ */ GOTO 68
  IF ~  !Dead("BDOLONEI")
~ THEN REPLY #37192 /* ~Ты можешь называть меня смертью. Это то, что я преподнесу тебе и твоей дьявольской госпоже!~ */ EXTERN ~BDOLONEI~ 13
END

IF ~~ THEN BEGIN 60 // from: 59.0 67.4 71.2
  SAY #37193 /* ~Мне знакомо это имя...~ */
  IF ~~ THEN GOTO 70
  IF ~  !Dead("BDOLONEI")
~ THEN EXTERN ~BDOLONEI~ 12
END

IF ~~ THEN BEGIN 61 // from: 59.1 59.2
  SAY #37195 /* ~Шаг вперед, Энслер.~ */
  IF ~~ THEN GOTO 62
  IF ~  NumInPartyAlive(1)
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #37196 /* ~Оказанная тобою услуга еще не делает из тебя крестоносца. Я знаю свои войска, но ты... стоишь особняком. В чём смысл твоих действий?~ */
  IF ~~ THEN REPLY #37197 /* ~Мне хотелось обеспечить безопасность людей в Бриджфорте и убедиться, что никто не погибнет.~ */ GOTO 64
  IF ~~ THEN REPLY #65949 /* ~Мои мотивы - моё дело.~ */ GOTO 64
  IF ~~ THEN REPLY #65950 /* ~Я герой Врат Балдура, а спасение жизней - это то, что герои делают.~ */ GOTO 70
  IF ~  Dead("BDOLONEI")
~ THEN REPLY #37198 /* ~Мне было нужно, чтобы ты оказался в уязвимом положении, когда я нанесу удар!~ */ GOTO 68
  IF ~  !Dead("BDOLONEI")
~ THEN REPLY #37198 /* ~Мне было нужно, чтобы ты оказался в уязвимом положении, когда я нанесу удар!~ */ EXTERN ~BDOLONEI~ 13
END

IF ~~ THEN BEGIN 63 // from: 61.1
  SAY #37199 /* ~Оказанная тобою услуга еще не делает из тебя крестоносца. Я знаю свои войска, но ты... стоишь особняком. В чём смысл твоих действий?~ */
  IF ~~ THEN REPLY #37200 /* ~Мне хотелось обеспечить безопасность людей в Бриджфорте и убедиться, что никто не погибнет.~ */ GOTO 64
  IF ~~ THEN REPLY #65951 /* ~Мои мотивы - моё дело.~ */ GOTO 64
  IF ~~ THEN REPLY #65952 /* ~Я герой Врат Балдура, а спасение жизней - это то, что герои делают.~ */ GOTO 70
  IF ~  Dead("BDOLONEI")
~ THEN REPLY #37201 /* ~Мне было нужно, чтобы ты оказался в уязвимом положении, когда я нанесу удар!~ */ GOTO 68
  IF ~  !Dead("BDOLONEI")
~ THEN REPLY #37201 /* ~Мне было нужно, чтобы ты оказался в уязвимом положении, когда я нанесу удар!~ */ EXTERN ~BDOLONEI~ 13
END

IF ~~ THEN BEGIN 64 // from: 62.0 62.1 63.0 63.1
  SAY #37202 /* ~За заслуги перед крестовым походом, я позволю тебе жить. А теперь иди, пока я не передумал.~ */
  IF ~~ THEN DO ~AddJournalEntry(58038,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #37205 /* ~В сторону, Вичанд. Я разберусь с этим.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 57.1 65.0
  SAY #37206 /* ~Ты говоришь о зле, которое было сделано во имя Каэлар. Я тебе говорю, что война это зло, но без нее ни как. Мы делаем то, что делаем ради общего блага. Мотив Сияющей Леди праведный. Сами боги благосклонны ей. Ты убедишься в этом самостоятельно в Драконьем Копье.~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #37208 /* ~Есть ли у тебя еще вопросы?~ */
  IF ~  !Dead("BDKHARM")
Global("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #37209 /* ~Есть. Почему я среди этого сброда? Я служу Сияющей Леди... Мне удалось опустить подъемный мост и впустить тебя, как приказал лейтенант Харм.~ */ GOTO 58
  IF ~  OR(2)
Dead("BDKHARM")
GlobalLT("bd_sdd271_kharms_orders","global",2)
~ THEN REPLY #59531 /* ~У меня есть ещё один, на самом деле. Я опустил подъёмный мост. Благодаря мне ты смог взять Бриджфорт. Почему меня заставляют стоять рядом с этими еретиками?~ */ GOTO 71
  IF ~  Dead("BDOLONEI")
~ THEN REPLY #37211 /* ~Да. Вопрос, который один мудрец, живущий в пещере Облачных Вершин, однажды задал мне: какой звук издает умирающий Баргест?~ */ GOTO 68
  IF ~  !Dead("BDOLONEI")
~ THEN REPLY #37211 /* ~Да. Вопрос, который один мудрец, живущий в пещере Облачных Вершин, однажды задал мне: какой звук издает умирающий Баргест?~ */ EXTERN ~BDOLONEI~ 13
  IF ~~ THEN REPLY #37212 /* ~Всего один: ты когда-нибудь прежде слышал имя <CHARNAME>?~ */ GOTO 60
END

IF ~~ THEN BEGIN 68 // from: 59.3 62.3 63.3 67.2
  SAY #37218 /* ~За свой дерзкий язык ты заплатишь больше, чем можешь себе представить. Ты лишишься света... и своей жизни!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 57.4
  SAY #37219 /* ~Я ничего не знаю об этом. Но если то, что ты говоришь, правда... если Леди действительно хотела твоей смерти... я сделаю ей одолжение. Твой конец близок, распространите<PRO_SONDAUGHTER> ереси!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
  IF ~  !Dead("bdolonei")
See("bdolonei")
~ THEN EXTERN ~BDOLONEI~ 12
END

IF ~~ THEN BEGIN 70 // from: 60.0 62.2 63.2
  SAY #37224 /* ~Постой. Ты спасите<PRO_SONDAUGHTER> Врат Балдура? Это чудесно! Ты стоишь на пути Ослепительной Леди слишком долго, <CHARNAME>. Сейчас ты умрешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 57.3 67.1
  SAY #37225 /* ~Ты утверждаешь, что подъемный мост опустили, благодаря тебе?~ */
  IF ~  NumInPartyAliveGT(1)
~ THEN REPLY #37226 /* ~Да. И надеюсь получить награду за это.~ */ GOTO 72
  IF ~  NumInPartyAlive(1)
~ THEN REPLY #37226 /* ~Да. И надеюсь получить награду за это.~ */ GOTO 73
  IF ~~ THEN REPLY #37227 /* ~Да. Я <CHARNAME> и я не лгу.~ */ GOTO 60
  IF ~~ THEN REPLY #37228 /* ~Ты мне не веришь?~ */ GOTO 74
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #37229 /* ~Вот тогда твоя награда: забирай своих товарищей и сейчас же покинь это место. И благодари богов, что я не такой, как прежде, иначе тебя бы уже закопали на этом самом месте.~ */
  IF ~~ THEN DO ~AddJournalEntry(58038,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 73 // from: 71.1
  SAY #37230 /* ~Вот тогда твоя награда: сейчас же покинь это место. И благодари богов, что я не такой, как прежде, иначе тебя бы уже закопали на этом самом месте.
~ */
  IF ~~ THEN DO ~AddJournalEntry(58038,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 74 // from: 71.3
  SAY #37231 /* ~Нет. В тебе есть тьма. Я вижу ее в твоих глазах. Ты можешь совершить... много ужасного. Для тебя нет места в крестовом походе Каэлар. А теперь, иди.~ */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #37232 /* ~Иди, прежде чем я сотру тебя с лица Торила!~ */
  IF ~~ THEN DO ~AddJournalEntry(58038,QUEST_DONE)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",22)
AreaCheck("bd2000")
~ THEN BEGIN 76 // from:
  SAY #37233 /* ~Почему ты до сих пор тут? Иди.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",23)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",23)
~ THEN BEGIN 77 // from:
  SAY #37234 /* ~Я просил тебя уйти. Я не собираюсь больше повторять.~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",25)
~ EXIT
END

IF ~  Global("bd_bridgefort_plot","global",25)
~ THEN BEGIN 78 // from:
  SAY #37235 /* ~Сияющая Леди просит нас быть терпеливыми. Прости меня, Каэлар, моему терпению пришел конец. Так же как и твоей жизни!~ */
  IF ~~ THEN DO ~SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
END
