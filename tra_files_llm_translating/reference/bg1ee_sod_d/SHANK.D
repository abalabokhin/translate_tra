// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHANK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHANK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16426 /* ~О, как хорошо! Я нашел тебя первым! Ты ведь, без сомнения, приемное дитя Гориона?~ */
  IF ~~ THEN REPLY #16427 /* ~Да. Что я могу для тебя сделать?~ */ GOTO 1
  IF ~~ THEN REPLY #16428 /* ~Я не узнаю тебя. Кто ты такой, и что ты здесь делаешь?~ */ GOTO 2
  IF ~~ THEN REPLY #16429 /* ~Оставь меня в покое! У меня полно важных дел.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16430 /* ~О, наша встреча пройдет для тебя без излишеств. Проще говоря, я собираюсь покончить с твоей жизнью. При успешном выполнении, меня будут больше уважать коллеги. Как видишь, ты можешь сделать для меня очень мало, разве что умереть!~ */
  IF ~~ THEN DO ~SetGlobal("Carbos","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16431 /* ~Кто я неважно, гораздо важнее кто ТЫ. Прошу прощения за этот слегка грязное дельце, но я должен лишить тебя жизни. Жаль, я знаю, но, как оказалось, твоя голова принесет мне невероятную сумму. Я убью тебя сам, и мне не придется ни с кем делиться.~ */
  IF ~~ THEN DO ~SetGlobal("Carbos","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16432 /* ~Не хотелось бы отрывать тебя от столь важных дел, но я настаиваю уделить мне минутку времени. На самом деле, она будет для тебя последней. Прошу прощения, что не полностью объяснил свои мотивы, но у меня довольно плотный график, а произносить речи — не моя сильная черта.~ */
  IF ~~ THEN DO ~SetGlobal("Carbos","GLOBAL",1)
Enemy()
~ EXIT
END
