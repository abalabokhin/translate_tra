// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KIERES.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KIERES~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22046 /* ~Дьявол, я уже почти приготовился к отплытию, и кто теперь меня беспокоит?~ */
  IF ~~ THEN REPLY #22054 /* ~Приветствую, капитан. Меня прислали осведомиться, не надо ли вам чего еще перед отплытием.~ */ GOTO 1
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #22055 /* ~Ну, вам же требуются новые матросы, сэр! А что до меня, я еще и отлично похлебку варю...~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #22056 /* ~Ну, вам же требуются новые матросы, сэр! А что до меня, я еще и отлично похлебку варю...~ */ GOTO 3
  IF ~~ THEN REPLY #22057 /* ~Прошу прощения, сэр, мне хотелось бы немного поисследовать ваши морские карты, не могли бы вы их показать?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22047 /* ~Ага, значит ты из Лиги Торговцев... Кувшин крепчайшего напитка в этом городе перед отплытием будет весьма кстати, если соизволишь. Старина Де'Транион варит жуткое пойло, в общем, знает свое дело. Найдешь этого старого хрыча в таверне «Стыдливая русалка».~ */
  IF ~~ THEN DO ~SetGlobal("tranion","GLOBAL",1)
~ UNSOLVED_JOURNAL #27207 /* ~Морские карты
Похоже, я нашел морские карты, но сначала мне придется снискать расположение капитана Толлара Киереса, чтобы как следует рассмотреть их. Ему нужно какое-то пойло от пивовара по имени Де'Транион, которого можно найти в таверне «Стыдливая русалка» во Вратах Балдура.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22048 /* ~Новые матросы, говоришь? Ха, у меня матросов больше, чем дней в году и, ясное дело, я не бегаю тут и не ищу новых... А, к дьяволу. Морда твоя мне нравится, если уж ты так отчаянно хочешь драить палубу и варить похлебку, не вижу в этом ничего плохого. Ленивых мы выкидываем за борт после отплытия из ближайшего порта, ха! Давай, поброди тут по зданию, а мы покумекаем, куда тебя приставить на корабле.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #22049 /* ~Новые матросы, говоришь? Ха, у меня матросов больше, чем дней в году и, ясное дело, я не бегаю тут и не ищу новых... Давайте, парни, тут одна проблема нарисовалась, которую надо устранить!~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("crew1",Enemy())
ActionOverride("crew1",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew2",Enemy())
ActionOverride("crew2",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew3",Enemy())
ActionOverride("crew3",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew4",Enemy())
ActionOverride("crew4",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew5",Enemy())
ActionOverride("crew5",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew6",Enemy())
ActionOverride("crew6",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew7",Enemy())
ActionOverride("crew7",AttackReevaluate(LastTalkedToBy("kieres"),8))
~ SOLVED_JOURNAL #27208 /* ~Морские карты
Моя попытка заговорить язык капитану Толлару Киересу в надежде раздобыть эти проклятые морские карты оказалась неудачной. Ну что ж, пробираться тайком или с боем, всё равно свидетелей лучше не оставлять.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #22050 /* ~Показать карты просишь? Эй, карты до отплытия показывать — это не только плохая примета, это еще и пренебрежение всеми правилами Лиги Торговцев по такому вопросу! Давайте, парни, приготовим лишний трупик для Амберли, на случай если погода испортится...~ */
  IF ~~ THEN DO ~Enemy()
ActionOverride("crew1",Enemy())
ActionOverride("crew1",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew2",Enemy())
ActionOverride("crew2",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew3",Enemy())
ActionOverride("crew3",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew4",Enemy())
ActionOverride("crew4",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew5",Enemy())
ActionOverride("crew5",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew6",Enemy())
ActionOverride("crew6",AttackReevaluate(LastTalkedToBy("kieres"),8))
ActionOverride("crew7",Enemy())
ActionOverride("crew7",AttackReevaluate(LastTalkedToBy("kieres"),8))
~ SOLVED_JOURNAL #27208 /* ~Морские карты
Моя попытка заговорить язык капитану Толлару Киересу в надежде раздобыть эти проклятые морские карты оказалась неудачной. Ну что ж, пробираться тайком или с боем, всё равно свидетелей лучше не оставлять.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  Global("tranion","GLOBAL",1)
!Dead("detranion")
~ THEN BEGIN 5 // from:
  SAY #22051 /* ~Ну, мешок с опилками, где же пойло Де'Траниона?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  PartyHasItem("misc97")
~ THEN BEGIN 6 // from:
  SAY #22052 /* ~А, вот и отличное пойло, с которого блюешь дальше, чем видишь, старый баалорский эль Де'Траниона. Слава Лиге Торговцев за ее добродетельность!~ */
  IF ~~ THEN REPLY #22058 /* ~Да здравствует Лига Торговцев!~ */ DO ~TakePartyItem("misc97")
~ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #22053 /* ~Да, вот это пойло! Будь молодчиной, подержи за меня эти морские карты. Похоже, я слегка перебрал...~ */
  IF ~~ THEN DO ~EraseJournalEntry(27207)
EraseJournalEntry(27209)
EraseJournalEntry(26966)
GiveItem("MISC1C",LastTalkedToBy)
~ SOLVED_JOURNAL #27210 /* ~Морские карты
Я перехитрил старого капитана Толлара Киереса, хотя и не скажу, что это было сложно. Бьюсь об заклад, он больше времени проводит с бутылкой, чем в море.~ */ EXIT
END

IF WEIGHT #3 ~  True()
~ THEN BEGIN 8 // from:
  SAY #22085 /* ~Ага, мы пока не отплываем. Что-то неладное творится у меня в желудке.~ */
  IF ~~ THEN EXIT
END
