// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIRINA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIRINA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 38 31 even though they appear after this state */
~  StateCheck(Myself,STATE_CHARMED)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #69088 /* ~Рада встрече. Во всяком случае, настолько рада, как только это возможно. Ах, дьявол, к чему всё это? Мы разорены. Разорены! Его нет. Его больше нет. Мы ПОЛНОСТЬЮ лишились рубинового вина.~ */
  IF ~~ THEN REPLY #69089 /* ~И в чём проблема?~ */ GOTO 1
  IF ~~ THEN REPLY #69090 /* ~Такое случается, но не позволяй этому сломить тебя.~ */ GOTO 3
  IF ~~ THEN REPLY #69091 /* ~Забудь о вине. Есть куда более важные дела, которые стоит обсудить.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69092 /* ~Это наш самый популярный товар. Пройдёт совсем немного времени, прежде чем у меня тут соберётся пара десятков жаждущих моряков, требующих рубиновое вино, и у меня будет ни капли, чтобы им дать! Но я уверена, что ты здесь не для того, чтобы слушать о моих проблемах.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 3.0
  SAY #69093 /* ~Что я могу для тебя сделать, кроме как не выгнать тебя с кухни? Знаешь, я обычно не позволяю народу сюда заходить.~ */
  IF ~~ THEN REPLY #69094 /* ~Работая в таком месте, как это, я уверен, что ты слышала всевозможные истории о Каэлар.~ */ GOTO 4
  IF ~~ THEN REPLY #69095 /* ~Тогда я благодарю тебя за гостеприимство... боги свидетели, что я в нём нуждаюсь. В последнее время мне ужасно не везёт... моя жизнь разваливается.~ */ GOTO 9
  IF ~~ THEN REPLY #69096 /* ~В таком случае, не буду тебе больше мешать.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #69097 /* ~Хмм. Когда ты так говоришь, это действительно не выглядит такой уж большой проблемой...~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #69098 /* ~Пожалуй, так и есть. У каждого есть мнение о её Сиянии.~ */
  IF ~~ THEN REPLY #69099 /* ~Что ты думаешь о ней?~ */ GOTO 5
  IF ~~ THEN REPLY #69100 /* ~Мнения для меня бесполезны. Мне нужны факты.~ */ GOTO 8
  IF ~~ THEN REPLY #69101 /* ~Довольно. Я больше не собираюсь тратить на тебя время.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #69102 /* ~Она была хороша для бизнеса. Слишком хороша. Когда наши постоянные клиенты узнают, что у нас больше нет рубинового вина... ну, это моя проблема. Что касается Каэлар, она кажется достаточно приличной. Её последователи, с другой стороны...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 8.0 9.0
  SAY #69103 /* ~Я не знаю, кто хуже: наёмники, которые служат ей за золото, или те, кто следует за ней, потому что они действительно верят. Боги свидетели тому, что я слышала ужасные истории о тех и других, но не о самой леди.~ */
  IF ~~ THEN REPLY #69104 /* ~Благодарю. А теперь я оставлю тебя разбираться со своей проблемой.~ */ GOTO 7
  IF ~~ THEN REPLY #69105 /* ~Я мог бы сам рассказать тебе одну или две истории, если бы у меня было время. Но я действительно должен двигаться дальше.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 2.2 4.2 6.0 6.1
  SAY #69106 /* ~Береги себя. И если тебе повезёт найти немного рубинового вина, ну, ты знаешь кого-то, кто с радостью его у тебя возьмёт, да?~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",1)
SetGlobal("BD_IRINA_CHARMED","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1
  SAY #69107 /* ~Я бы помогла тебе, если бы могла, но ты найдёшь золото в Холмах Тролля раньше, чем ты узнаешь всю правду во всех историях о ней и её последователях.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 2.1
  SAY #69108 /* ~Мне очень хорошо знакомо это чувство... Вот. Может быть это поможет тебе. Теперь мне действительно нужно вернуться к работе.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",1)
SetGlobal("BD_IRINA_CHARMED","LOCALS",1)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 6
END

IF WEIGHT #3 /* Triggers after states #: 38 31 even though they appear after this state */
~  StateCheck(Myself,STATE_CHARMED)
GlobalGT("BD_IRINA_CHARMED","LOCALS",0)
~ THEN BEGIN 10 // from:
  SAY #45350 /* ~Приятно снова видеть тебя.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 38 31 even though they appear after this state */
~  !StateCheck(Myself,STATE_CHARMED)
Global("BD_IRINA_CHARMED","LOCALS",1)
~ THEN BEGIN 11 // from:
  SAY #69109 /* ~Ты! Продажная свинья, какая наглость!~ */
  IF ~~ THEN REPLY #69110 /* ~Я не хотел ничего плохого, миледи.~ */ GOTO 12
  IF ~  PartyHasItem("BDMISC12")
~ THEN REPLY #69111 /* ~Пока ты не пожалела о содеянном, знай, что мне удалось достать немного рубинового вина.~ */ GOTO 14
  IF ~~ THEN REPLY #69112 /* ~Ты меня с кем-то перепутала.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 13.0
  SAY #69113 /* ~Ты сделал что-то со мной... ты, ты как-то околдовал меня! Помогите! Кто-нибудь, помогите мне!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",3)
SetGlobal("bd_elfsong_tavern_attacked","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.2
  SAY #69114 /* ~Серьёзно...? О нет, нет, нет. Ты думаешь я тупая? Я знаю, что это был ты.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 11.1
  SAY #69115 /* ~Ах, ты, маленький хитрец, как ты...? Ладно. Оставь вино и уходи. Убирайся отсюда. Если я увижу тебя снова... ну, не дай мне снова увидеть тебя.~ */
  IF ~~ THEN DO ~SetGlobal("BD_IRINA_CHARMED","LOCALS",2)
SetGlobal("BD_real_ruby","BD0109",1)
SetGlobal("BD_SDD119_PLAY","GLOBAL",3)
TakePartyItem("BDMISC12")
DestroyItem("BDMISC12")
CreateCreature("BDBARRE1",[230.532],S)
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 38 31 even though they appear after this state */
~  !StateCheck(Myself,STATE_CHARMED)
Global("BD_IRINA_CHARMED","LOCALS",2)
~ THEN BEGIN 15 // from:
  SAY #69116 /* ~Я тебя предупреждала! Помогите! Кто-нибудь, помогите мне избить эту собаку!~ */
  IF ~~ THEN DO ~SetGlobal("bd_elfsong_tavern_attacked","GLOBAL",1)
Enemy()
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 38 31 even though they appear after this state */
~  Global("BD_SDD119_PLAY","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #45270 /* ~Мы разоримся. РАЗОРИМСЯ! Это худший день в моей жизни!~ */
  IF ~~ THEN REPLY #45271 /* ~Прошу прощения, миледи. Я могу вам чем-нибудь помочь?~ */ GOTO 17
  IF ~~ THEN REPLY #45273 /* ~Прекратите преувеличивать и расскажите мне, в чём проблема.~ */ GOTO 17
  IF ~~ THEN REPLY #45275 /* ~У меня нет времени выслушивать тебя.~ */ GOTO 29
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #45278 /* ~Я почти не могу произнести это вслух, но... наши бочки пусты. Мы ПОЛНОСТЬЮ ПРОДАЛИ рубиновое вино.~ */
  IF ~~ THEN REPLY #45279 /* ~Это плохо?~ */ GOTO 18
  IF ~~ THEN REPLY #45280 /* ~Настоящая трагедия. И что вы собираетесь делать?~ */ GOTO 18
  IF ~~ THEN REPLY #45281 /* ~Всего-то?~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1
  SAY #45282 /* ~Ты не понимаешь. Это вино - наш самый популярный товар!~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #45283 /* ~Всего-то? Всего-то? Как это понимать «всего-то»?~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 18.0 19.0
  SAY #45284 /* ~Ты не представляешь, сколько кораблей мы увидим в гавани в следующее десять дней. Жаждущие моряки будут требовать здесь рубинового вина, и нам нечего будет им предоставить!~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #45288 /* ~Эй, ты герой Врат Балдура, не так ли? <CHARNAME>, теперь я тебя узнаю. У тебя дружеские отношения с Советом...~ */
  IF ~~ THEN REPLY #45289 /* ~Да, я удостоен<PRO_HIMHER> этой чести.~ */ GOTO 22
  IF ~~ THEN REPLY #45290 /* ~Ты выглядишь так, как будто у тебя появилась идея. Пожалуйста, скажи, что я ошибаюсь. Чужие идеи постоянно приносят мне проблемы.~ */ GOTO 22
  IF ~~ THEN REPLY #45291 /* ~И что из этого?~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.1 21.2
  SAY #45292 /* ~Мне довелось узнать, что у герцога Белта есть личный запас рубинового вина в подвале Дворца Герцогов. Как думаешь, ты сможешь достать мне бочку?~ */
  IF ~~ THEN REPLY #45293 /* ~Ты хочешь, чтобы я украл из Дворца Герцогов?~ */ GOTO 23
  IF ~~ THEN REPLY #45294 /* ~Конечно, если в цене сойдёмся.~ */ GOTO 24
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #45296 /* ~У меня есть некоторые знания волшебства. Возможно, я смогу превратить бочку обычного вина в рубиновое.~ */ GOTO 30
  IF ~  !Class(LastTalkedToBy,SHAMAN)
Class(LastTalkedToBy,DRUID_ALL)
~ THEN REPLY #45297 /* ~Как друид, я понимаю природу таких напитков. Возможно, мне удастся превратить обычное вино в рубиновое.~ */ GOTO 30
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #45298 /* ~Рубинопьющие не разбираются в хорошем вине, когда вливают себе его в глотку! Позволь мне показать тебе РЕАЛЬНЫЙ напиток.~ */ GOTO 36
  IF ~~ THEN REPLY #45299 /* ~Я не заинтересован в этой глупости.~ */ GOTO 29
END

IF ~~ THEN BEGIN 23 // from: 22.0 25.0 30.2 36.1
  SAY #45300 /* ~Займи, укради... чёрт, оставь золото вместо него, меня не волнует. Мне просто нужно это вино!~ */
  IF ~~ THEN REPLY #45301 /* ~Я принесу тебе бочку, как только смогу проникнуть в погреб дворца.~ */ GOTO 28
  IF ~~ THEN REPLY #45302 /* ~Дай мне необходимое количество золота купить бочку с вином, чтобы я смог её оставить там.~ */ GOTO 26
  IF ~~ THEN REPLY #45295 /* ~Как я узнаю рубиновое вино?~ */ GOTO 25
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #45296 /* ~У меня есть некоторые знания волшебства. Возможно, я смогу превратить бочку обычного вина в рубиновое.~ */ GOTO 30
  IF ~  !Class(LastTalkedToBy,SHAMAN)
Class(LastTalkedToBy,DRUID_ALL)
~ THEN REPLY #45297 /* ~Как друид, я понимаю природу таких напитков. Возможно, мне удастся превратить обычное вино в рубиновое.~ */ GOTO 30
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #45298 /* ~Рубинопьющие не разбираются в хорошем вине, когда вливают себе его в глотку! Позволь мне показать тебе РЕАЛЬНЫЙ напиток.~ */ GOTO 36
  IF ~~ THEN REPLY #45303 /* ~Что ты мне дашь за это?~ */ GOTO 24
  IF ~~ THEN REPLY #45304 /* ~Я не собираюсь красть у Великих Герцогов. Особенно, ради тебя.~ */ GOTO 29
END

IF ~~ THEN BEGIN 24 // from: 22.1 23.6 25.1
  SAY #45305 /* ~О-о-о-о, тебя ждёт БОЛЬШОЕ вознаграждение. Да, это будет нечто. Но сначала, принеси мне вино!~ */
  IF ~~ THEN REPLY #45301 /* ~Я принесу тебе бочку, как только смогу проникнуть в погреб дворца.~ */ GOTO 28
  IF ~~ THEN REPLY #45295 /* ~Как я узнаю рубиновое вино?~ */ GOTO 25
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #45296 /* ~У меня есть некоторые знания волшебства. Возможно, я смогу превратить бочку обычного вина в рубиновое.~ */ GOTO 30
  IF ~  !Class(LastTalkedToBy,SHAMAN)
Class(LastTalkedToBy,DRUID_ALL)
~ THEN REPLY #45297 /* ~Как друид, я понимаю природу таких напитков. Возможно, мне удастся превратить обычное вино в рубиновое.~ */ GOTO 30
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #45298 /* ~Рубинопьющие не разбираются в хорошем вине, когда вливают себе его в глотку! Позволь мне показать тебе РЕАЛЬНЫЙ напиток.~ */ GOTO 36
  IF ~~ THEN REPLY #45306 /* ~Дай мне необходимое количество золота, чтобы выкупить бочку с вином. Я оставлю его вместо неё.~ */ GOTO 26
  IF ~~ THEN REPLY #45304 /* ~Я не собираюсь красть у Великих Герцогов. Особенно, ради тебя.~ */ GOTO 29
END

IF ~~ THEN BEGIN 25 // from: 23.2 24.1 32.1
  SAY #45307 /* ~От него исходит очень острый, пряный запах. Обычно вино пахнет... вином.~ */
  IF ~~ THEN REPLY #45308 /* ~И ты действительно хочешь, чтобы я украл<PRO_HIMHER> бочку из Дворца Герцогов?~ */ GOTO 23
  IF ~~ THEN REPLY #45309 /* ~Что ты мне дашь, если я сделаю это?~ */ GOTO 24
  IF ~~ THEN REPLY #45310 /* ~Ты же не серьёзно думаешь, что я ограблю Дворец Герцогов для тебя?~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 23.1 24.5 32.2
  SAY #45311 /* ~Хорошо, вот кошелёк с 50 золотыми монетами. Оставь его вместо бочки.~ */
  IF ~~ THEN REPLY #45301 /* ~Я принесу тебе бочку, как только смогу проникнуть в погреб дворца.~ */ DO ~SetGlobal("bd_irina_50_gold","GLOBAL",1)
GiveGoldForce(50)
~ GOTO 28
  IF ~~ THEN REPLY #61794 /* ~Как я узнаю бочку с рубиновым вином?~ */ DO ~SetGlobal("bd_irina_50_gold","GLOBAL",1)
GiveGoldForce(50)
~ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #61795 /* ~У него очень резкий, пряный запах. А теперь иди! И поспеши вернуться, как только раздобудешь вино!~ */
  IF ~~ THEN DO ~AddJournalEntry(45475,QUEST)
SetGlobal("BD_SDD119_PLAY","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 23.0 24.0 26.0 32.0
  SAY #45312 /* ~Возвращайся скорее, как только у тебя будет вино!~ */
  IF ~~ THEN DO ~AddJournalEntry(45475,QUEST)
SetGlobal("BD_SDD119_PLAY","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 16.2 22.5 23.7 24.6 25.2 32.3
  SAY #45313 /* ~Как знаешь. Тебе хуже, не мне!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 22.2 22.3 23.3 23.4 24.2 24.3
  SAY #45314 /* ~Ты так думаешь? Ладно, тогда. Вот бочка с обычными вином - делай, что сможешь.~ */
  IF ~  !Class(LastTalkedToBy,SHAMAN)
Class(LastTalkedToBy,DRUID_ALL)
~ THEN REPLY #45315 /* ~Хорошо, я зачарую бочку.~ */ DO ~StartCutSceneMode()
SetGlobal("bd_enchant_drink","BD0109",1)
ActionOverride(LastTalkedToBy,Face(NW))
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_CAST))
SmallWait(2)
CreateVisualEffect("ICPRAYI",[208.488])
Face(NW)
Wait(2)
MoveToPoint([233.522])
Wait(1)
EndCutSceneMode()
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #45315 /* ~Хорошо, я зачарую бочку.~ */ DO ~StartCutSceneMode()
SetGlobal("bd_enchant_drink","BD0109",1)
ActionOverride(LastTalkedToBy,Face(NW))
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_CAST))
SmallWait(2)
CreateVisualEffect("magres3",[208.488])
Face(NW)
Wait(2)
MoveToPoint([233.522])
Wait(1)
EndCutSceneMode()
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #45316 /* ~Я передумал. Ты говорила, что хочешь, чтобы я украл бочку с вином?~ */ GOTO 23
END

IF WEIGHT #0 ~  Global("bd_enchant_drink","BD0109",1)
~ THEN BEGIN 31 // from:
  SAY #45317 /* ~Пора попробовать на вкус...~ */
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
CheckStatGT(LastTalkedToBy,15,INT)
~ THEN DO ~SetGlobal("bd_enchant_drink","BD0109",2)
~ GOTO 33
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN DO ~SetGlobal("bd_enchant_drink","BD0109",2)
~ GOTO 32
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
CheckStatGT(LastTalkedToBy,15,WIS)
~ THEN DO ~SetGlobal("bd_enchant_drink","BD0109",2)
~ GOTO 33
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
CheckStatLT(LastTalkedToBy,16,WIS)
~ THEN DO ~SetGlobal("bd_enchant_drink","BD0109",2)
~ GOTO 35
END

IF ~~ THEN BEGIN 32 // from: 31.1
  SAY #45318 /* ~Алатхан правый! Это УЖАСНО! Я не могу продавать такое! Ты ДОЛЖЕН возместить ущерб.~ */
  IF ~~ THEN REPLY #45319 /* ~Извини. Я принесу тебе вино сразу же, как только попаду в погреб дворца.~ */ GOTO 28
  IF ~~ THEN REPLY #45295 /* ~Как я узнаю рубиновое вино?~ */ GOTO 25
  IF ~~ THEN REPLY #45306 /* ~Дай мне необходимое количество золота, чтобы выкупить бочку с вином. Я оставлю его вместо неё.~ */ GOTO 26
  IF ~~ THEN REPLY #45304 /* ~Я не собираюсь красть у Великих Герцогов. Особенно, ради тебя.~ */ GOTO 29
END

IF ~~ THEN BEGIN 33 // from: 31.0 31.2
  SAY #45320 /* ~Застрин! Это потрясающе, это прямо, как рубиновое вино! Спасибо, спасибо тебе! Возьми этот шлем, пожалуйста. Это лишь малое вознаграждение за то, что ты спас мою работу.~ */
  IF ~~ THEN REPLY #45321 /* ~Рад, что смог помочь.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_fake_ruby","BD0109",1)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
  IF ~~ THEN REPLY #45322 /* ~Шлем из кружки? Ну, это... уникально.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_fake_ruby","BD0109",1)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
  IF ~~ THEN REPLY #45323 /* ~С этого момента постарайся управлять своей кухней с меньшей некомпетентностью.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_fake_ruby","BD0109",1)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0 33.1 33.2 38.0 38.1 38.2
  SAY #45324 /* ~Нет времени болтать! Пора возвращаться к работе!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 31.3
  SAY #45325 /* ~Я... чувствую себя странно... «хик»~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
CreateVisualEffectObject("SPPOLYMP",Myself)
CreateVisualEffectObject("POLYBACK",Myself)
ApplySpellRES("bdirina",Myself)
Wait(1)
Polymorph(SQUIRREL)
SetPlayerSound(Myself,-1,INITIAL_MEETING)
SetPlayerSound(Myself,-1,DAMAGE)
SetPlayerSound(Myself,-1,DYING)
SetPlayerSound(Myself,20285,SELECT_COMMON1)
SetPlayerSound(Myself,20286,HIDDEN_IN_SHADOWS)
SetPlayerSound(Myself,20320,SPELL_DISRUPTED)
SetGlobal("BD_SDD119_PLAY","GLOBAL",2)
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 22.4 23.5 24.4
  SAY #45326 /* ~О чём ты говоришь? Что за напиток?~ */
  IF ~~ THEN REPLY #45327 /* ~Это рецепт, который использует мой народ: Возьми бочку красного виноградного вина и добавь две горсти соли и щепотку серы. Дай отстояться в течение трёх минут прежде чем взбалтывать, и убедись, что сидишь перед употреблением. Мы называем его Тоунгблистер!~ */ GOTO 37
  IF ~~ THEN REPLY #45328 /* ~Забудь, я не хочу делиться своим рецептом. Ты говорила, что хочешь, чтобы я украл бочку с вином?~ */ GOTO 23
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #45329 /* ~Хорошо, давай попробуем...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("BD_dwarf_recipe","BD0109",1)
MoveToPoint([223.516])
Wait(1)
MoveToPoint([648.281])
Face(SW)
Wait(3)
DialogueInterrupt(TRUE)
StartDialogNoSet([PC])
~ EXIT
END

IF WEIGHT #1 ~  Global("BD_dwarf_recipe","BD0109",1)
~ THEN BEGIN 38 // from:
  SAY #45330 /* ~Ты прав! Это потрясающе - НАМНОГО лучше рубинового вина! Спасибо, спасибо тебе! Вот, возьми этот шлем в качестве награды.~ */
  IF ~~ THEN REPLY #45331 /* ~Рад, что смог помочь.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_dwarf_recipe","BD0109",2)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
  IF ~~ THEN REPLY #45332 /* ~Шлем из кружки? Ну, это... уникально.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_dwarf_recipe","BD0109",2)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
  IF ~~ THEN REPLY #45333 /* ~С этого момента постарайся управлять своей кухней с меньшей некомпетентностью.~ */ DO ~AddJournalEntry(45476,QUEST_DONE)
SetGlobal("BD_dwarf_recipe","BD0109",2)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 34
END

IF WEIGHT #7 ~  Global("BD_SDD119_PLAY","GLOBAL",1)
~ THEN BEGIN 39 // from:
  SAY #45334 /* ~Ты вернулся! Смог уже достать рубиновое вино для меня?~ */
  IF ~~ THEN REPLY #45335 /* ~Нет, ещё нет.~ */ GOTO 40
  IF ~~ THEN REPLY #45336 /* ~Ещё раз, как я распознаю рубиновое вино?~ */ GOTO 41
  IF ~  PartyHasItem("BDMISC11")
!PartyHasItem("BDMISC12")
~ THEN REPLY #46454 /* ~Да, оно у меня здесь.~ */ GOTO 45
  IF ~  PartyHasItem("BDMISC12")
~ THEN REPLY #45337 /* ~Да, оно у меня. Это, безусловно, рубиновое вино.~ */ DO ~SetGlobal("BD_real_ruby","BD0109",1)
TakePartyItem("BDMISC12")
DestroyItem("BDMISC12")
CreateCreature("BDBARRE1",[230.532],S)
~ GOTO 42
END

IF ~~ THEN BEGIN 40 // from: 39.0 41.0
  SAY #45338 /* ~Тогда поторопись!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.1
  SAY #45339 /* ~От него исходит очень острый, пряный запах. Обычное вино пахнет вином.~ */
  IF ~~ THEN REPLY #45340 /* ~Я принесу бочку сразу же, как только достану её из погреба дворца.~ */ GOTO 40
END

IF ~~ THEN BEGIN 42 // from: 39.3
  SAY #45341 /* ~Ты достал<PRO_HIMHER> её! Я спасена! Я имею в виду, таверна спасена!~ */
  IF ~~ THEN REPLY #45342 /* ~Рад<PRO_HIMHER>, что удалось помочь.~ */ GOTO 43
  IF ~~ THEN REPLY #45343 /* ~Что насчёт награды?~ */ GOTO 43
  IF ~~ THEN REPLY #45344 /* ~Прекрати. Я только принёс бочку в обмен на оплату.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0 42.1 42.2
  SAY #45345 /* ~Вот, возьми этот шлем в качестве награды. Потрясающе, не правда ли?~ */
  IF ~~ THEN REPLY #45346 /* ~Я очень благодарен, Ирина.~ */ DO ~AddJournalEntry(45487,QUEST_DONE)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 44
  IF ~~ THEN REPLY #45347 /* ~Шлем из кружки? Это... уникально.~ */ DO ~AddJournalEntry(45487,QUEST_DONE)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 44
  IF ~~ THEN REPLY #45348 /* ~С этого момента постарайся управлять своей кухней с меньшей некомпетентностью.~ */ DO ~AddJournalEntry(45487,QUEST_DONE)
AddexperienceParty(500)
GiveItem("BDHELM05",LastTalkedToBy)
~ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0 43.1 43.2
  SAY #45349 /* ~Нет времени болтать! Пора возвращаться к работе!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 45 // from: 39.2
  SAY #46455 /* ~Что за...не рубиновое вино! Это скучное старое вино! Я говорила тебе, у рубинового вина имеется пряный аромат. А теперь вернись и принеси мне нужное!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  Global("BD_SDD119_PLAY","GLOBAL",3)
~ THEN BEGIN 46 // from:
  SAY #45350 /* ~Приятно снова видеть тебя.~ */
  IF ~~ THEN REPLY #45351 /* ~Тебя тоже приятно видеть, Ирина.~ */ GOTO 47
  IF ~~ THEN REPLY #45353 /* ~О, это снова ты. Мне нужно идти.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0 46.1
  SAY #45357 /* ~Нет времени болтать! Пора возвращаться к работе!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 ~  Global("BD_SDD119_PLAY","GLOBAL",2)
~ THEN BEGIN 48 // from:
  SAY #37122 /* ~*пищит*~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~  Global("BD_SDD119_PLAY","GLOBAL",4)
~ THEN BEGIN 49 // from:
  SAY #49359 /* ~Всё было таким, таким - таким БОЛЬШИМ... я была белкой... Белкой! ПОЧЕМУ Я БЫЛА БЕЛКОЙ?~ */
  IF ~~ THEN REPLY #49360 /* ~Возможно, это была моя ошибка.~ */ DO ~AddJournalEntry(55866,QUEST_DONE)
SetGlobal("BD_SDD119_PLAY","GLOBAL",5)
AddexperienceParty(250)
~ GOTO 50
  IF ~~ THEN REPLY #49361 /* ~Что я могу сказать? Мистика.~ */ DO ~AddJournalEntry(55866,QUEST_DONE)
SetGlobal("BD_SDD119_PLAY","GLOBAL",5)
AddexperienceParty(250)
~ GOTO 50
  IF ~~ THEN REPLY #49362 /* ~Хватит жаловаться. Теперь ты в порядке.~ */ DO ~SetGlobal("BD_SDD119_PLAY","GLOBAL",5)
AddJournalEntry(55866,QUEST_DONE)
AddexperienceParty(250)
~ GOTO 50
END

IF WEIGHT #11 ~  Global("BD_SDD119_PLAY","GLOBAL",5)
~ THEN BEGIN 50 // from: 49.0 49.1 49.2
  SAY #49363 /* ~Отойди от меня! Я больше не хочу быть белкой! Постой... а где мой хвост?~ */
  IF ~~ THEN EXIT
END
