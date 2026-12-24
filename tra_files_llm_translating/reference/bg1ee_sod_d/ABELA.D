// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ABELA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ABELA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #2682 /* ~Суждено или нет... Я здесь надолго не задержусь.~ [ABELA01] */
  IF ~~ THEN EXTERN ~RAGEFA~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2683 /* ~Посмотри на меня, Рагефаст. Моя красота увядает на глазах.~ */
  IF ~~ THEN EXTERN ~RAGEFA~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #2684 /* ~Звучит лестно, но ведь ты ослеплен страстью. Узри же, что со мной происходит. Я не старюсь, но мой дух увядает в этом ужасном месте. И твой тоже, из-за твоего помешательства на мне.~ */
  IF ~~ THEN EXTERN ~RAGEFA~ 10
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2685 /* ~На моей поляне, под луной и звездами. Там было прекрасно, но я не могу оставаться с тобой здесь. Я не человек, и это место — не мой дом.~ */
  IF ~~ THEN EXTERN ~RAGEFA~ 11
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2686 /* ~Я не безупречна, но моя природа — пробуждать в мужчинах страсть. Опасность заключается в том, кто я есть. Что же касается тебя, благодарность за мое спасение безгранична! Пожалуйста, возьми этот локон моих волос на память обо мне. Думаю, на ближайшее время я по горло сыта мужской компанией. Прощай.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
GiveItemCreate("MISC51",LastTalkedToBy,0,0,0)
AddexperienceParty(2000)
EraseJournalEntry(26806)
EraseJournalEntry(26808)
EraseJournalEntry(26809)
SetGlobal("AbelaNotExists","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)
~ SOLVED_JOURNAL #26807 /* ~Плененная нимфа
Нимфа Абела наконец-то освобождена.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  Global("RagefastDead","GLOBAL",0)
Dead("Ragefast")
~ THEN BEGIN 5 // from:
  SAY #2687 /* ~Мой бедный Рагефаст... Как и большинство мужчин, он не сумел разобраться в чувствах, которые мы пробуждаем. И что теперь? Мысль о свободе греет мне душу, но я знаю, что многие часто делают добрые дела не из хороших побуждений. Как ты собираешься со мной поступить?~ */
  IF ~~ THEN REPLY #2688 /* ~Я освобождаю тебя, и никто больше не посадит тебя в клетку снова.~ */ GOTO 6
  IF ~  Global("HelpRamazith","GLOBAL",1)
!Dead("Ramazith")
~ THEN REPLY #2689 /* ~Меня связывает обещание, и мне придется выполнить его, независимо от своих чувств. Мне нужно доставить тебя Рамазиту, но не думаю, что он будет обращаться с тобой хуже, чем Рагефаст.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0 8.1
  SAY #2690 /* ~Как будет приятно снова почувствовать траву под ногами. Если снимешь с меня этот ограничивающий ошейник, я вновь обрету свои утраченные таланты. Я думала, что это простое украшение, когда он дал его мне. Пожалуйста, ты поможешь мне?~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #2691 /* ~Моя благодарность безгранична! Пожалуйста, возьми этот плащ, сделанный из моих волос на память обо мне. Думаю, на ближайшее время я по горло сыта мужской компанией. Прощай.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
GiveItem("CLCK07",LastTalkedToBy)
AddexperienceParty(2000)
EraseJournalEntry(26806)
EraseJournalEntry(26808)
EraseJournalEntry(26809)
SetGlobal("AbelaNotExists","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)
~ SOLVED_JOURNAL #26807 /* ~Плененная нимфа
Нимфа Абела наконец-то освобождена.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #2692 /* ~Рамазит?! Рагефаст до смерти боялся, что я попаду в его лапы. Он не говорил почему, но это очень беспокоит меня. Умоляю тебя, не делай этого!~ */
  IF ~~ THEN REPLY #2693 /* ~Это всего лишь слова. Рамазит получит тебя, как мы с ним и договаривались.~ */ UNSOLVED_JOURNAL #26806 /* ~Плененная нимфа
Рагефаст считает, что Рамазит готовит какие-то коварные планы относительно нимфы Абелы.~ */ GOTO 9
  IF ~~ THEN REPLY #2731 /* ~Я не верю ни одному из участников этой истории. Я освобождаю тебя, и никто больше не посадит тебя в клетку снова.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #2694 /* ~Боюсь, мне суждено умереть в этом гадком городе. Тащи меня куда хочешь, мне всё равно.~ */
  IF ~~ THEN DO ~GiveItemCreate("MISC68",LastTalkedToBy,0,0,0)
DestroySelf()
~ EXIT
END

IF WEIGHT #0 ~  Global("HelpRamazith","GLOBAL",2)
~ THEN BEGIN 10 // from:
  SAY #2695 /* ~И что теперь, мне опять быть пленницей здесь? Я умру среди всего этого омерзения!~ */
  IF ~~ THEN EXTERN ~RAMAZI~ 14
END

IF WEIGHT #2 ~  Dead("Ramazith")
Global("HelpRamazith","GLOBAL",3)
~ THEN BEGIN 11 // from:
  SAY #2696 /* ~Ну что, у тебя есть еще знакомые безумные друзья, которым ты собираешься меня передать, или мне проще убить себя сейчас, чтобы больше не тратить зря ничье время?~ */
  IF ~~ THEN REPLY #2697 /* ~Мои искренние извинения! Знай я его план раньше, ты бы уже давно была на свободе!~ */ GOTO 13
  IF ~~ THEN REPLY #2698 /* ~Похоже, Рамазит придумал отличную идею! Наверняка за твое тело я смогу получить кучу денег, о которых он говорил! Пришло время умирать!~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #2699 /* ~Да ты просто чудовище!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
ReputationInc(-5)
SetGlobal("AbelaNotExists","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)
EraseJournalEntry(26806)
EraseJournalEntry(26808)
EraseJournalEntry(26809)
~ SOLVED_JOURNAL #26810 /* ~Плененная нимфа
Я рассчитывал получить немного больше выгоды от порабощенной нимфы, но, видимо, не судьба.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #2700 /* ~Не надо мне твоих сожалений, просто сними с меня этот ограничивающий ошейник. Теперь я больше ни от кого не буду принимать ни помощи, ни подачек, это уж точно!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
EraseJournalEntry(26806)
EraseJournalEntry(26808)
EraseJournalEntry(26809)
SetGlobal("AbelaNotExists","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)
~ SOLVED_JOURNAL #26807 /* ~Плененная нимфа
Нимфа Абела наконец-то освобождена.~ */ EXIT
END
