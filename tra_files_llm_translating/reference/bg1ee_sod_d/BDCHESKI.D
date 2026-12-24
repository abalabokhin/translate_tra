// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCHESKI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCHESKI~

IF ~~ THEN BEGIN 0 // from:
  SAY #41083 /* ~Чески также силен, как и ты, Арбинг, но в добавок имеет мозги! Ты не успеешь сосчитать до двух, как эттин уже перед тобой!~ */
  IF ~~ THEN EXTERN ~BDMURS~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41092 /* ~Нет, мы должны убрать тех контрабандистов, которые направляются в башню. Тогда мы сможем взять их груз!~ */
  IF ~~ THEN EXTERN ~BDARBING~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41094 /* ~Я вызываю тебя! Победитель станет новым вождем!~ */
  IF ~~ THEN EXTERN ~BDMURS~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41096 /* ~Без Слага, у тебя НЕТ чемпиона.~ */
  IF ~~ THEN EXTERN ~BDARBING~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41098 /* ~Слага с нами нет. Чески решит... Постой. Кто ОНИ?~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD323","MYAREA",2)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41116 /* ~Он НЕ будет вождем. Я буду.~ */
  IF ~~ THEN REPLY #41117 /* ~Ну, не знаю. Мне кажется, Арбинг более искусный лидер.~ */ EXTERN ~BDARBING~ 5
  IF ~~ THEN REPLY #41118 /* ~О, понятно. Моя ошибка. Ты явно лучший кандидат.~ */ GOTO 7
  IF ~~ THEN REPLY #41119 /* ~На самом деле, никто из вас не будет, потому что вы все умрете.~ */ EXTERN ~BDMURS~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #41121 /* ~Незнаком<PRO_MALEFEMALE> глуп<PRO_HIMHER>! Мы должны сразиться и определить, кто лучше.~ */
  IF ~~ THEN EXTERN ~BDMURS~ 10
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #41122 /* ~Это верно. Незнаком<PRO_MALEFEMALE узнает настоящего вождя огра, когда увидит его.~ */
  IF ~~ THEN DO ~SetGlobal("BD_FlatteredCheski","MYAREA",1)
~ EXTERN ~BDARBING~ 6
END

IF ~~ THEN BEGIN 8 // from:
  SAY #41132 /* ~Его нет. Это всё, что имеет значение!~ */
  IF ~~ THEN EXTERN ~BDMURS~ 13
END

IF ~~ THEN BEGIN 9 // from:
  SAY #41171 /* ~Ты не огр! Ты НЕ можешь сражаться и стать вождем!~ */
  IF ~~ THEN REPLY #41176 /* ~Что, если я сражусь от твоего имени, Мурс?~ */ EXTERN ~BDMURS~ 19
  IF ~~ THEN REPLY #41184 /* ~А если я просто убью тебя, Арбинга и Чески? Что будет тогда?~ */ EXTERN ~BDMURS~ 21
  IF ~~ THEN REPLY #41185 /* ~Тогда не буду мешать вам в ваших битвах.~ */ EXTERN ~BDMURS~ 22
END

IF ~~ THEN BEGIN 10 // from:
  SAY #41207 /* ~Огры не следуют за неспособными сражаться в одиночку!~ */
  IF ~~ THEN REPLY #41208 /* ~Значит я сражусь в одиночку за лидерство в лагере.~ */ DO ~SetGlobal("BD_PCForChief","GLOBAL",1)
~ GOTO 12
  IF ~~ THEN REPLY #41209 /* ~Что, если я сражусь за Мурс в качестве лидера?~ */ EXTERN ~BDMURS~ 19
  IF ~~ THEN REPLY #65432 /* ~Тогда я буду защитником Мурс и сделаю всё возможное, чтобы освободить её друга.~ */ EXTERN ~BDARBING~ 9
  IF ~~ THEN REPLY #41210 /* ~У меня есть дела поважнее, чем нянчиться с бандой огров. Разбирайтесь с этим сами.~ */ EXTERN ~BDMURS~ 22
END

IF ~~ THEN BEGIN 11 // from:
  SAY #41213 /* ~Чески уничтожит тебя! Чески уничтожит Арбинг! ЧЕСКИ УНИЧТОЖИТ! ~ */
  IF ~~ THEN DO ~AddJournalEntry(61884,QUEST)
SetGlobal("BD_SDD323b","MYAREA",2)
SetGlobal("BD_MursChampion","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #41215 /* ~Ни один хилый <PRO_RACE> не станет вождем!~ */
  IF ~~ THEN DO ~AddJournalEntry(61884,QUEST)
SetGlobal("BD_SDD323b","MYAREA",2)
SetGlobal("BD_PCForChief","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #42842 /* ~Пора драться! Победитель — вождь!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD323b","MYAREA",2)
SetGlobal("BD_LeadershipFightNoPC","MYAREA",1)
~ EXIT
END

IF ~  Global("BD_NewOgreChief","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #67410 /* ~Хах! Чески — лидер! Теперь ты уйдёшь... или умрёшь!~ */
  IF ~~ THEN EXIT
END
