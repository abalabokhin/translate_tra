// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PRAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PRAT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7739 /* ~Ты кто?! Я ожидал Саревока, а не какое-то пестрое отребье.~ */
  IF ~~ THEN REPLY #7743 /* ~Я тоже подчиняюсь Саревоку. Меня послали сюда, чтобы помочь тебе.~ */ GOTO 1
  IF ~~ THEN REPLY #7744 /* ~Я <CHARNAME>, и это мне довелось причинить Железному Трону столько неприятностей!~ */ GOTO 2
  IF ~~ THEN REPLY #7745 /* ~Не твое дело. А теперь, прочь с дороги!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7740 /* ~Не лги мне! Ты ведь <CHARNAME>, не так ли? Не знаю, как тебе удалось спастись из тюрьмы, да мне это и не интересно. Пытаешься сорвать планы Саревока... Ну что ж, не рассчитывай, что тебе это удастся, тебе не уйти от меня и моих парней. И не думай, что Саревоку понравится, если ты попытаешься помешать его планам во Вратах Балдура. Давайте, парни, покажем тут, что к чему!~ */
  IF ~~ THEN DO ~ActionOverride("SAKUL",Enemy())
ActionOverride("ROB",Enemy())
ActionOverride("TAM",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7741 /* ~Так я и думал! Тебе не удастся уйти от меня и моих ребят без боя!~ */
  IF ~~ THEN DO ~ActionOverride("SAKUL",Enemy())
ActionOverride("ROB",Enemy())
ActionOverride("TAM",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7742 /* ~Это, безо всяких сомнений, мое дело. Тебе не уйти от меня и моих ребят! Давайте, парни, зададим жару этому отродью!~ */
  IF ~~ THEN DO ~ActionOverride("SAKUL",Enemy())
ActionOverride("ROB",Enemy())
ActionOverride("TAM",Enemy())
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #7746 /* ~Я работаю на человека по имени Саревок. Он немногое сообщает мне о своих планах, но я знаю, что против тебя он имеет достаточно. Это я помог ему повесить на тебя убийства в библиотеке. На самом деле, это сделали доппельгангеры, они приняли твою внешность, а затем убили ничего не подозревавших ублюдков. Я особо ничем не могу тебе помочь, но если хочешь совет, то на твоем месте я бы на некоторое время залег на дно.~ */
  IF ~~ THEN JOURNAL #27371 /* ~Подстава!
Меня подставили! Чтобы убить Риелтара и Бруноса, Саревок отправил несколько доппельгангеров, которые приняли мою внешность.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9112 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
