// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNAN~

IF ~  Global("bd_sallo_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 0 // from:
  SAY #61295 /* ~Подъём, Сэлло!~ */
  IF ~~ THEN EXTERN ~BDPEDRO~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51410 /* ~Забей на него. Сама Сияющая Леди не смогла привести его в чувство. Командир Дреон будет недоволен.~ */
  IF ~~ THEN REPLY #51411 /* ~Проблемы?~ */ EXTERN ~BDPEDRO~ 1
  IF ~~ THEN REPLY #51412 /* ~А почему это должно волновать командира Дреона?~ */ EXTERN ~BDPEDRO~ 2
  IF ~~ THEN REPLY #51413 /* ~Оставлю вас с вашими проблемами.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #51421 /* ~Постой, ты здесь недавно, не так ли? Я не узнаю твоего лица. Ты наёмник?~ */
  IF ~~ THEN REPLY #61228 /* ~Нет, я просто новобранец.~ */ GOTO 3
  IF ~~ THEN REPLY #61229 /* ~Да, наёмник. Я наёмник.~ */ GOTO 3
  IF ~~ THEN REPLY #61230 /* ~У меня есть дела и поважнее.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #61231 /* ~Нам повезло. Дреон не так суров с новичками. Сделай нам одолжение: отнеси ему вина и утренний отчёт, хорошо? Иначе он станет невыносимым.~ */
  IF ~~ THEN REPLY #51422 /* ~Что мне нужно сделать??~ */ EXTERN ~BDPEDRO~ 3
  IF ~~ THEN REPLY #51423 /* ~Что я с этого буду иметь?~ */ GOTO 4
  IF ~~ THEN REPLY #51424 /* ~У меня есть более важные дела, чем это.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.2 3.1 3.2
  SAY #51429 /* ~Гнев Дреона падёт на ВСЕХ нас, так что это в твоих собственных интересах, чтобы помочь. Думаю, что я тоже могу дать тебе пару зелий. Что скажешь?~ */
  IF ~~ THEN REPLY #61232 /* ~Хорошо, я сделаю это.~ */ EXTERN ~BDPEDRO~ 4
  IF ~~ THEN REPLY #61233 /* ~Пожалуй, я откажусь.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #51433 /* ~Хорошо, я понимаю. Если ты передумаешь и передашь этот доклад Дреону, дай нам знать, хорошо?~ */
  IF ~~ THEN DO ~GiveItemCreate("BDMISC29",Player1,0,0,0)
AddJournalEntry(61296,QUEST)
~ EXIT
END

IF ~  GlobalGT("bd_sallo_plot","bd4000",0)
GlobalLT("bd_plot","global",400)
~ THEN BEGIN 6 // from:
  SAY #51482 /* ~И снова здравствуйте. Как проходит твой день?~ */
  IF ~  Global("bd_sallo_plot","bd4000",3)
~ THEN REPLY #51483 /* ~Я отнёс доклад Дреону.~ */ DO ~SetGlobal("bd_sallo_plot","bd4000",4)
~ EXTERN ~BDPEDRO~ 6
  IF ~~ THEN REPLY #51484 /* ~Неплохо.~ */ GOTO 9
  IF ~~ THEN REPLY #51485 /* ~Если бы не назревала великая битва, у меня был бы отличный день.~ */ EXTERN ~BDPEDRO~ 8
  IF ~~ THEN REPLY #51486 /* ~У меня нет времени болтать.~ */ EXTERN ~BDPEDRO~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #51497 /* ~Безусловно. Вот несколько зелий, которые я приберёг. Я с удовольствием поделюсь ими, зная, что Дреон не будет сидеть у нас на хвосте весь день.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN17",Player1,0,0,0)
GiveItemCreate("POTN18",Player1,0,0,0)
AddexperienceParty(6000)
AddJournalEntry(61300,QUEST_DONE)
~ EXTERN ~BDPEDRO~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51499 /* ~Хорошего дня.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.1
  SAY #51501 /* ~Приятно слышать.~ */
  IF ~~ THEN EXTERN ~BDPEDRO~ 7
END
