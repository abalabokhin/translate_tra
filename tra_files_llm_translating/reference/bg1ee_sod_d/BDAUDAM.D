// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAUDAM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAUDAM~

IF ~~ THEN BEGIN 0 // from:
  SAY #58109 /* ~Это не то, о чём тебе надо беспокоиться, девочка.~ */
  IF ~~ THEN DO ~SetGlobal("bd_MDD009a_met_audamar","bd0101",1)
~ EXTERN ~BDROHMA~ 18
END

IF ~~ THEN BEGIN 1 // from:
  SAY #66768 /* ~Что ж, не хотелось бы надоедать великому герою Врат Балдура. Мы просто отойдём. Отойди от них, Рохма.~ */
  IF ~~ THEN DO ~SetGlobal("bd_rohma_aud_ot","bd0101",2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #58114 /* ~Если ты понимаешь это, то поймёшь, почему я попрошу тебя отойти отсюда. Сейчас.~ */
  IF ~~ THEN REPLY #58115 /* ~Хорошего дня вам, сэр. И тебе, Рохма.~ */ EXTERN ~BDROHMA~ 19
  IF ~  !IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #58116 /* ~Конечно. Было приятно поговорить с тобой, Рохма, но мне нужно идти готовиться к походу. Ты позаботишься о своём дедушке, хорошо?~ */ EXTERN ~BDROHMA~ 21
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN REPLY #58116 /* ~Конечно. Было приятно поговорить с тобой, Рохма, но мне нужно идти готовиться к походу. Ты позаботишься о своём дедушке, хорошо?~ */ EXTERN ~BDDYNAHJ~ 36
  IF ~~ THEN REPLY #58117 /* ~Следи за своим тоном, старик.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58123 /* ~Все слышали о тебе. И слышали не только хорошее.~ [BD58123] */
  IF ~~ THEN EXTERN ~BDROHMA~ 20
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 30
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #58128 /* ~Имей в виду, «спасите<PRO_SONDAUGHTER>». Я двадцать лет отслужил в Пламенном Кулаке. Я тебя не боюсь. Теперь уходи.~ */
  IF ~~ THEN REPLY #58129 /* ~Как пожелаете.~ */ EXTERN ~BDROHMA~ 19
  IF ~~ THEN REPLY #58130 /* ~Считай, что тебе повезло, что девочка здесь.~ */ DO ~SetGlobal("bd_audamar_pissed","bd0101",1)
~ GOTO 5
  IF ~~ THEN REPLY #58131 /* ~После двадцати лет в Кулаке ты проведёшь остаток вечности в земле, если ты не будешь осторожнее.~ */ DO ~SetGlobal("bd_audamar_pissed","bd0101",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2
  SAY #58132 /* ~Верь в это, если это поможет тебе спать по ночам. Теперь уходи.~ */
  IF ~~ THEN EXTERN ~BDROHMA~ 19
END

IF ~~ THEN BEGIN 6 // from:
  SAY #56309 /* ~Отойди от него, Рохма. Что я тебе говорил о разговоре с незнакомцами?~ */
  IF ~~ THEN DO ~SetGlobal("bd_rohma_aud_ot","bd0101",2)
~ EXIT
END

IF ~  Global("bd_audamar_pissed","bd0101",1)
~ THEN BEGIN 7 // from:
  SAY #58140 /* ~Я сказал тебе отойти отсюда.~ */
  IF ~~ THEN REPLY #58141 /* ~Простите. Во всей этой суете я забыл, о чём мы говорили раньше.~ */ GOTO 8
  IF ~~ THEN REPLY #58142 /* ~А, это опять ты.~ */ GOTO 8
  IF ~~ THEN REPLY #58143 /* ~Не командуй мной, старик.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #58144 /* ~Я не могу держать тебя подальше от моей дочери, да это и не нужно - Шаэль может сама позаботиться о себе. Но держись подальше от моей внучки, иначе у тебя будут проблемы.~ */
  IF ~~ THEN EXIT
  IF ~  IsValidForPartyDialogue("safana")
~ THEN EXTERN ~BDSAFANJ~ 31
END

IF ~~ THEN BEGIN 9 // from:
  SAY #58146 /* ~Я сожалею о трудностях, которые вы пережили в своей жизни, но я ничего не могу с этим поделать. Однако, я всё ещё надеюсь, что Рохма сможет наслаждаться счастьем и невинностью. Вот почему я снова прошу вас уйти.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 10 // from:
  SAY #58134 /* ~Каэлар Аргент - сумасшедшая или избранная богами женщина. Возможно, и то, и другое. В любом случае, она явно опасна. Береги себя в своем путешествии.~ */
  IF ~~ THEN REPLY #58135 /* ~Я буду. Спасибо.~ */ GOTO 13
  IF ~  Global("bd_MDD009a_met_audamar","bd0101",0)
~ THEN REPLY #66841 /* ~Я тебя знаю?~ */ DO ~SetGlobal("bd_MDD009a_met_audamar","bd0101",1)
~ GOTO 11
  IF ~~ THEN REPLY #58136 /* ~Не надо мне это говорить.~ */ GOTO 14
  IF ~~ THEN REPLY #58137 /* ~Я хорошо осознаю опасность. Сияющая Леди уже однажды пыталась меня убить.~ */ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #66842 /* ~Меня зовут Аудамар Корвин. Латник, Пламенный Кулак. Вышедший на пенсию.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #66843 /* ~Ты отправляешься на север с моей дочерью Шаэль. Я надеюсь на её благополучное возвращение. Моя внучка, Рохма, уже потеряла отца, и я не хочу, чтобы она потеряла ещё и мать.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 10.0 12.0
  SAY #58138 /* ~Прощай, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.2 10.3
  SAY #58139 /* ~Дорога — это не Дворец Герцогов. Но вокруг тебя хорошие люди. Не глупи и не задирай нос. Пусть они тебе помогут. Прощай, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
