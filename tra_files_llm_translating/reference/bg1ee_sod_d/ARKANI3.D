// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ARKANI3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ARKANI3~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10794 /* ~Во имя богов... эта тварь была молодым Дреппином! Что происходит, <CHARNAME>?! Оуб попросил нас разыскать тебя здесь... но это гораздо хуже, чем любая из его самых страшных иллюзий!~ */
  IF ~  ReputationGT(Player1,7)
~ THEN REPLY #10795 /* ~Это долгая история, Арканис. Пожалуйста, ты должен помочь мне выбраться отсюда, и как можно быстрее. Я могу доверять тебе?~ */ GOTO 1
  IF ~  ReputationGT(Player1,7)
~ THEN REPLY #10796 /* ~Эта тварь была доппельгангером, как и ты... Но из уважения к тому лицу, что ты носишь, перевертыш, я, может быть, сохраню тебе жизнь. Беги отсюда, ведь я могу и передумать!~ */ GOTO 2
  IF ~  ReputationLT(Player1,8)
~ THEN REPLY #10797 /* ~Эта тварь была доппельгангером, как и ты... Но из уважения к тому лицу, что ты носишь, перевертыш, я, может быть, сохраню тебе жизнь. Беги отсюда, ведь я могу и передумать!~ */ GOTO 3
  IF ~  ReputationLT(Player1,8)
~ THEN REPLY #10802 /* ~Это долгая история, Арканис, и у меня нет времени рассказывать ее. Уходи, пока тебя не постигла судьба Дреппина!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10798 /* ~Да, дитя, ты можешь доверять мне, и Дедеру тоже. Я не знаю, чем мы можем помочь тебе, за исключением двух пар сильных рук и зорким глазом на иллюзии... Мы проводим тебя до выхода из этих склепов, но не дальше, нам нужно сообщить об ужасах, что оскверняют это место.~ */
  IF ~~ THEN DO ~ChangeAIScript("follow",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3
  SAY #10799 /* ~Как скажешь, так и будет, старина. Пойдем, Дедер... так велит <CHARNAME>.~ */
  IF ~~ THEN DO ~ChangeAIScript("follow",DEFAULT)
ActionOverride("DEDER",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10800 /* ~Они были правы насчет тебя, <CHARNAME>. Ты настоящее чудовище... Не знаю, какие силы преследуют тебя в этих глубинах, но двое только что присоединились к их числу! Вперед, Дедер... ради доброго имени Гориона.~ */
  IF ~~ THEN DO ~ChangeAIScript("follow",DEFAULT)
ActionOverride("DEDER",Enemy())
Enemy()
~ EXIT
END
