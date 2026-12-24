// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRAEANN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRAEANN~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #44923 /* ~Где я? Что произошло?~ [BD44923] */
  IF ~~ THEN REPLY #44924 /* ~Успокойся, ты в безопасности. Ты на Первичном материальном плане, в мире под названием Торил.~ */ GOTO 1
  IF ~~ THEN REPLY #44925 /* ~Ты в моём мире. Я перенёс тебя сюда, чтобы спасти от этого монстра, как делают герои.~ */ GOTO 1
  IF ~~ THEN REPLY #44926 /* ~У меня есть вопросы.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #44927 /* ~Благодарю тебя. Я уже думала, что меня можно записывать в книгу смертных.~ [BD44927] */
  IF ~~ THEN REPLY #44928 /* ~Не возражаешь, если я задам тебе несколько вопросов?~ */ GOTO 2
  IF ~~ THEN REPLY #44929 /* ~Я надеюсь, что твоя благодарность повлечёт за собой награду.~ */ GOTO 9
  IF ~~ THEN REPLY #44930 /* ~Теперь вознагради меня, или я отправлю тебя назад к тому существу.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 3.1 4.2 5.1 6.0 6.1 7.1 8.0 9.1
  SAY #44931 /* ~Что ты хочешь узнать?~ */
  IF ~~ THEN REPLY #44932 /* ~Кто ты?~ */ GOTO 3
  IF ~~ THEN REPLY #44933 /* ~Откуда ты?~ */ GOTO 7
  IF ~  HasItem("BDRING01",Myself)
~ THEN REPLY #44934 /* ~Что ты дашь мне в качестве награды за спасение твоей жизни?~ */ GOTO 9
  IF ~  HasItem("BDRING01",Myself)
~ THEN REPLY #44935 /* ~Я узнал достаточно. Всего тебе наилучшего.~ */ GOTO 10
  IF ~  !HasItem("BDRING01",Myself)
~ THEN REPLY #44936 /* ~Больше нет вопросов. Я ухожу.~ */ GOTO 11
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #44937 /* ~Зовут Раэнндра.~ */
  IF ~~ THEN REPLY #44938 /* ~К какой расе ты относишься, Раэнндра?~ */ GOTO 4
  IF ~~ THEN REPLY #44939 /* ~У меня есть ещё один вопрос.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #44940 /* ~Никогда раньше не видел тифлинга, да? Миниатюрными извергами нас некоторые ещё называют.~ [BD44940] */
  IF ~~ THEN REPLY #44941 /* ~Ты наполовину дьявол?~ */ GOTO 5
  IF ~~ THEN REPLY #44942 /* ~Миниатюрный изверг? Это значит, что ты само зло?~ */ GOTO 6
  IF ~~ THEN REPLY #44943 /* ~У меня есть ещё один вопрос.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #44944 /* ~Дьвол, демон, кто знает? В моих венах течёт немного изверга, это всё, что я знаю.~ [BD44944] */
  IF ~~ THEN REPLY #44945 /* ~Значит, ты само зло?~ */ GOTO 6
  IF ~~ THEN REPLY #44946 /* ~У меня есть ещё один вопрос.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.0
  SAY #45177 /* ~Осторожно с этим! Я не полноценный изверг, связанный своей кровью. Я могу быть хорошим или злым, как мне пожелается.~ [BD45177] */
  IF ~~ THEN REPLY #44947 /* ~Извини, не хотел тебя обидеть. У меня есть ещё один вопрос.~ */ GOTO 2
  IF ~~ THEN REPLY #44948 /* ~Не будь такой ранимой. У меня есть ещё один вопрос.~ */ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #44949 /* ~Я родилась в Сигиле, в городе Дверей. Но ты застал<PRO_HIMHER> меня по дороге на стихийный план земли. Вот где я столкнулась с этим каменным монстром..~ [BD44949] */
  IF ~~ THEN REPLY #44950 /* ~Что ты делала на стихийном плане земли??~ */ GOTO 8
  IF ~~ THEN REPLY #44951 /* ~У меня есть ещё один вопрос.~ */ GOTO 2
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #44952 /* ~Я искала золото, драгоценные камни - всё, что могла стащить. Можно найти бриллианты размером с твою голову, если знаешь где искать.~ [BD44952] */
  IF ~~ THEN REPLY #44953 /* ~У меня есть ещё один вопрос.~ */ GOTO 2
  IF ~  HasItem("BDRING01",Myself)
~ THEN REPLY #61788 /* ~Спасибо, что удовлетворил моё любопытство. Можешь идти. Всего наилучшего.~ */ GOTO 10
  IF ~  !HasItem("BDRING01",Myself)
~ THEN REPLY #61788 /* ~Спасибо, что удовлетворил моё любопытство. Можешь идти. Всего наилучшего.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 1.1 1.2 2.2
  SAY #44954 /* ~Да, я ожидала подобное. Никто ничего не делает бесплатно. Возьми моё кольцо. Оно тебе хорошо послужит.~ [BD44954] */
  IF ~~ THEN REPLY #44955 /* ~Спасибо. Теперь ты можешь продолжать свой путь.~ */ DO ~GiveItem("BDRING01",LastTalkedToBy)
~ GOTO 11
  IF ~~ THEN REPLY #44956 /* ~Спасибо. У меня есть ещё несколько вопросов к тебе.~ */ DO ~GiveItem("BDRING01",LastTalkedToBy)
~ GOTO 2
  IF ~~ THEN REPLY #44957 /* ~Давай его сюда и проваливай.~ */ DO ~GiveItem("BDRING01",LastTalkedToBy)
~ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 2.3 8.1
  SAY #44958 /* ~Погоди. Ты спас меня, и с меня должок. Бери моё кольцо, оно тебе хорошо послужит. А теперь, я, пожалуй, поищу врата в мой дом. Удачи тебе, боец.~ [BD44958] */
  IF ~~ THEN DO ~GiveItem("BDRING01",LastTalkedToBy)
AddJournalEntry(45226,QUEST)
EscapeAreaObject("Planar_Exit")
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.4 8.2 9.0
  SAY #44959 /* ~Я, пожалуй, поищу врата в мой дом. Удачи тебе.~ */
  IF ~~ THEN DO ~AddJournalEntry(45226,QUEST)
EscapeAreaObject("Planar_Exit")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #44960 /* ~Проваливай, чурка.~ */
  IF ~~ THEN DO ~AddJournalEntry(45226,QUEST)
EscapeAreaObject("Planar_Exit")
~ EXIT
END
