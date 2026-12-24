// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GHORAK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GHORAK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 3 1 even though they appear after this state */
~  Global("HelpGhorak","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #15216 /* ~Я болен! Болен! Отойди в сторону... Я болен! Болен...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("HelpAgnasia","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15217 /* ~Ради твоего же здоровья и здоровья твоих детей, не подходи ближе. Я был проклят смертельной болезнью в наказание за свои грехи... Я болен! Болен! Отойди в сторону...~ */
  IF ~~ THEN REPLY #17177 /* ~Позволь, я излечу тебя от недуга.~ */ GOTO 2
  IF ~~ THEN REPLY #17178 /* ~Мне очень жаль, но я ничего не могу сделать, чтобы помочь тебе.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15221 /* ~Нет, твои зелья и магия не помогут. Единственный способ вылечить эту болезнь, искупить грехи прошлого. В таверне «Три старых бочонка» за картиной ты найдешь череп моего брата, Керефа. Отнеси его Агназии в Зал Леди. Она знает, что с ним делать.~ */
  IF ~~ THEN DO ~SetGlobal("HelpGhorak","GLOBAL",1)
~ UNSOLVED_JOURNAL #27128 /* ~Горак Болезненный
Предложив Гораку Болезненному помощь в излечении, он попросил меня достать череп его брата из тайника за картиной в таверне «Три старых бочонка». Горак хочет, чтобы я отнес череп его брата Керефа жрице Агназии в Зал Леди. Я с нетерпением ожидаю услышать, что она сможет рассказать мне обо всём этом.~ */ EXIT
END

IF WEIGHT #1 ~  Global("HelpAgnasia","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #15222 /* ~Я... я исцелен. После всех этих долгих лет гниения, болезни пришел конец. Слава Тиморе, и да обретет мой брат, наконец, покой. Ты оказывается намного добрее, чем можешь себе представить.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27128)
EraseJournalEntry(27129)
Polymorph(FIGHTER_MALE_HUMAN)
~ SOLVED_JOURNAL #27130 /* ~Горак Исцеленный!
Как это и ожидалось, возвращение черепа Керефа последователям Тиморы сняло с Горака изнурительное проклятие. Наконец-то, оба брата обрели успокоение.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 5 even though they appear after this state */
~  True()
~ THEN BEGIN 4 // from:
  SAY #15223 /* ~Я не болен! Не болен! Подходи ближе насколько хочешь... Я не болен! Не болен!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15224 /* ~У меня нет ничего, кроме моего прошлого, а такого я никому не пожелаю.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
