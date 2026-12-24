// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSSORREM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSSORREM~

IF ~  NumTimesTalkedTo(0)
GlobalLT("RASAAD_PLOT","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #28983 /* ~Кем это ты себя считаешь, раз так подваливаешь ко мне?~ [RSE101] */
  IF ~~ THEN REPLY #28984 /* ~Я знаю, что ты посылал за мной своих пособников из Ордена Темной Луны.~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",4)
~ GOTO 1
  IF ~~ THEN REPLY #28985 /* ~Специальная доставка для одного отпетого осведомителя из Ордена Темной Луны. Это ведь ты.~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",4)
~ GOTO 1
  IF ~~ THEN REPLY #28986 /* ~Будешь выворачивать душу образно или буквально? Выбирай. Но на твоем месте, уже лучше начать говорить об Ордене Темной Луны.~ */ DO ~SetGlobal("RASAAD_PLOT","GLOBAL",4)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #28987 /* ~Орден Темной Луны?.. Не знаю, о чём ты говоришь.~ [RSE102] */
  IF ~~ THEN REPLY #28988 /* ~Пожалуй, я могу освежить твою память.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("Rasaad")
~ THEN REPLY #28989 /* ~Расаад, не желаешь воздать по заслугам?~ */ EXTERN ~RASAADJ~ 10
  IF ~~ THEN REPLY #28990 /* ~Нет смысла врать, Соррем. Твои друзья уже сдали тебя. Когда сдохли.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #28991 /* ~Ладно, ладно! Нет необходимости угрожать мне. Я не тот, кто тебе нужен!~ [RSE105] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #28992 /* ~Так уж вышло, что я знаю, как выйти на группу сторонников Шар в этом городе. Я говорю, где их найти, а ты оставляешь меня в покое.~ [RSE106] */
  IF ~~ THEN REPLY #28993 /* ~Ты не в том положении, чтобы ставить условия.~ */ GOTO 4
  IF ~~ THEN REPLY #28994 /* ~Мне начинает казаться, что от тебя живого не больше пользы, чем от мертвого.~ */ GOTO 4
  IF ~~ THEN REPLY #20068 /* ~И что ты такого знаешь?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1
  SAY #28995 /* ~Точно подмечено. Я расскажу всё, что знаю.~ [RSE107] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.0
  SAY #28996 /* ~Есть секта под названием Культ Темной Луны. Они появились во Вратах Балдура менее года назад, и туда постоянно требуются новобранцы.~ [RSE108] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #28997 /* ~Они очень жестокие, так что да, когда они спросили меня о твоем приятеле Расааде, я рассказал им всё, что знал. Некоторое время тому назад я видел его в Нашкеле, а потом заметил его снова здесь во Вратах Балдура.~ [RSE109] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #28998 /* ~У них есть убежище в здании Семи Солнц. Я смогу провести тебя, если встретимся там сегодня ночью.~ [RSE110] */
  IF ~~ THEN REPLY #28999 /* ~А почему не прямо сейчас?~ */ GOTO 8
  IF ~~ THEN REPLY #29000 /* ~Ночью? Кажется, это не самая удачная идея.~ */ GOTO 8
  IF ~~ THEN REPLY #29001 /* ~Кажется, это слишком обременительно. Проще убить тебя сейчас, а это здание проверить позже.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #29002 /* ~Тебя что-то не устраивает? Они поклоняются Шар, Хозяйке Ночи. Как думаешь, когда они еще собираются вместе?~ [RSE111] */
  IF ~~ THEN REPLY #29003 /* ~Логично. Так и быть.~ */ GOTO 12
  IF ~~ THEN REPLY #29004 /* ~Откуда мне знать, что ты просто не сбежишь?~ */ GOTO 9
  IF ~~ THEN REPLY #29005 /* ~Ты мне зубы не заговаривай, умник. Мы пойдем туда прямо сейчас.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #29006 /* ~А ты взгляни на себя с моей стороны, ты ведь выглядишь очень опасно. Я должен убедиться, что ты не навредишь мне после того, как узнаешь нужную информацию. Я не собираюсь рисковать своей шкурой.~ [RSE112] */
  IF ~~ THEN REPLY #29007 /* ~Понятно. Но если ты не появишься, я всё равно найду тебя.~ */ GOTO 12
  IF ~~ THEN REPLY #29008 /* ~Забудь. Я ни капли не доверяю крысам типа тебя.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.2 9.1
  SAY #29009 /* ~Ладно, ладно! Раз уж на то пошло, чем я смогу помочь, если пойду с тобой? Ты и так уже все знаешь.~ [RSE113] */
  IF ~~ THEN DO ~SetGlobal("SORREM_SEVEN_SUNS","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("CUTRS1E",FALSE)
AddJournalEntry(30773,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #29010 /* ~Постой, постой! В этом нет необходимости... а-а-а! Только не по лицу!~ [RSE114] */
  IF ~~ THEN DO ~SetGlobal("ATTACKED_SORREM","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.0 9.0
  SAY #29011 /* ~Потрясающе! Там и встретимся.~ [RSE115] */
  IF ~~ THEN DO ~SetGlobal("SORREM_SEVEN_SUNS","GLOBAL",3)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("CUTRS1E",FALSE)
AddJournalEntry(30773,QUEST)
~ EXIT
END

IF ~  Global("SORREM_SEVEN_SUNS","GLOBAL",3)
~ THEN BEGIN 13 // from:
  SAY #29012 /* ~Ладно, как я и обещал, вот то самое место. И раз уж по твоей милости я всё еще жив, у меня есть для тебя подарок: ключ к этому зданию.~ [RSF101] */
  IF ~~ THEN DO ~SetGlobal("SORREM_SEVEN_SUNS","GLOBAL",4)
StartCutSceneMode()
StartCutSceneEx("CUTRS1C",FALSE)
~ EXIT
END

IF ~  Global("SORREM_SEVEN_SUNS","GLOBAL",5)
~ THEN BEGIN 14 // from:
  SAY #29013 /* ~На самом деле, сегодня ночью все подарки только для моих лучших друзей. Эй, парни! Вот о ком я рассказывал. Выходите и поздоровайтесь.~ [RSF102] */
  IF ~~ THEN DO ~SetGlobal("SORREM_SEVEN_SUNS","GLOBAL",6)
~ EXTERN ~RSDMNK04~ 0
END

IF ~~ THEN BEGIN 15 // from:
  SAY #29014 /* ~Думаю, за это есть кого благодарить. И не забудьте сделать это по-особенному.~ [RSF104] */
  IF ~~ THEN REPLY #29015 /* ~Ты предатель!~ */ GOTO 16
  IF ~~ THEN REPLY #29016 /* ~Ох, да ладно. Чем ты теперь будешь расплачиваться, чтобы сохранить свою жизнь?~ */ GOTO 16
  IF ~~ THEN REPLY #29017 /* ~Мерзавец! Ты получишь по заслугам.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1 15.2
  SAY #29018 /* ~Я думал, дело сделано, когда нашел твоего приятеля из Ордена Солнечной Души, но тебе понадобилось влезть и всё испортить. Считай это своей расплатой передо мной.~ [RSF105] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("CUTRS1D",FALSE)
ActionOverride("RSDMNK04",Enemy())
Shout(99)
Enemy()
ActionOverride("RSDMNK04",EscapeAreaMove("AR1102",758,643,S))
EscapeAreaMove("AR1102",799,611,NEE)
~ EXIT
END
