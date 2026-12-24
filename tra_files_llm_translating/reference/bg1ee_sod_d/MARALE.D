// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MARALE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MARALE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 12 13 even though they appear after this state */
~  Global("Kaishas1","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21594 /* ~Чужезем<MALEFEMALE>! Как такое возможно? Тебе обязательно надо поговорить с Кайшас.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 12 13 even though they appear after this state */
~  Global("MaraQuest","GLOBAL",0)
Global("Kaishas1","GLOBAL",1)
Global("MaraTalk","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #21595 /* ~Приветствую тебя, <SIRMAAM>. Меня зовут Марали. Слышала, ты собираешься сразиться с волкоподобными тварями на старом корабле. Это правда?~ */
  IF ~~ THEN REPLY #21596 /* ~Да, я выслежу их и уничтожу.~ */ DO ~SetGlobal("MaraTalk","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21597 /* ~Не понимаю, о чём ты говоришь. Оставь меня в покое.~ */ DO ~SetGlobal("MaraTalk","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #21598 /* ~Это правда. А тебе какое до этого дело, девка?~ */ DO ~SetGlobal("MaraTalk","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #21599 /* ~Пожалуйста, помоги, чужезем<MALEFEMALE>, мне больше не к кому обратиться.~ */
  IF ~~ THEN REPLY #21600 /* ~Что случилось, девушка?~ */ GOTO 6
  IF ~~ THEN REPLY #21601 /* ~Вот незадача. Я не отличаюсь безрассудным рыцарством, чтобы слушаться приказов любой симпатичной девушки, которая вскружит мне голову.~ */ GOTO 3
  IF ~~ THEN REPLY #21602 /* ~И я тоже ничем не смогу помочь.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1 5.1 6.1
  SAY #21603 /* ~Мой ребенок там совсем один, ты, инозем<MALEFEMALE> с черствым сердцем.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27249 /* ~Ребенок Марали
Одна деревенская женщина, рыдая, поведала о своем пропавшем ребенке, которого по ее словам схватили какие-то существа, обитающие снаружи. Меня это не слишком взволновало, чтобы кинуться на помощь.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 8.2 10.1
  SAY #21604 /* ~Я не хотела показаться грубой. Я просто очень волнуюсь о своем ребенке. Думаю, ты не из тех, кто мог бы помочь мне.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27249 /* ~Ребенок Марали
Одна деревенская женщина, рыдая, поведала о своем пропавшем ребенке, которого по ее словам схватили какие-то существа, обитающие снаружи. Меня это не слишком взволновало, чтобы кинуться на помощь.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 6.2
  SAY #21605 /* ~Ох, какая бессердечность! От твоих прихотей зависит жизнь ребенка.~ */
  IF ~~ THEN REPLY #21607 /* ~Объяснитесь, девушка. Что за ребенок?~ */ GOTO 6
  IF ~~ THEN REPLY #21608 /* ~Мне плевать. Убирайся с глаз моих!~ */ GOTO 3
END

IF WEIGHT #4 /* Triggers after states #: 12 13 even though they appear after this state */
~  Global("MaraTalk","GLOBAL",1)
Global("MaraQuest","GLOBAL",0)
Global("Kaishas1","GLOBAL",1)
~ THEN BEGIN 6 // from: 2.0 5.0
  SAY #21606 /* ~Мой малыш, он попал к ним! Спаси его! Ну пожалуйста!~ */
  IF ~~ THEN REPLY #21609 /* ~Помедленнее, мисс, я внимательно слушаю.~ */ GOTO 7
  IF ~~ THEN REPLY #21610 /* ~Перестань хныкать, девка!~ */ GOTO 3
  IF ~~ THEN REPLY #21611 /* ~Покажи мне несколько золотых, и тогда поговорим.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #21612 /* ~Так тяжело пребывать в неведении. Две луны назад мой муж взял сына на охоту. На них напали эти ужасные волкоподобные твари. Они... они убили моего мужа и похитили ребенка. Кайшас говорит, они забрали его, чтобы съесть, но я знаю, он еще жив.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #21613 /* ~Они не собираются отправляться на его поиски и не дают мне покинуть деревню. Помоги мне!~ */
  IF ~~ THEN REPLY #21614 /* ~Не могу отказать в помощи попавшему в беду ребенку. Если он жив, я найду его.~ */ GOTO 9
  IF ~~ THEN REPLY #21615 /* ~Конечно, я помогу. Как выглядит твой ребенок и где его видели в последний раз?~ */ GOTO 10
  IF ~~ THEN REPLY #21616 /* ~Твой ребенок наверняка уже мертв. Искать его — пустая трата времени. Тебе стоит прислушаться к словам Кайшас.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0
  SAY #21617 /* ~Спасибо тебе, <BROTHERSISTER>! Пожалуйста, верни его мне.~ */
  IF ~~ THEN DO ~SetGlobal("MaraQuest","GLOBAL",1)
EraseJournalEntry(27249)
~ UNSOLVED_JOURNAL #27250 /* ~Ребенок Марали
Жительница деревни острова по имени Марали попросила меня спасти ее ребенка, которого похитили волкоподобные твари.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #21618 /* ~Он чудный маленький мальчик с темными волосами, как у отца. Ему всего три месяца, его имя Пеладан. Они отобрали его у моего мужа в лесах, где-то к северо-востоку от деревни.~ */
  IF ~~ THEN REPLY #21619 /* ~Не бойся, Марали. Никакие трусливые монстры не смогут помешать мне найти твоего ребенка!~ */ GOTO 9
  IF ~~ THEN REPLY #21620 /* ~Ты не сказала, что мне придется выйти за пределы деревни. К сожалению, я не смогу помочь. Я боюсь монстров.~ */ GOTO 4
END

IF WEIGHT #5 /* Triggers after states #: 12 13 even though they appear after this state */
~  Global("MaraQuest","GLOBAL",1)
Global("Kaishas1","GLOBAL",1)
Global("MaraTalk","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #21621 /* ~Пожалуйста, найди Пеладана. Ты моя единственная надежда.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  PartyHasItem("misc96")
~ THEN BEGIN 12 // from:
  SAY #21622 /* ~Мой сын, мой сынок! Я так по тебе скучала! Спасибо, <BROTHERSISTER>. Я навеки в долгу перед тобой.~ */
  IF ~~ THEN DO ~TakePartyItem("misc96")
SetGlobal("MaraDone","GLOBAL",1)
AddexperienceParty(4000)
EraseJournalEntry(27249)
EraseJournalEntry(27250)
EscapeArea()
~ SOLVED_JOURNAL #27251 /* ~Ребенок Марали
Юная Марали получила назад своего ребенка, а у меня появилась здесь еще одна доброжелательница. Надеюсь, впредь они будут более осмотрительны.~ */ EXIT
END

IF WEIGHT #0 ~  Global("MaraDone","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #21623 /* ~За этот героический поступок ты навсегда останешься в моем сердце.~ */
  IF ~~ THEN EXIT
END
