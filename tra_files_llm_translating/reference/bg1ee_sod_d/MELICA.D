// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MELICA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MELICA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 29 27 15 even though they appear after this state */
~  !Dead("ChickenWolf")
~ THEN BEGIN 0 // from:
  SAY #5665 /* ~КУДА-А-АХ-ТАХ-ТАХ! Ва-а-а!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #5666 /* ~Куд-кудах! НА ПОМО-О-ОЩЬ... куд-кудах!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 29 27 15 even though they appear after this state */
~  Global("TalkedToChicken","GLOBAL",0)
Dead("ChickenWolf")
~ THEN BEGIN 2 // from:
  SAY #5667 /* ~Сп... Спасибо тебе. *кудахчет* За мое *кудахчет* спасение.~ */
  IF ~~ THEN REPLY #5668 /* ~Надо же! Сдается мне, ты не просто говорящий цыпленок!~ */ DO ~SetGlobal("TalkedToChicken","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #5669 /* ~Похоже, меня слишком часто били по голове. Скоро начну с хомяками разговаривать.~ */ DO ~SetGlobal("TalkedToChicken","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #5670 /* ~А-а-а! Порождение нечестивой магии! В этого цыпленка вселился дух! Эта птица ПРОКЛЯТА!~ */ DO ~SetGlobal("TalkedToChicken","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #5671 /* ~Если твое *кудахчет* выступление закончено, *кудахчет* смею заметить, что мое положение крайне *кудахчет* плачевное!~ */
  IF ~~ THEN REPLY #5674 /* ~Прошу прощения, уважаемый, э-э... цыпленок. Что за метаморфоза с тобой приключилась?~ */ GOTO 10
  IF ~~ THEN REPLY #5675 /* ~Нет, я отказываюсь продолжать этот разговор. Если кто узнает, что я тут с цыплятами разговариваю, я стану посмешищем во Вратах Балдура. Прошу прощения.~ */ GOTO 9
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #5676 /* ~Можно я сначала спрошу? Что было с тобой раньше, и кому ты перешел дорогу? *хихикает*~ */ GOTO 6
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #5681 /* ~Можно я сначала спрошу? Что было с тобой раньше, и кому ты перешел дорогу? *хихикает*~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.3
  SAY #5672 /* ~Благодарю. Да *кудахчет*, именно это мне *кудахчет* сейчас и нужно. Тебе смешно, а я, *кудахчет* похоже, скоро научусь сносить яйца.~ */
  IF ~~ THEN REPLY #5682 /* ~Прошу прощения, уважаемый, э-э... цыпленок. Что за метаморфоза с тобой приключилась?~ */ GOTO 10
  IF ~~ THEN REPLY #5684 /* ~Нет, я отказываюсь продолжать этот разговор. Если кто узнает, что я тут с цыплятами разговариваю, я стану посмешищем во Вратах Балдура. Прошу прощения.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #5673 /* ~Я очень надеюсь, что ты *кудахчет* просто шутишь со мной. Я действительно не «просто говорящий цыпленок», и мне нужна твоя *кудахчет* помощь.~ */
  IF ~~ THEN REPLY #5683 /* ~Прошу прощения, уважаемый, э-э... цыпленок. Что за метаморфоза с тобой приключилась?~ */ GOTO 10
  IF ~~ THEN REPLY #5685 /* ~Нет, я отказываюсь продолжать этот разговор. Если кто узнает, что я тут с цыплятами разговариваю, я стану посмешищем во Вратах Балдура. Прошу прощения.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.2 4.1 5.1
  SAY #5677 /* ~*вздыхает* Пожалуй, я пойду *кудахчет* найду другого волка. Спасибо за твою *кудахчет* «заботу».~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 23 8 29 27 15 even though they appear after this state */
~  Global("TalkedToChicken","GLOBAL",1)
Global("TransformedChicken","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #5678 /* ~Снова ты? Собираешься опять смеяться над моим *кудахчет* затруднительным положением? Справлюсь *кудахчет* и без твоей, так называемой *кудахчет* помощи.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 29 27 15 even though they appear after this state */
~  Global("TalkedToChicken","GLOBAL",1)
Global("TransformedChicken","GLOBAL",0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
Global("LeftChicken","GLOBAL",0)
~ THEN BEGIN 8 // from:
  SAY #5679 /* ~Ну и что теперь, *кудахчет* мне интересно? Опять собираешься *кудахчет* поиздеваться надо мной *кудахчет*, или я могу рассчитывать хоть на каплю сострадания?~ */
  IF ~~ THEN REPLY #5686 /* ~Прошу прощения, уважаемый, э-э... цыпленок. Что за метаморфоза с тобой приключилась?~ */ GOTO 10
  IF ~~ THEN REPLY #5687 /* ~Боюсь, твое положение не менее забавно, чем оно было до этого. Ничем не могу помочь.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 3.1 8.1 10.1 14.1 15.2
  SAY #5680 /* ~Тогда *кудахчет* своей дорогой! Забудь вообще *кудахчет* про меня! Подожду, пока какой-нибудь другой «добрый» *кудахчет* волк предложит свою помощь!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.0 4.0 5.0 8.0
  SAY #5688 /* ~Хвала *кудахчет* Матери Всей Магии, может, хоть теперь кончится этот *кудахчет* кошмар. Я Меликамп из Берегоста, *кудахчет* маг-адепт мистических искусств. Одно... неверно прочитанное... заклинание породило *кудахчет* мое затруднительное положение. Уже больше месяца прошло, *кудахчет* как я прочитал это заклинание превращения, и теперь я просто не могу вернуться в нормальное *кудахчет* состояние!~ */
  IF ~  OR(5)
Class([PC],MAGE_ALL)
Class([PC],BARD_ALL)
Class([PC],CLERIC_ALL)
Class([PC],DRUID_ALL)
Kit([PC],INQUISITOR)
~ THEN REPLY #5689 /* ~У меня весьма поверхностные познания в магии, но разве нельзя развеять это, хм... неправильное состояние?~ */ GOTO 11
  IF ~~ THEN REPLY #5691 /* ~Это наверняка божественная кара! Я в такие дела не вмешиваюсь!~ */ GOTO 9
  IF ~~ THEN REPLY #5695 /* ~А есть ли кто-нибудь, кто способен помочь тебе? Боюсь, мои магические способности весьма незначительны.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #5690 /* ~Можно, но не уме..., э-э... в смысле, я израсходовал все запомненные ранее заклинания, *кудахчет* и теперь не могу... обратиться к своей книге заклинаний. А ты *кудахчет* можешь прочитать такое заклинание?~ */
  IF ~~ THEN REPLY #5692 /* ~Возможно... но какова будет моя награда? Похоже, такое заклинание обойдется тебе очень дорого, особенно в данной ситуации.~ */ GOTO 12
  IF ~  OR(4)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
PartyHasItem("scrl1e")
OR(5)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
Class([PC],MAGE_ALL)
Class([PC],BARD_ALL)
~ THEN REPLY #5693 /* ~Конечно, я быстро верну тебя в прежнее состояние. Не двигайся, пока я читаю заклинание.~ */ DO ~SetGlobal("DispelChicken","AR3700",1)
ApplySpellRES("melicamp",Myself)
~ EXIT
  IF ~~ THEN REPLY #5694 /* ~Сейчас я не могу прочитать такое заклинание. Можно ли помочь тебе как-нибудь еще?~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #5696 /* ~НАГРАДА?! Прошу прощения, *кудахчет* но я, кажется, оставил кошелек в другой мантии! *вздыхает* Освободи меня, и я отдам тебе *кудахчет* то золото, что у меня есть. Его немного, *кудахчет* но оно будет твоим.~ */
  IF ~  OR(4)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
PartyHasItem("scrl1e")
OR(5)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
Class([PC],MAGE_ALL)
Class([PC],BARD_ALL)
~ THEN REPLY #5697 /* ~Тогда я быстро верну тебя в прежнее состояние. Не двигайся, пока я читаю заклинание.~ */ DO ~SetGlobal("DispelChicken","AR3700",1)
ApplySpellRES("melicamp",Myself)
~ EXIT
  IF ~~ THEN REPLY #5698 /* ~Теперь, когда понятно, что деньги у тебя есть, я признаюсь, что у меня нет в распоряжении такого заклинания. Я могу помочь тебе еще каким-нибудь способом, за ту же награду, разумеется.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 10.2 11.2 12.1 29.1
  SAY #5699 /* ~Пропади всё пропадом! Ладно, больше ничего не остается, *кудахчет* кроме самого ненавистного для меня варианта. К западу от *кудахчет* Берегоста есть башня, в которой живет маг Талантир. Я его ученик и я уверен, что он *кудахчет* поможет мне.~ */
  IF ~~ THEN REPLY #5700 /* ~Тогда пойдем к его жилищу. Я буду тебя сопровождать.~ */ GOTO 16
  IF ~~ THEN REPLY #5701 /* ~Кажется, ты сомневаешься, что учитель захочет помочь тебе.~ */ GOTO 14
  IF ~~ THEN REPLY #5702 /* ~Это слишком далеко. Тебе придется добираться туда самостоятельно.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.1 15.1
  SAY #5703 /* ~Ох, не обращай внимания... *кудахчет* ПРАВДА! Ну, часто отношения между *кудахчет* мастером и учеником бывают несколько... напряженными. Он поможет. Я уверен.~ */
  IF ~~ THEN REPLY #5704 /* ~Тогда пойдем к его жилищу. Я буду тебя сопровождать.~ */ GOTO 16
  IF ~~ THEN REPLY #5705 /* ~В любом случае, это слишком далеко. Тебе придется добираться туда самостоятельно.~ */ GOTO 9
END

IF WEIGHT #0 ~  Global("DispelChicken","AR3700",2)
~ THEN BEGIN 15 // from:
  SAY #5706 /* ~Не *кудахчет* сработало! Проклятье, твои умения ничуть не лучше, чем мо... Э-э... в смысле, боюсь, *кудахчет* у тебя нет средств, чтобы освободить меня от этого зачарования. Теперь мой единственный выход, *кудахчет* это найти своего учителя. Ты отнесешь меня *кудахчет* к башне возле Берегоста? Там живет Талантир. Он, скорее всего, помо... Э-э... он должен знать, что делать с *кудахчет* этим.~ */
  IF ~~ THEN REPLY #5707 /* ~Тогда пойдем к его жилищу. Я буду тебя сопровождать.~ */ GOTO 16
  IF ~~ THEN REPLY #5708 /* ~Кажется, ты сомневаешься, что учитель захочет помочь тебе.~ */ GOTO 14
  IF ~~ THEN REPLY #5709 /* ~Это слишком далеко. Тебе придется добираться туда самостоятельно.~ */ GOTO 9
END

IF ~~ THEN BEGIN 16 // from: 13.0 14.0 15.0
  SAY #5710 /* ~Спасибо! Это прямо к западу от Берегоста. Талантир живет там в большом особняке. Я посижу у тебя в багаже, пока мы не прибудем на место.~ */
  IF ~~ THEN DO ~SetGlobal("DispelChicken","AR3700",0)
GiveItemCreate("MISC49",LastTalkedToBy(Myself),0,0,0)
EraseJournalEntry(27211)
DestroySelf()
~ UNSOLVED_JOURNAL #27256 /* ~Цыпленок Меликамп
Мне повстречался неудачливый волшебник, превративший себя в цыпленка. Мне нужно отнести его к Талантиру, который живет к западу от Берегоста.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 23 29 27 even though they appear after this state */
~  Global("TalkThalan","LOCALS",1)
~ THEN BEGIN 17 // from:
  SAY #6179 /* ~Да, мастер Талантир, это *кудахчет* я.~ */
  IF ~~ THEN DO ~SetGlobal("TalkThalan","LOCALS",2)
~ EXTERN ~THALAN~ 16
END

IF ~~ THEN BEGIN 18 // from:
  SAY #6184 /* ~Вы говорили так много, а показывали так мало! Я всего лишь хотел *кудахчет* получить малую часть той силы, которая есть у вас!~ */
  IF ~~ THEN EXTERN ~THALAN~ 18
END

IF ~~ THEN BEGIN 19 // from:
  SAY #6186 /* ~С тех пор я многому научился... и я *кудахчет* «позаимствовал» у вас кое-что, чтобы ускорить этот процесс.~ */
  IF ~~ THEN EXTERN ~THALAN~ 19
END

IF ~~ THEN BEGIN 20 // from:
  SAY #6188 /* ~Ничего слишком ценного, клянусь! Только некоторые *кудахчет* компоненты, несколько свитков, потрепанную пару наручей, незаполненную книгу заклинаний, какой-то пергамент...~ */
  IF ~~ THEN EXTERN ~THALAN~ 20
END

IF ~~ THEN BEGIN 21 // from:
  SAY #6512 /* ~Признаю, я обокрал вас, но вы не можете оставить меня в таком виде! Пожалуйста, мастер Талантир, пожалуйста... *кудахчет*~ */
  IF ~~ THEN EXTERN ~THALAN~ 21
END

IF ~~ THEN BEGIN 22 // from:
  SAY #6526 /* ~Реинкарнировать?! Но разве для этого заклинания не требуется, *кудахчет* чтобы объект был мертв?~ */
  IF ~~ THEN EXTERN ~THALAN~ 25
END

IF WEIGHT #6 /* Triggers after states #: 29 27 even though they appear after this state */
~  Global("TransformedChicken","GLOBAL",1)
~ THEN BEGIN 23 // from:
  SAY #6531 /* ~У меня есть руки! Руки и ноги и... и... О, спасибо, мастер Талантир, спасибо!~ */
  IF ~~ THEN DO ~SetGlobal("TransformedChicken","GLOBAL",2)
~ EXTERN ~THALAN~ 29
END

IF ~~ THEN BEGIN 24 // from:
  SAY #6533 /* ~Я... я думаю, да.~ */
  IF ~~ THEN EXTERN ~THALAN~ 31
END

IF ~~ THEN BEGIN 25 // from:
  SAY #8782 /* ~Да, мастер Талантир.~ */
  IF ~~ THEN EXTERN ~THALAN~ 32
END

IF WEIGHT #9 /* Triggers after states #: 29 27 even though they appear after this state */
~  True()
~ THEN BEGIN 26 // from:
  SAY #8955 /* ~Мне предстоит еще многому научиться, но у меня, по крайней мере, будет такая возможность.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
Global("TransformedChicken","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #8956 /* ~Мастер Талантир стал очень любезен после того инцидента. Спасибо тебе за это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #8957 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("DispelChicken","AR3700",1)
~ THEN BEGIN 29 // from:
  SAY #32879 /* ~Пожалуйста. Развей эту *кудахчет* магию!~ */
  IF ~  OR(4)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
PartyHasItem("scrl1e")
OR(5)
HaveSpellParty(WIZARD_TRUE_DISPEL_MAGIC)
HaveSpellParty(CLERIC_DISPEL_MAGIC)
HaveSpellParty(INQUIS_DISPEL_MAGIC)
Class([PC],MAGE_ALL)
Class([PC],BARD_ALL)
~ THEN REPLY #5693 /* ~Конечно, я быстро верну тебя в прежнее состояние. Не двигайся, пока я читаю заклинание.~ */ EXIT
  IF ~~ THEN REPLY #32880 /* ~Разве больше ничего нельзя сделать?~ */ GOTO 13
END
