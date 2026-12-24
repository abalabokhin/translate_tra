// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAMEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAMEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 2 even though they appear after this state */
~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7275 /* ~Эй, ты! Стой где стоишь, ворюга! Ты обвиняешься в грабеже и подлежишь аресту. Я представляю Пламенный Кулак и закон Великих Герцогов.~ */
  IF ~~ THEN REPLY #7276 /* ~Постой! Я могу заплатить. Как насчет 100 золотых, чтобы оставить меня в покое?~ */ GOTO 1
  IF ~~ THEN REPLY #7277 /* ~Нет смысла меня арестовывать, особенно, если я дам тебе эти чудные, блестящие золотые монеты... целых 200 штук.~ */ GOTO 1
  IF ~~ THEN REPLY #7278 /* ~Я тебя на куски порву, благодетель законопослушный!~ */ DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 4.0 4.1
  SAY #7274 /* ~Не оскорбляй меня взятками!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7279 /* ~Не думаю, что я знаю что-нибудь полезное для тебя. Извини, <GIRLBOY>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9015 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  ReputationGT(Player1,8)
~ THEN BEGIN 4 // from:
  SAY #10633 /* ~Эй, ты! Стой где стоишь, ворюга! Ты обвиняешься в грабеже и подлежишь аресту. Я представляю Пламенный Кулак и закон Великих Герцогов.~ */
  IF ~~ THEN REPLY #10634 /* ~Постой! Я могу заплатить. Как насчет 100 золотых, чтобы оставить меня в покое?~ */ DO ~ReputationInc(-1)
~ GOTO 1
  IF ~~ THEN REPLY #10635 /* ~Нет смысла меня арестовывать, особенно, если я дам тебе эти чудные, блестящие золотые монеты... целых 200 штук.~ */ DO ~ReputationInc(-1)
~ GOTO 1
  IF ~~ THEN REPLY #10636 /* ~Я тебя на куски порву, благодетель законопослушный!~ */ DO ~ReputationInc(-1)
Shout(99)
Enemy()
~ EXIT
END
