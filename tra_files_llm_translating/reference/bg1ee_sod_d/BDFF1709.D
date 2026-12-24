// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1709.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1709~

IF ~  Global("bd_plot","global",620)
~ THEN BEGIN 0 // from:
  SAY #69839 /* ~Следуй за мной.~ [BD69839] */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_plot","global",621)
~ THEN BEGIN 1 // from:
  SAY #69847 /* ~Твои вещи находятся на столе. Возьмите то, что сможешь унести, и спускайся в люк. Я буду ждать внизу.~ [BD69847] */
  IF ~~ THEN DO ~EscapeAreaMove("bd0105",650,280,SW)
~ EXIT
END

IF ~  AreaCheck("bd0105")
~ THEN BEGIN 2 // from:
  SAY #69848 /* ~Готов сказать «прощай» Вратам Балдура?~ [BD69848] */
  IF ~~ THEN REPLY #69849 /* ~Да.~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 5
  IF ~~ THEN REPLY #69850 /* ~Кажется, мой выбор не велик.~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 4
  IF ~~ THEN REPLY #69851 /* ~Ещё нет.~ */ DO ~SetGlobal("bd_plot","global",632)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2 4.1
  SAY #69852 /* ~Поторопись. Нам надо быстрее отправляться. Когда ты сделаешь то, что тебе нужно сделать, сообщи мне, и я выведу тебя из города.~ [BD69852] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #69853 /* ~Так «да» или «нет»? ~ [BD69853] */
  IF ~~ THEN REPLY #69854 /* ~Да. Пойдём.~ */ GOTO 5
  IF ~~ THEN REPLY #69855 /* ~Нет. Я всё ещё не готов идти.~ */ GOTO 3
END

IF ~  GlobalLT("bd_plot","global",641)
~ THEN BEGIN 5 // from: 2.0 4.0
  SAY #69856 /* ~Следуй за мной и не отставай. Мы будем идти по туннелям под городом - Герцог Белт хочет, чтобы мы держались подальше от публики. Я тоже думаю, что так будет правильно.~ [BD69856] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",655)
StartCutSceneMode()
StartCutSceneEx("bdcut64b",TRUE)
~ EXIT
END

IF ~  Global("bd_plot","global",655)
~ THEN BEGIN 6 // from:
  SAY #69857 /* ~Спустись по лестнице и иди на запад. Пещера выходит за городскими воротами.~ [BD69857] */
  IF ~~ THEN REPLY #69858 /* ~Прими мою благодарность.~ */ GOTO 11
  IF ~~ THEN REPLY #69859 /* ~Я не делал этого, и ты знаешь об этом. Я не тот, кто убил Ски Сильвершилд.~ */ GOTO 7
  IF ~~ THEN REPLY #69860 /* ~Ты выполнил свою работу. Проваливай.~ */ GOTO 12
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #69861 /* ~Я верю тебе.~ [BD69861] */
  IF ~~ THEN GOTO 9
  IF ~  Global("BD_SDD200","GLOBAL",4)
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1 11.1
  SAY #69862 /* ~Моя кузина была в Бриджфорте. Магический камень освободителей отравил её - она была на краю гибели. Ты спас её.~ [BD69862] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 7.0 11.0
  SAY #69863 /* ~Мой брат находился в осадном лагере у Драконьего Копья, раненый после атаки на замок. Он сказал мне, что погиб бы, если бы ты не изменил направление атаки.~ [BD69863] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0
  SAY #69864 /* ~Ты спас город от Саревока. Ты спас Побережье Меча от Девяти Адов. Меня не волнует, что некоторые говорят о тебе. Ты герой. Прощай, <CHARNAME>.~ [BD69864] */
  IF ~~ THEN DO ~AddJournalEntry(69867,QUEST)
MoveToPointNoInterrupt([2815.2575])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.0
  SAY #69865 /* ~Прежде чем ты уйдёшь, я хочу тебе кое-что сказать.~ [BD69865] */
  IF ~~ THEN GOTO 9
  IF ~  Global("BD_SDD200","GLOBAL",4)
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 6.2
  SAY #69866 /* ~Смотри по сторонам. У великого Герцога Сильвершилда длинные руки.~ [BD69866] */
  IF ~~ THEN DO ~AddJournalEntry(69867,QUEST)
MoveToPointNoInterrupt([2815.2575])
DestroySelf()
~ EXIT
END
