// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ULF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ULF~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22059 /* ~Стой на месте, обывате<SONDAUGHTER>. Какое у тебя дело к Лиге Торговцев?~ */
  IF ~~ THEN REPLY #22070 /* ~Я ищу способ уплыть на запад на одном из судов Лиги Торговцев и хочу изучить список предполагаемых портов захода. Я могу это сделать?~ */ GOTO 1
  IF ~  ReactionGT(LastTalkedToBy,9)
~ THEN REPLY #22071 /* ~Мое дело, работяга, это мое дело. Не сомневаюсь, если бы тебе полагалось знать, начальство бы уведомило тебя. А теперь, пожалуйста, дай пройти, пока скандала не вышло.~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,10)
~ THEN REPLY #22073 /* ~Мое дело, работяга, это мое дело. Не сомневаюсь, если бы тебе полагалось знать, начальство бы уведомило тебя. А теперь, пожалуйста, дай пройти, пока скандала не вышло.~ */ GOTO 5
  IF ~~ THEN REPLY #22074 /* ~Я здесь, чтобы выплатить долги Лиге Торговцев.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22060 /* ~Не трать попусту свое время. В плавании через Бесследное Море нет портов захода, кроме суровых островов Муншае. Парни! У нас злоумышленн<MANWOMAN>, хватайте <HISHER>!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #22061 /* ~Что ты об этом знаешь?! Не важно, это знание умрет вместе с тобой. Стража! К нам тут кое-кто вломился!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #22062 /* ~Угрожаешь Лиге Торговцев, да? Стража! Надо устранить эту занозу...~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 6.1
  SAY #22063 /* ~Как пожелаешь, но советую тебе закончить свои дела побыстрее, мое терпение не безгранично.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #22066 /* ~А мое дело — утирать нос всякому высокомерному хамью вроде тебя. Стража! Надо избавиться от этого отродья...~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.3
  SAY #22067 /* ~Долги? Что еще за долги?~ */
  IF ~~ THEN REPLY #22075 /* ~У меня забронирован проезд моего сына в Вотердип, а счет до сих пор не оплачен.~ */ GOTO 7
  IF ~~ THEN REPLY #22076 /* ~Чай и специи, купленные в Кара-Туре.~ */ GOTO 4
  IF ~~ THEN REPLY #22077 /* ~У меня вышло много долгов после азартных игр на ярмарке Нашкеля. Гостивший там член Лиги Торговцев был очень любезен и заплатил за меня по счетам.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #22068 /* ~Не держи меня за дурака. Мы никого не возим на борту своих торговых судов за деньги, и никогда не возили. Стража! У нас нарушите<SONDAUGHTER>, <HISHER> надо задержать!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #22069 /* ~Деньги азартным игрокам одалживают только дураки, а я точно знаю, что среди наших дураков нет... Стража! У нас нарушите<SONDAUGHTER>, <HISHER> надо задержать!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
ActionOverride("leaggu1",Enemy())
ActionOverride("leaggu1",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu2",Enemy())
ActionOverride("leaggu2",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu3",Enemy())
ActionOverride("leaggu3",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu4",Enemy())
ActionOverride("leaggu4",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu5",Enemy())
ActionOverride("leaggu5",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu6",Enemy())
ActionOverride("leaggu6",AttackReevaluate(LastTalkedToBy("ulf"),8))
ActionOverride("leaggu7",Enemy())
ActionOverride("leaggu7",AttackReevaluate(LastTalkedToBy("ulf"),8))
~ EXIT
END

IF ~  True()
~ THEN BEGIN 9 // from:
  SAY #22078 /* ~Хорошо, если у тебя дела к Лиге Торговцев, то входи. В противном случае оставь меня в покое.~ */
  IF ~~ THEN EXIT
END
