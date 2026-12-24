// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1271.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1271~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #65581 /* ~Мы обратили их в бегство!~ */
  IF ~~ THEN GOTO 2
  IF ~  !Dead("bdnederl")
~ THEN EXTERN ~BDNEDERL~ 71
END

IF ~~ THEN BEGIN 1 // from:
  SAY #65588 /* ~Я разберусь с мародёрами лично, сэр.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd1248_plot","global",3)
AddJournalEntry(65605,QUEST_DONE)
AddexperienceParty(1000)
~ EXIT
END

IF ~  Global("bd_mdd1271_journal","bd4100",0)
~ THEN BEGIN 2 // from: 0.0
  SAY #65589 /* ~Каэлар с несколькими преданными сторонниками спустилась в подвал. Бенс Дункан готовится захватить её. Спустись по лестнице и покончи с этим.~ */
  IF ~~ THEN REPLY #65591 /* ~Я собираюсь это сделать. Коалиция победит сегодня.~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #65592 /* ~Что ты можешь сказать мне о местоположении Каэлар?~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 4
  IF ~~ THEN REPLY #65593 /* ~Я это сделаю, в своё время и по-своему. Прощай.~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 5.1
  SAY #65594 /* ~Мы не можем этого допустить. Между городами чётко определены правила распределения добычи. Я разберусь с мародёрами лично. Спасибо, что сообщил об этом, герой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd1248_plot","global",3)
AddJournalEntry(65605,QUEST_DONE)
AddexperienceParty(1000)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #65595 /* ~Всё, что мы знаем, это то, что капрал Дункан думает, что она у него в ловушке. Ему может пригодиться твоя помощь.~ */
  IF ~~ THEN GOTO 5
END

IF ~  True()
~ THEN BEGIN 5 // from: 2.0 2.2 4.0
  SAY #65596 /* ~Удачи тебе, герой.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_sdd1248_plot","global",2)
~ THEN REPLY #65590 /* ~Я обнаружил, что некоторые солдаты пользуются своим положением. Они грабят ценности, которые здесь находят.~ */ GOTO 3
END
