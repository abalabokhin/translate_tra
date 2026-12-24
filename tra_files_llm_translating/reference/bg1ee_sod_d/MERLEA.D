// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERLEA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERLEA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #7687 /* ~Вы с Алдетом давние друзья, не так ли? Знаешь, на твоем месте я бы соблюдал осторожность, находясь здесь.~ */
  IF ~~ THEN REPLY #7694 /* ~Хорошо, без проблем.~ */ EXIT
  IF ~~ THEN REPLY #7695 /* ~Есть ли для этого причина?~ */ GOTO 1
  IF ~~ THEN REPLY #7696 /* ~Надеюсь, это была не угроза.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #7688 /* ~Ирлентри и Зорл в последнее время ведут себя странно. Не знаю, что с ними происходит, но они оба на самих себя не похожи.~ */
  IF ~~ THEN REPLY #7697 /* ~По правде говоря, Алдет нанял меня, чтобы следить за его партнерами. Тебе известно что-нибудь, что могло бы мне помочь?~ */ GOTO 2
  IF ~~ THEN REPLY #7698 /* ~Благодарю за информацию.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #7689 /* ~Если ты обыщешь кабинет Зорла на втором этаже, возможно, найдешь там что-нибудь.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26826 /* ~Расследование в главном здании Лиги Торговцев
Согласно совету одного из торговцев, мне следует осмотреть кабинет Зорла на втором этаже.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7690 /* ~Не коверкай смысл моих слов, я не угрожал тебе. А теперь, пожалуйста, оставь меня в покое.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 5 6 even though they appear after this state */
~  True()
~ THEN BEGIN 4 // from:
  SAY #7691 /* ~Пожалуйста, не беспокой меня, мне нужно о многом поразмыслить.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 5 // from:
  SAY #7693 /* ~Могу я чем-нибудь помочь? Ах, да, ты <GIRLBOY> Алдета. Хотелось бы мне узнать тебя получше, но я ужасно занят.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7699 /* ~В последнее время происходит что-то ненормальное. Зорл и Ирлентри, двое из совладельцев, стали вести себя очень странно во всём, что касается торговых вопросов. Если они будут продолжать в том же духе, наша компания разорится уже через месяц.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9162 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
