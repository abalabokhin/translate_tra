// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNAZRAM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNAZRAM~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #44965 /* ~Это... это не стихийный план воздуха. Где я, на Первичном плане? Что ты делаешь со мной?~ [BD44965] */
  IF ~~ THEN REPLY #44966 /* ~Да, ты на Первичном материальном плане. Я даже не подозревал, что ты - разумное существо с собственным домом.~ */ GOTO 1
  IF ~~ THEN REPLY #44967 /* ~Первичный план - прекрасное место. Тебе здесь понравится.~ */ GOTO 1
  IF ~~ THEN REPLY #44968 /* ~Я перенёс тебя на Первичный по своей воле.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #44970 /* ~Но это... это... это же ПРЕКРАСНО! Я всегда мечтал побывать на Первичном плане! Он такой солидный.~ */
  IF ~~ THEN REPLY #44971 /* ~Я рад, что тебе здесь нравится. Тут многое, что можно увидеть и испытать.~ */ GOTO 2
  IF ~~ THEN REPLY #44972 /* ~Я знал, что тебе понравится!~ */ GOTO 2
  IF ~~ THEN REPLY #44973 /* ~Твоя радость столь же несущественна, как и место, которое ты называешь домом. Что ты можешь мне предложить?~ */ GOTO 2
  IF ~  Class(Player1,BARD)
~ THEN REPLY #44974 /* ~Мне стоит написать песню об этом. О джинне, перенесшемся на первичный план и всех чудесах, которые он там увидел!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2 12.0
  SAY #44975 /* ~Я торговец и часто собираю вещи с разных планов. Возможно, я смогу показать тебе некоторые из моих товаров?~ [BD44975] */
  IF ~~ THEN REPLY #44976 /* ~Да, пожалуйста.~ */ GOTO 3
  IF ~~ THEN REPLY #44977 /* ~Думаю, не стоит. Мне пора идти.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44978 /* ~Ха-ха-ха! Присмотрись к этим экзотическим предметам!~ [BD44978] */
  IF ~~ THEN DO ~SetGlobal("BD_nazramu_map_note","bd3000",1)
StartStore("BDNAZRAM",LastTalkedToBy)
AddJournalEntry(45229,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 9.1
  SAY #44979 /* ~Прощай. Я останусь здесь на некоторое время и погляжу на всё, что только можно увидеть.~ */
  IF ~~ THEN DO ~SetGlobal("BD_nazramu_map_note","bd3000",1)
AddJournalEntry(45229,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #44980 /* ~Ты бард, что ли? Рассказчик историй и исполнитель песен?~ */
  IF ~~ THEN REPLY #44981 /* ~У меня немного язык подвешен, не буду отрицать.~ */ GOTO 6
  IF ~~ THEN REPLY #44982 /* ~Я удивлён, что ты не слышал обо мне, я весьма знаменит.~ */ GOTO 6
  IF ~~ THEN REPLY #44983 /* ~А какое тебе до этого дело?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2
  SAY #44984 /* ~Я люблю слушать истории других рас, рассказывающих о моём народе. Расскажи мне историю или спой мне песню про джинна!~ */
  IF ~~ THEN REPLY #44985 /* ~Я только знаю одну поэму... ну, вообще-то она больше похожа на шуточное стихотворение.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #44986 /* ~Читай!~ */
  IF ~~ THEN REPLY #44987 /* ~Посмотрим, с чего бы начать? Давным-давно жил-был могущественный джинн...~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #44988 /* ~Да?~ */
  IF ~~ THEN REPLY #44989 /* ~Чей нюх на удивление был тонок...~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #44990 /* ~Продолжай!~ */
  IF ~~ THEN REPLY #44991 /* ~Когда он, сморщив нос, нюхнул свои носки, он стал из ярко-синего - лимонным.~ */ GOTO 10
  IF ~~ THEN REPLY #61789 /* ~Если подумать, это... не хорошо. Даже по стандартам лимерики это просто не сработает. Давай просто оставим это так, хорошо? Мне действительно пора идти.~ */ GOTO 4
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #44992 /* ~Ужасная поэма! Я никогда раньше не был так оскорблён в своей жизни! Даже не смотря на то, как ты произносишь «джинн»!~ */
  IF ~~ THEN REPLY #44993 /* ~Мои извинения, это было единственное, что я знал.~ */ GOTO 11
  IF ~~ THEN REPLY #44994 /* ~В чём проблема, ты не понимаешь шуток?~ */ GOTO 11
  IF ~~ THEN REPLY #44995 /* ~Ты получил то, что просил.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1 10.2
  SAY #44996 /* ~Вот, возьми эти наручи в качестве оплаты за твою песню. Они как раз будут впору такому шутнику, как ты!~ */
  IF ~~ THEN REPLY #44997 /* ~Я очень ценю твоё прощение.~ */ DO ~GiveItem("BDBRAC02",LastTalkedToBy)
~ GOTO 12
  IF ~~ THEN REPLY #44998 /* ~Спасибо, вроде как.~ */ DO ~GiveItem("BDBRAC02",LastTalkedToBy)
~ GOTO 12
  IF ~~ THEN REPLY #44999 /* ~Я возьму их, пожалуй.~ */ DO ~GiveItem("BDBRAC02",LastTalkedToBy)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #45000 /* ~Давай оставим обиды в прошлом.~ */
  IF ~~ THEN GOTO 2
END

IF ~  !NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 13 // from:
  SAY #45001 /* ~С возвращением! Пришёл посмотреть на мои товары?~ */
  IF ~~ THEN REPLY #45002 /* ~Да, покажи мне, что у тебя есть.~ */ GOTO 14
  IF ~~ THEN REPLY #45003 /* ~Нет, мне пора идти.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #45004 /* ~Присмотрись к этим экзотическим предметам!~ */
  IF ~~ THEN DO ~StartStore("BDNAZRAM",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #45005 /* ~Прощай. Я задержусь здесь на какое-то время и погляжу на всё, что только можно увидеть.~ */
  IF ~~ THEN EXIT
END
