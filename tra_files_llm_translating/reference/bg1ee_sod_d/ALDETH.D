// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ALDETH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ALDETH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 26 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
GlobalLT("Chapter","GLOBAL",6)
AreaCheck("AR2200")
~ THEN BEGIN 0 // from:
  SAY #939 /* ~О, прошу прощения за грубость, я по ошибке принял тебя за кое-кого другого. Позволь представиться, я Алдет Сашенстар. Пойми, в данный момент я живу под ужасным давлением. Видишь ли, <SIRMAAM>, несколько неотесанных дикарей заявили, что собираются убить меня и моих друзей. Я скрывался в этой хижине несколько дней, и у меня не было возможности сбежать. Возможно, <LADYLORD> с добрым сердцем, поможет товарищу в беде?~ */
  IF ~~ THEN REPLY #947 /* ~Да, я сделаю это.~ */ GOTO 4
  IF ~~ THEN REPLY #948 /* ~Нет, у меня нет на это времени.~ */ GOTO 3
END

IF WEIGHT #2 /* Triggers after states #: 26 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
GlobalLT("Chapter","GLOBAL",6)
AreaCheck("AR2200")
~ THEN BEGIN 1 // from:
  SAY #940 /* ~С какой целью ты бродишь так далеко в землях Клоаквуда? Хочешь подзаработать немного денег? Если да, я готов заплатить приличную сумму за твою помощь. Я Алдет Сашенстар, дворянин из Врат Балдура. Быть может, тебе доводилось слышать обо мне? Впрочем, это не имеет значения, мне нужен кто-нибудь сильный для защиты от кучки дикарей. Эти негодяи угрожают мне и моим товарищам физической расправой. Тебя это интересует?~ */
  IF ~~ THEN REPLY #949 /* ~Да, интересует.~ */ DO ~SetGlobal("TalkedToAldeth","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #950 /* ~Нет, у меня нет на это времени.~ */ GOTO 3
END

IF WEIGHT #3 /* Triggers after states #: 26 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
GlobalLT("Chapter","GLOBAL",6)
AreaCheck("AR2200")
~ THEN BEGIN 2 // from:
  SAY #941 /* ~Мне всё равно, кто ты, так что убирайся отсюда. Хватит с меня всяких негодяев, приносящих одни неприятности.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #942 /* ~Что ж, мне жаль, что ты так считаешь. Похоже, ты столь же бестактен, как и те отморозки в лесу. Научись-ка лучше манерам, животное.~ [ALDET04] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0
  SAY #943 /* ~Прекрасно! Рад, что тебе хватает порядочности помочь мне в таком положении. Позволь объяснить ситуацию. Мы с друзьями приходим сюда каждый год поохотиться. Однако в этот раз кучка лесных дикарей стала угрожать нам физической расправой, если мы не прекратим охоту. Как цивилизованные личности, естественно, мы понимали, что имеем полное право охотиться там, где нам нравится. Спустя еще несколько дней эти примитивные лесные жители лишились последних признаков гуманности и убили Эльбана, одного из моих старых друзей. Уверен, они собираются напасть на нашу хижину, так что лучше к этому приготовиться.~ */
  IF ~~ THEN DO ~SetGlobal("HelpAldeth","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("Aldcut01")
~ UNSOLVED_JOURNAL #26820 /* ~Алдет Сашенстар
Я согласился помочь Алдету Сашенстару, дворянину из Врат Балдура, отбиться от банды дикарей.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #944 /* ~Не слушай этих дикарей, говорящих ерунду, <PRO_GIRLBOY>. Они лгут, как и подобает таким бескультурным варварам.~ */
  IF ~~ THEN REPLY #960 /* ~Извини, Алдет, но я на стороне друидов. У них есть прекрасный бальзам из алоэ, образцы которого они раздают, а мое одеяние немного натирает, понимаешь?~ */ GOTO 6
  IF ~~ THEN REPLY #961 /* ~Тебе не кажется, что ты слишком груб, Сенияд? Я не могу просто позволить тебе убить Алдета. Ну же, почему бы нам не прийти к мирному решению?~ */ EXTERN ~SENIYA~ 1
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIJ~ 14
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #945 /* ~Что?! У тебя что, помутился рассудок, раз ты хочешь связаться с бандой сумасшедших? Вероломное отребье, ты поплатишься за свою глупость! Я разберусь с Сениядом после того, как убью тебя!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
ActionOverride("Seniyad",MoveToPoint([2773.2162]))
ActionOverride("Seniyad",Face(NNW))
Shout(4)
Enemy()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 26 even though they appear after this state */
~  GlobalGT("KilledDruids","GLOBAL",3)
Global("HelpAldeth","GLOBAL",1)
GlobalLT("Chapter","GLOBAL",6)
AreaCheck("AR2200")
~ THEN BEGIN 7 // from:
  SAY #946 /* ~Благодарю тебя за помощь. Если когда-нибудь окажешься во Вратах Балдура, приходи в главное здание Лиги Торговцев, и я помогу тебе всем, чем смогу. А пока прими это в знак моей благодарности.~ */
  IF ~~ THEN DO ~SetGlobal("AldethMove","GLOBAL",1)
GiveItem("POTN09",LastTalkedToBy)
Shout(5)
AddexperienceParty(2000)
EraseJournalEntry(26820)
EscapeArea()
~ SOLVED_JOURNAL #26821 /* ~Алдет Сашенстар
Алдет Сашенстар был так благодарен мне за то, что я помог ему отбиться от друидов, что пригласил меня посетить его имение во Вратах Балдура.~ */ EXIT
  IF ~  Global("DefusedDruids","GLOBAL",1)
~ THEN DO ~SetGlobal("AldethMove","GLOBAL",1)
GiveItem("POTN09",LastTalkedToBy)
Shout(5)
AddexperienceParty(2000)
EraseJournalEntry(26820)
EscapeArea()
~ SOLVED_JOURNAL #32835 /* ~Алдет Сашенстар
Алдет Сашенстар был так благодарен мне за то, что я разрядил ситуацию с друидами, что пригласил меня посетить его имение во Вратах Балдура.~ */ EXIT
END

IF WEIGHT #11 /* Triggers after states #: 24 28 27 21 14 9 26 even though they appear after this state */
~  Global("StartAldethCUTSCENE","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #1030 /* ~Из-за чего такое сборище, что здесь происходит? Объяснись, Ирлентри! Зачем ты распространяешь ложные слухи о моей годовщине, ведь прекрасно знаешь, что она не сегодня?~ */
  IF ~~ THEN EXTERN ~IRLENT~ 3
END

IF WEIGHT #5 /* Triggers after states #: 26 even though they appear after this state */
~  Global("Chapter","GLOBAL",5)
Global("AldethMove","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #1031 /* ~Как приятно видеть тебя снова. Не узнаешь меня? Это я, Алдет Сашенстар. Я так рад встретить тебя, особенно в такое время. Нам нужно поговорить наедине. Ты выслушаешь меня?~ */
  IF ~~ THEN REPLY #1054 /* ~Конечно, выслушаю. Что ты хотел сказать?~ */ GOTO 11
  IF ~~ THEN REPLY #1055 /* ~Извини, у меня важные дела. Нет времени заниматься чем-то еще.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.1 11.0 12.0 13.1
  SAY #1033 /* ~Я думал, ты намного благороднее, <SIRMAAM>, но, видимо, ошибался. Что ж, мне лишь остается найти кого-нибудь, кто сможет выполнить мое задание. Я еще задержусь здесь ненадолго, так что сообщи мне, если передумаешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #1036 /* ~Большое спасибо, <BROTHERSISTER>. Но это должно остаться между нами. Прости за такую скрытность и таинственность, но назревает нечто ужасное. Ты знаешь, что я один из основных акционеров Лиги Торговцев. Так вот, у компании есть еще два совладельца, Ирлентри и Зорл Мийяр, и они оба очень уважаемые джентльмены. Когда я вернулся с охоты (должен добавить, благодаря тебе), я обнаружил, что оба моих партнера сильно изменились, не то чтобы явно или внешне, но как-то неуловимо и очень зловеще.~ */
  IF ~~ THEN REPLY #1059 /* ~Эх, послушай, Алдет, может мы и друзья и всё такое, и у тебя самого наверняка есть какие-то проблемы, но мое дело важнее. Сожалею, но не могу помочь тебе прямо сейчас.~ */ GOTO 10
  IF ~~ THEN REPLY #1060 /* ~Хорошо, продолжай. Что значит зловеще?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #1037 /* ~Такое ощущение, что мои партнеры стали совершенно другими пока меня не было. Они слишком лихо разбазаривают ресурсы нашей компании на несерьезные и глупые затеи. Если они будут продолжать в том же духе, компания развалится за несколько недель. Я знаю, один раз тебе уже пришлось выручать меня, но я вновь прошу тебя о помощи. Мне больше не к кому обратиться.~ */
  IF ~~ THEN REPLY #1061 /* ~Кажется, это не совсем мой профиль. Думаю, тебе стоит поискать кого-нибудь еще, кто больше подходит для такой работы.~ */ GOTO 10
  IF ~~ THEN REPLY #1062 /* ~Что мне нужно сделать?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.1
  SAY #1038 /* ~Идем вместе со мной в главное здание Лиги Торговцев. Я всем расскажу, что мы давние друзья, и размещу тебя в комнате для гостей. Оттуда ты сможешь следить за моими партнерами, используя магию или любые другие навыки. Узнай столько, сколько сможешь, за время своего визита и сообщи мне о результатах, когда закончишь. На это должно уйти не более двух дней.~ */
  IF ~~ THEN REPLY #1063 /* ~Похоже на легкую работу. Я сделаю это.~ */ GOTO 25
  IF ~~ THEN REPLY #1064 /* ~Похоже, дело-то не сложное. Почему бы тебе не сделать это самому?~ */ GOTO 10
END

IF WEIGHT #6 /* Triggers after states #: 26 even though they appear after this state */
~  Global("Chapter","GLOBAL",5)
Global("AldethMove","GLOBAL",2)
GlobalLT("AldethDopple","GLOBAL",16)
!Global("ZorlIrelentHostile","GLOBAL",1)
!Global("LiedBrandilar","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #1040 /* ~Приветствую. Как идут дела? Удалось что-нибудь узнать?~ */
  IF ~~ THEN REPLY #1067 /* ~Я делаю, что могу, но пока мне не удалось узнать ничего необычного.~ */ GOTO 15
  IF ~  Global("TalkedToZorlIrenl","GLOBAL",1)
~ THEN REPLY #1068 /* ~Да, действительно, с твоими партнерами происходит что-то необычное.~ */ GOTO 16
  IF ~  Global("ZorlParty","GLOBAL",1)
~ THEN REPLY #1069 /* ~Ничего особенного, но почему ты решил отпраздновать свою годовщину именно в такой момент?~ */ GOTO 17
  IF ~  OR(3)
PartyHasItem("scrl2o")
PartyHasItem("scrl2p")
PartyHasItem("scrl2q")
~ THEN REPLY #1246 /* ~Мне удалось найти кое-какие документы, которые могут оказаться очень интересными.~ */ DO ~TakePartyItem("scrl2o")
TakePartyItem("scrl2p")
TakePartyItem("scrl2q")
~ GOTO 29
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #1041 /* ~Печально. Что ж, продолжай попытки. Увидимся позже.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #1042 /* ~Приятно это слышать. А то я начал думать, что становлюсь параноиком. Что ж, продолжай расследование.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.2
  SAY #1043 /* ~Что? Моя годовщина еще не скоро.~ */
  IF ~~ THEN REPLY #1070 /* ~Что ж, пожалуй, придется выяснить, что всё это значит.~ */ GOTO 18
  IF ~~ THEN REPLY #1071 /* ~Не нравится мне всё это. Думаю, надо убираться отсюда и как можно скорее.~ */ GOTO 19
  IF ~~ THEN REPLY #1072 /* ~Наверное, следует вызвать командира твоей стражи. Настало время решить эту проблему.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #1044 /* ~Согласен. Может ты выяснишь, что за глупости тут творятся? Поговори с командиром моей стражи. Его зовут Брандилар, если вы еще не знакомы.~ */
  IF ~~ THEN DO ~SetGlobal("TalkToBrandilar","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #1045 /* ~Не думал, что ты столь малодушен.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #1046 /* ~Верно мыслишь. Почему бы тебе не встретиться с Брандиларом, командиром стражи?~ */
  IF ~~ THEN DO ~SetGlobal("TalkToBrandilar","GLOBAL",1)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 26 even though they appear after this state */
~  Global("Chapter","GLOBAL",7)
~ THEN BEGIN 21 // from:
  SAY #2123 /* ~Приветствую тебя, <BROTHERSISTER>. Немало времени прошло с нашей последней встречи. Тяжелые времена настали для нашего прекрасного города. Пожалуй, нам стоит пройти в вестибюль и обсудить кое-что.~ */
  IF ~~ THEN REPLY #2126 /* ~Извини, у меня сейчас нет времени на разговоры. Увидимся позже.~ */ EXIT
  IF ~~ THEN REPLY #2127 /* ~Мы можем обсудить это прямо здесь.~ */ DO ~CreateCreature("FLAMAL",[281.450],S)
CreateCreature("FFHUNT1",[221.425],S)
CreateCreature("FFHUNT2",[468.293],S)
CreateCreature("FFHUNT3",[503.269],S)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #2124 /* ~Итак, расскажи о слухах, что тебя якобы обвиняют в убийстве руководителей Железного Трона.~ */
  IF ~~ THEN REPLY #2128 /* ~Особо нечего рассказывать.~ */ EXTERN ~FLAMAL~ 0
  IF ~~ THEN REPLY #2129 /* ~Меня подставили. Их убил кто-то другой.~ */ EXTERN ~FLAMAL~ 0
  IF ~~ THEN REPLY #2130 /* ~Эти сукины дети пали от моей руки.~ */ EXTERN ~FLAMAL~ 0
END

IF ~~ THEN BEGIN 23 // from:
  SAY #2125 /* ~Сожалею, но ты преступн<MANWOMAN>, и я, как порядочный дворянин, не могу укрывать тебя. Это было бы пятном на моей чести.~ */
  IF ~~ THEN REPLY #2131 /* ~Свое предательское оправдание можешь засунуть в кучу дерьма, а твоя честь, это последнее, о чём тебе стоило бы беспокоиться!~ */ DO ~SetGlobal("flamalenemy","GLOBAL",1)
ActionOverride("Brandi",EscapeArea())
EscapeArea()
~ JOURNAL #6534 /* ~Алдет Сашенстар сдал меня Пламенному Кулаку!~ */ EXIT
  IF ~~ THEN REPLY #2132 /* ~Я сдаюсь.~ */ JOURNAL #6534 /* ~Алдет Сашенстар сдал меня Пламенному Кулаку!~ */ EXTERN ~FLAMAL~ 1
END

IF WEIGHT #10 /* Triggers after states #: 28 27 26 even though they appear after this state */
~  Global("HelpAldeth","GLOBAL",0)
!Global("LiedBrandilar","GLOBAL",1)
~ THEN BEGIN 24 // from:
  SAY #5737 /* ~Думаю, мне нечего тебе сказать! Почему бы тебе не оставить меня в покое?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 13.0
  SAY #5738 /* ~Тогда просто следуй за мной в главное здание Лиги Торговцев. Как только окажешься внутри, можешь сразу же начинать расследование. Я буду ждать доклада о твоих результатах на втором этаже.~ */
  IF ~~ THEN DO ~SetGlobal("AldethMove","GLOBAL",2)
MoveToPoint([3244.2519])
OpenDoor("DOOR0127")
DestroySelf()
~ UNSOLVED_JOURNAL #26822 /* ~Расследование в главном здании Лиги Торговцев
Алдет Сашенстар попросил меня расследовать странные происшествия в главном здании Лиги Торговцев. Он будет ждать от меня результатов на втором этаже.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 26 // from:
  SAY #5739 /* ~Меня зовут Алдет Сашенстар. Вместе со своими партнерами Зорлом и Ирлентри, я управляю Лигой Торговцев во Вратах Балдура. Я очень богатый человек.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  Global("Chapter","GLOBAL",5)
Global("HelpAldeth","GLOBAL",1)
GlobalGT("AldethDopple","GLOBAL",15)
~ THEN BEGIN 27 // from:
  SAY #5740 /* ~Должен поблагодарить тебя за спасение моего консорциума! Я щедро вознагражу тебя за всё, что тебе пришлось для меня сделать. Надеюсь, это будет достаточной наградой. Этот меч — семейная реликвия, он пригодится тебе, если ты снова столкнешься с подобными, меняющими форму существами. И знай, что если вдруг ты попадешь в беду, в моем имении тебе всегда помогут.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26822)
EraseJournalEntry(26823)
EraseJournalEntry(26824)
EraseJournalEntry(26825)
EraseJournalEntry(26826)
EraseJournalEntry(26827)
GiveItem("SW1H03",LastTalkedToBy)
GivePartyGold(100)
SetGlobal("HelpAldeth","GLOBAL",2)
SetGlobal("AldethMove","GLOBAL",3)
AddexperienceParty(5000)
~ SOLVED_JOURNAL #26828 /* ~Расследование в главном здании Лиги Торговцев
Разобравшись с доппельгангерами и доложив об этом Алдету Сашенстару, он вручил мне меч, предназначенный для борьбы с существами, которые способны менять свою форму. Думаю, ему следовало это сделать до моего столкновения с доппельгангерами!~ */ EXIT
END

IF WEIGHT #9 ~  Global("Chapter","GLOBAL",5)
Global("HelpAldeth","GLOBAL",2)
~ THEN BEGIN 28 // from:
  SAY #5741 /* ~Сожалею, но у меня очень много дел по восстановлению моего разрушенного консорциума. Возможно, мы еще увидимся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 14.3
  SAY #32192 /* ~Сначала Эльбан погиб, а теперь еще и это! Надо действовать очень осторожно, ведь если эти документы правдивы, нам грозит огромная опасность. Поговаривают, что сегодня у меня годовщина. Это не так, но, возможно, у нас получится этим воспользоваться, чтобы докопаться до сути происходящего. Может, встретимся чуть позже наверху? Ты иди, а я за тобой следом, мне еще с Брандиларом посоветоваться надо.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Aldcut02")
~ EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #32193 /* ~Значит, документы не врут... Вы, подлые твари, ответите за содеянное. Брандилар! Арестуй этих тупиц.~ */
  IF ~~ THEN DO ~SetGlobal("StartAldethCUTSCENE","GLOBAL",2)
ActionOverride("Brandi",MoveToPoint([607.551]))
~ EXIT
END

IF WEIGHT #12 ~  GlobalLT("AldethDopple","GLOBAL",16)
!Global("LiedBrandilar","GLOBAL",1)
~ THEN BEGIN 31 // from:
  SAY #32194 /* ~Монстры всё еще живы. Покончи с ними.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~  Global("LiedBrandilar","GLOBAL",1)
!Global("BrandilarDenied","GLOBAL",1)
~ THEN BEGIN 32 // from:
  SAY #32195 /* ~Не стоило тебе лгать Брандилару! Полагаю, я должен был упомянуть, что ему можно доверять, но уже слишком поздно, твоя репутация подорвана, и он больше не поверит тебе. Я поговорю с ним, но тем временем всеми дальнейшими разбирательствами займусь сам лично.~ */
  IF ~~ THEN DO ~SetGlobal("LiedBrandilar","GLOBAL",2)
~ EXIT
END
