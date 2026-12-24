// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : WENRIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~WENRIC~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
Global("HelpWenric","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #14922 /* ~Мне не нравится твой внешний вид, <GIRLBOY>. Проваливай.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
Global("HelpWenric","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #14923 /* ~Здесь на фермах и в окрестностях что-то убивает жителей. Зомби или что-то типа этого. Я пойму, если тебе не хватит духу взяться за эту задачу, но между нами говоря, я не представляю, кто еще сможет это сделать... Мы тут все уже неделю как без сна. Насчитали штук двадцать зомби или около того, так что ты тоже считай, когда будешь их убивать, если, конечно, возьмешься за это. Как всех прикончишь, возвращайся сюда, и я заплачу тебе 150 золотых, которые мы собрали.~ */
  IF ~~ THEN DO ~SetGlobal("HelpWenric","GLOBAL",1)
~ UNSOLVED_JOURNAL #27511 /* ~Нашествие зомби
Зомби своими нападениями терроризируют нескольких поселенцев, которые, на свою беду, владеют землями возле реки. Старый фермер по имени Венрик насчитал двадцать зомби и готов заплатить мне впечатляющую сумму в 150 золотых, если я уничтожу их всех до единого.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~  Global("ZombiesDead","GLOBAL",20)
~ THEN BEGIN 2 // from:
  SAY #14925 /* ~Спасибо, это было очень благородно с твоей стороны. Наконец-то мы сможем выспаться. Вот обещанные 150 золотых. Будь у нас больше, мы дали бы тебе еще.~ */
  IF ~~ THEN DO ~AddexperienceParty(800)
GivePartyGold(150)
IncrementGlobal("ZombiesDead","GLOBAL",1)
EraseJournalEntry(27511)
~ SOLVED_JOURNAL #27512 /* ~Нашествие зомби
Как-то маловато за уничтожение 20 зомби всего 150 золотых. Пожалуй, надо было поторговаться.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  GlobalLT("ZombiesDead","GLOBAL",20)
~ THEN BEGIN 3 // from:
  SAY #14926 /* ~Я же говорил, считай зомби, когда убиваешь. Там еще осталось несколько.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  False()
~ THEN BEGIN 4 // from:
  SAY #14928 /* ~Получается, тут есть еще какое-то зло кроме зомби, так что ли?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  True()
~ THEN BEGIN 5 // from:
  SAY #14929 /* ~Спасибо за избавление от этих зомби и прочей дряни. Мы все очень ценим это.~ */
  IF ~~ THEN EXIT
END
