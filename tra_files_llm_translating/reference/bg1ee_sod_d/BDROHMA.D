// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDROHMA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDROHMA~

IF ~  GlobalLT("bd_rohma_banter","bd0101",7)
~ THEN BEGIN 0 // from:
  SAY #35413 /* ~Мама! Кто это? О ком все говорят, да?~ */
  IF ~~ THEN REPLY #35414 /* ~Капитан Корвин, кто это восхитительное дитя?~ */ DO ~SetGlobal("bd_rohma_banter","bd0101",7)
ActionOverride("bdschael",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdaudam",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #35415 /* ~У вас есть дети, капитан?~ */ DO ~SetGlobal("bd_rohma_banter","bd0101",7)
ActionOverride("bdschael",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdaudam",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDSCHAEL~ 255
  IF ~~ THEN REPLY #35416 /* ~Время для прощаний закончилось. Мы должны отправляться в путь.~ */ DO ~SetGlobal("bd_rohma_banter","bd0101",7)
ActionOverride("bdschael",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdaudam",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDSCHAEL~ 249
  IF ~~ THEN REPLY #35417 /* ~Если только твое тошнотворное представление закончено...~ */ DO ~SetGlobal("bd_rohma_banter","bd0101",7)
ActionOverride("bdschael",SetGlobal("bd_retreat","locals",1))
ActionOverride("bdaudam",SetGlobal("bd_retreat","locals",1))
SetGlobal("bd_retreat","locals",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #35419 /* ~Я не дитя. Мне... раз-два-три-четыре-пять... пять годиков.~ */
  IF ~~ THEN REPLY #35420 /* ~Моя ошибка.~ */ EXTERN ~BDSCHAEL~ 250
  IF ~~ THEN REPLY #56301 /* ~Цени свои годы, дитя, сколько бы их ни было, потому что они быстро пройдут.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #56302 /* ~Ты смешно говоришь.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 250
END

IF ~~ THEN BEGIN 3 // from: 10.0 12.0
  SAY #35422 /* ~Я тебя знаю. Это тебе удалось убить Саревока. Ты убьешь и Каэлар тоже?~ */
  IF ~  !IsValidForPartyDialogue("minsc")
~ THEN REPLY #35423 /* ~...Думаю твоя мать лучше ответит на этот вопрос.~ */ EXTERN ~BDSCHAEL~ 251
  IF ~  IsValidForPartyDialogue("minsc")
~ THEN REPLY #35423 /* ~...Думаю твоя мать лучше ответит на этот вопрос.~ */ EXTERN ~BDMINSCJ~ 33
  IF ~~ THEN REPLY #35424 /* ~Надеюсь, до этого не дойдет.~ */ EXTERN ~BDSCHAEL~ 251
  IF ~~ THEN REPLY #35425 /* ~Только если представится такая возможность.~ */ GOTO 6
  IF ~~ THEN REPLY #60730 /* ~Если бы я знал, я бы сказал тебе, Рохма. Корвин, я не хочу забирать тебя, но нам нужно идти.~ */ EXTERN ~BDSCHAEL~ 249
END

IF ~~ THEN BEGIN 4 // from:
  SAY #35427 /* ~Прямо как ты? ~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 252
END

IF ~~ THEN BEGIN 5 // from:
  SAY #35432 /* ~Мама не нуждается в тебе. Она может сама о себе позаботиться.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 253
  IF ~  IsValidForPartyDialogue("Safana")
~ THEN EXTERN ~BDSAFANJ~ 29
END

IF ~~ THEN BEGIN 6 // from: 3.3
  SAY #35434 /* ~Что?~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 254
END

IF ~~ THEN BEGIN 7 // from:
  SAY #35437 /* ~Я как горсть. Так говорит мой дедушка. Хотя его руки не такие уж и большие. Я бы сказала, что я как... шесть горстей. Ну, в смысле, как шесть горстей из его рук.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 250
END

IF ~~ THEN BEGIN 8 // from: 0.3
  SAY #35438 /* ~Мама? А что такое «то-шо-тор-ное»?~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 256
END

IF ~~ THEN BEGIN 9 // from:
  SAY #35445 /* ~...Не понимаю.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #35447 /* ~Подожди. Ты же <CHARNAME>?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 11 // from:
  SAY #35449 /* ~<PRO_HESHE> хочет быть, как Тианна?~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 258
END

IF ~~ THEN BEGIN 12 // from:
  SAY #35451 /* ~Хорошо. Тианна мне не нравилась. Подожди. Ты <CHARNAME>?~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 13 // from:
  SAY #35452 /* ~Иногда. Когда она здесь.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 259
END

IF ~~ THEN BEGIN 14 // from:
  SAY #35454 /* ~Знаю, знаю. Просто мне будет не хватать тебя, когда ты уйдешь.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 260
END

IF ~~ THEN BEGIN 15 // from:
  SAY #35460 /* ~Хорошо, мама.~ */
  IF ~~ THEN EXTERN ~BDSCHAEL~ 265
END

IF ~~ THEN BEGIN 16 // from:
  SAY #35463 /* ~Я тоже люблю тебя, мама.~ */
  IF ~~ THEN DO ~AddJournalEntry(59628,INFO)
~ EXIT
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~AddJournalEntry(59629,INFO)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 17 // from:
  SAY #58104 /* ~Я тебя знаю. Ты герой Врат Балдура! Вы с мамой будете сражаться с Каэлар, да?~ [BD58104] */
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #58105 /* ~Ты дочка Корвин, Рохма, верно? Да, мы с твоей мамой будем сражаться с Сияющей Леди.~ */ EXTERN ~BDMINSCJ~ 34
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #58105 /* ~Ты дочка Корвин, Рохма, верно? Да, мы с твоей мамой будем сражаться с Сияющей Леди.~ */ EXTERN ~BDAUDAM~ 0
  IF ~~ THEN REPLY #58106 /* ~Ты слышала обо мне?~ */ EXTERN ~BDAUDAM~ 3
  IF ~~ THEN REPLY #58107 /* ~У меня нет времени на детей. Ступай прочь.~ */ EXTERN ~BDAUDAM~ 6
END

IF ~~ THEN BEGIN 18 // from:
  SAY #58110 /* ~Это мой дедушка. Ему не нравится, когда я говорю о том, что делает мама.~ [BD58110] */
  IF ~~ THEN REPLY #58111 /* ~Я понимаю. Есть некоторые вещи, о которых детям лучше не знать.~ */ EXTERN ~BDAUDAM~ 2
  IF ~~ THEN REPLY #58112 /* ~Не слушай его. Он защищает тебя от мира, но при этом делает тебя уязвимее.~ */ EXTERN ~BDAUDAM~ 2
  IF ~~ THEN REPLY #58113 /* ~Но не мне. Я могу придумать лишь несколько тем для разговора, менее интересных, чем жизнь наёмника.~ */ EXTERN ~BDAUDAM~ 1
END

IF ~~ THEN BEGIN 19 // from:
  SAY #58118 /* ~Пока!~ */
  IF ~~ THEN DO ~SetGlobal("bd_rohma_aud_ot","bd0101",1)
AddJournalEntry(59630,INFO)
~ EXIT
  IF ~  Global("bd_audamar_pissed","bd0101",1)
~ THEN DO ~SetGlobal("bd_rohma_aud_ot","bd0101",1)
AddJournalEntry(59631,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #58124 /* ~Это мой дедушка. Ему не нравится, когда я разговариваю с незнакомцами.~ [BD58124] */
  IF ~~ THEN REPLY #58125 /* ~Твой дедушка мудрый человек.~ */ EXTERN ~BDAUDAM~ 2
  IF ~~ THEN REPLY #58126 /* ~Разумная предосторожность. Не все незнакомцы имеют добрые намерения.~ */ EXTERN ~BDAUDAM~ 2
  IF ~~ THEN REPLY #58127 /* ~И всё же ты бросаешь вызов его авторитету, говоря со мной. Не плохо сработано.~ */ EXTERN ~BDAUDAM~ 1
END

IF ~~ THEN BEGIN 21 // from:
  SAY #58133 /* ~Я буду. Пока!~ [BD58133] */
  IF ~~ THEN EXIT
END
