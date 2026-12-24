// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CULT2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CULT2~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21927 /* ~А, <CHARNAME>. Мы предполагали, что, скорее всего, ты появишься здесь сегодня. Превосходный расчет времени!~ */
  IF ~~ THEN REPLY #21928 /* ~Спасибо за комплимент. Убить вас сейчас или станете умолять об отсрочке?~ */ GOTO 1
  IF ~~ THEN REPLY #21929 /* ~Отдайте кинжал. Так или иначе, я всё равно заберу его.~ */ GOTO 2
  IF ~~ THEN REPLY #21930 /* ~Неплохой расчет времени. Я ведь не слишком поздно, чтобы вступить в вашу секту?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21931 /* ~Нет желания побеседовать, да? Очень хорошо. Будь по-твоему.~ */
  IF ~~ THEN DO ~Shout(1)
ActionOverride("CultWizard",Enemy())
ActionOverride("CultAssassin",Enemy())
ActionOverride("CultArcher",Enemy())
ActionOverride("cultt3a",Enemy())
ActionOverride("cultt2a",Enemy())
ActionOverride("CultGuard",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #21932 /* ~Тупица! Даже если ты победишь и найдешь внутреннее святилище, будет уже слишком поздно. Владыка придет, и горе тем, кто откажется преклониться перед ним! Радуйся, что я собираюсь прикончить тебя здесь. Наш владыка не даст тебе умереть так быстро.~ */
  IF ~~ THEN DO ~Shout(1)
ActionOverride("CultWizard",Enemy())
ActionOverride("CultAssassin",Enemy())
ActionOverride("CultArcher",Enemy())
ActionOverride("cultt3a",Enemy())
ActionOverride("cultt2a",Enemy())
ActionOverride("CultGuard",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21933 /* ~Это было предсказуемо, невежа. Ты не сможешь незаметно проникнуть в наши ряды. Уходи, если хочешь жить, иначе ты умрешь.~ */
  IF ~~ THEN REPLY #21936 /* ~Твоя взяла. Я ухожу.~ */ DO ~SetGlobalTimer("cult2_warning","AR1003",TWO_MINUTES)
~ GOTO 4
  IF ~~ THEN REPLY #21937 /* ~Отойди в сторону и говори, где кинжал.~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #21934 /* ~Мудрый выбор. Поспеши и возможно тебе удастся избежать нашего гнева.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #21935 /* ~Тебя честно предупреждали. Что ж, братья, давайте прихлопнем букашку и отправимся на церемонию.~ */
  IF ~~ THEN DO ~Shout(1)
ActionOverride("CultWizard",Enemy())
ActionOverride("CultAssassin",Enemy())
ActionOverride("CultArcher",Enemy())
ActionOverride("cultt3a",Enemy())
ActionOverride("cultt2a",Enemy())
ActionOverride("CultGuard",Enemy())
Enemy()
~ EXIT
END

IF ~  True()
~ THEN BEGIN 6 // from:
  SAY #22022 /* ~Тупица! Нужно было убираться отсюда, пока у тебя была такая возможность.~ */
  IF ~~ THEN DO ~Shout(1)
ActionOverride("CultWizard",Enemy())
ActionOverride("CultAssassin",Enemy())
ActionOverride("CultArcher",Enemy())
ActionOverride("cultt3a",Enemy())
ActionOverride("cultt2a",Enemy())
ActionOverride("CultGuard",Enemy())
Enemy()
~ EXIT
END
