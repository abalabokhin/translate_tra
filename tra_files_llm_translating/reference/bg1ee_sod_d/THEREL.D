// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : THEREL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~THEREL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #21471 /* ~Приветствую тебя, искате<SONDAUGHTER> приключений. Прости, что не смогу сегодня перекинуться с тобой парой приятных слов. Дело в том, что в моей семье произошла утрата.~ */
  IF ~~ THEN REPLY #21484 /* ~Не волнуйся, добрая женщина. Я могу чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #21487 /* ~Понимаю. В таком случае, не буду больше беспокоить.~ */ GOTO 4
  IF ~~ THEN REPLY #21490 /* ~Меня не волнуют твои мелкие невзгоды. Мне нужны ответы на некоторые вопросы.~ */ GOTO 5
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 1 // from:
  SAY #21472 /* ~Прошу прощения за свой мрачный вид, <LADYLORD>. В моей семье произошла утрата. И я всё еще скорблю об этом.~ */
  IF ~~ THEN REPLY #21485 /* ~Не волнуйся, добрая женщина. Я могу чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #21488 /* ~Понимаю. В таком случае, не буду больше беспокоить.~ */ GOTO 4
  IF ~~ THEN REPLY #21491 /* ~Меня не волнуют твои мелкие невзгоды. Мне нужны ответы на некоторые вопросы.~ */ GOTO 5
END

IF WEIGHT #2 ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #21473 /* ~Пожалуйста, оставь меня в покое. Я в трауре.~ */
  IF ~~ THEN REPLY #21486 /* ~Не волнуйся, добрая женщина. Я могу чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #21489 /* ~Понимаю. В таком случае, не буду больше беспокоить.~ */ GOTO 4
  IF ~~ THEN REPLY #21492 /* ~Меня не волнуют твои мелкие невзгоды. Мне нужны ответы на некоторые вопросы.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0 2.0 17.0
  SAY #21474 /* ~Нет, если только не захочешь найти моего блудного сына.~ */
  IF ~~ THEN REPLY #21493 /* ~Расскажи свою историю, возможно, я сумею помочь.~ */ GOTO 6
  IF ~~ THEN REPLY #21494 /* ~Как пожелаешь. Всего хорошего.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.1 1.1 2.1 3.1 17.1
  SAY #21475 /* ~Пусть твое пребывание в Бороде Улгота будет приятнее, чем мое.~ */
  IF ~~ THEN DO ~SetGlobal("TherTalk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.2 2.2 7.2 17.2
  SAY #21476 /* ~Я не сделала ничего, чтобы заслужить такое недоброе отношение. Оставь меня наедине с моим горем.~ */
  IF ~~ THEN DO ~SetGlobal("TherTalk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #21477 /* ~У меня есть, или, может быть, я должна говорить «был» сын по имени Далтон. Он связался с группой искателей приключений из Вотердипа. Далтон всегда был одержим мыслью стать героем. Увы, на это ему не хватало ни мозгов, ни способностей. Такова участь матери, наблюдать, как ее дети совершают идиотские поступки, невзирая на все ее предупреждения и замечания.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #21478 /* ~Мой бедный мальчик дошел до крайности в своих идиотских поступках. Он и его тупоголовые товарищи решили проникнуть в глубины Башни Дурлага. Они купили у этого жулика, Галкена, какой-то охранный камень и приготовились уходить. Я рыдала, умоляя Далтона остаться, но он не послушался. Они ушли и не вернулись. Боюсь, их погубили ловушки этого безумного дворфа. Вот и вся история, печальная, но правдивая.~ */
  IF ~~ THEN REPLY #21495 /* ~Мне хотелось бы помочь, но сейчас у меня есть другие дела.~ */ GOTO 8
  IF ~~ THEN REPLY #21496 /* ~Успокойся, женщина. Я найду твоего сына, если он еще жив.~ */ GOTO 9
  IF ~~ THEN REPLY #21497 /* ~Он сам заслужил такую участь. Хватит рыдать понапрасну.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #21479 /* ~Что ж, ладно. Прошу прощения.~ */
  IF ~~ THEN DO ~SetGlobal("TherTalk","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #21480 /* ~Большое тебе спасибо, незнаком<MALEFEMALE>. Такая доброта — просто что-то неслыханное в этой суровой жизни. Я буду ожидать возвращения Далтона, затаив дыхание.~ */
  IF ~~ THEN DO ~SetGlobal("Therella","GLOBAL",1)
~ UNSOLVED_JOURNAL #27481 /* ~Пропавший сын Тереллы
В Бороде Улгота женщина по имени Терелла попросила меня найти ее сына, который отправился в Башню Дурлага. Парня зовут Далтон.~ */ EXIT
  IF ~  GlobalGT("Therella","GLOBAL",1)
~ THEN JOURNAL #27481 /* ~Пропавший сын Тереллы
В Бороде Улгота женщина по имени Терелла попросила меня найти ее сына, который отправился в Башню Дурлага. Парня зовут Далтон.~ */ EXIT
END

IF WEIGHT #3 ~  Global("Therella","GLOBAL",2)
!Dead("Dalton")
~ THEN BEGIN 10 // from:
  SAY #21481 /* ~Спасибо за спасение Далтона. Он вернулся сюда буквально за несколько дней до тебя. Рассказывал невероятные истории о демонах-рыцарях! Что ж, я была рада увидеть своего сына, хоть и ненадолго. Вот кое-что из моих сбережений в качестве компенсации за потраченное тобой время.~ */
  IF ~~ THEN DO ~GiveGoldForce(300)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #21482 /* ~Впрочем, похоже, твоя помощь была напрасной. Далтон снова отправился на поиски приключений. Глупый, глупый ребенок.~ */
  IF ~~ THEN DO ~SetGlobal("Therella","GLOBAL",9)
EraseJournalEntry(27481)
EraseJournalEntry(23508)
EraseJournalEntry(23509)
EraseJournalEntry(26867)
~ SOLVED_JOURNAL #27483 /* ~Пропавший сын Тереллы
Терелла была вне себя от счастья, вновь увидеть своего сына, и даже наградила меня.~ */ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 13 18 17 14 even though they appear after this state */
~  Global("Therella","GLOBAL",9)
~ THEN BEGIN 12 // from:
  SAY #21483 /* ~Я должна вернуться к своим тревожным мыслям. Прошу меня извинить.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 18 17 14 even though they appear after this state */
~  Global("Therella","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #22025 /* ~Пожалуйста, не бросай поиски моего бедного сына. Не знаю, сколько я еще смогу выносить разлуку с ним.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  Dead("Dalton")
~ THEN BEGIN 14 // from:
  SAY #22027 /* ~Еще не удалось найти Далтона? Я так волнуюсь за моего мальчика.~ */
  IF ~~ THEN REPLY #22028 /* ~Нет, он мертв. Маленький плакса допрыгался.~ */ GOTO 15
  IF ~~ THEN REPLY #22029 /* ~Мне очень жаль, Терелла, ничего нельзя было сделать. Твой сын мертв.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #22031 /* ~Ты... ты... ЧУДОВИЩЕ!~ */
  IF ~~ THEN DO ~EraseJournalEntry(27481)
EraseJournalEntry(23508)
EraseJournalEntry(23509)
EraseJournalEntry(26867)
EscapeArea()
~ SOLVED_JOURNAL #27484 /* ~Пропавший сын Тереллы
Как и следовало ожидать, Терелла была крайне подавлена, услышав о смерти своего сына.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #22033 /* ~Мой сын мертв. Но... я не могу поверить... Это несправедливо. Почему судьба так жестока?~ */
  IF ~~ THEN DO ~EraseJournalEntry(27481)
EraseJournalEntry(23508)
EraseJournalEntry(23509)
EraseJournalEntry(26867)
EscapeArea()
~ SOLVED_JOURNAL #27484 /* ~Пропавший сын Тереллы
Как и следовало ожидать, Терелла была крайне подавлена, услышав о смерти своего сына.~ */ EXIT
END

IF WEIGHT #5 ~  Global("TherTalk","GLOBAL",1)
Global("Therella","GLOBAL",0)
~ THEN BEGIN 17 // from:
  SAY #22201 /* ~Прости, что не смогу сегодня перекинуться с тобой парой приятных слов. Дело в том, что в моей семье произошла утрата.~ */
  IF ~~ THEN REPLY #22202 /* ~Не волнуйся, добрая женщина. Я могу чем-нибудь помочь?~ */ GOTO 3
  IF ~~ THEN REPLY #22203 /* ~Понимаю. В таком случае, не буду больше беспокоить.~ */ GOTO 4
  IF ~~ THEN REPLY #22204 /* ~Меня не волнуют твои мелкие невзгоды. Мне нужны ответы на некоторые вопросы.~ */ GOTO 5
END

IF WEIGHT #6 ~  Global("TherTalk","GLOBAL",0)
Global("Therella","GLOBAL",0)
Global("Daltan","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #22744 /* ~Мой сын убежал на поиски каких-то дурацких приключений. Извини, но я слишком обеспокоена, чтобы разговаривать.~ */
  IF ~~ THEN EXIT
END
