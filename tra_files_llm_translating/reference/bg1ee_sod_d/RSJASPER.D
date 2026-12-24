// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSJASPER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSJASPER~

IF ~  Global("ohprisoner","oh3020",0)
~ THEN BEGIN 0 // from:
  SAY #30608 /* ~Подожди! Одна из этих загадочных клеток приводит в действие смертельную ловушку.~ [RSW100] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",1)
~ EXTERN ~RSBASSAN~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #30613 /* ~Не отвечай! Ты знаешь правила.~ [RSW102] */
  IF ~~ THEN EXTERN ~RSBASSAN~ 3
END

IF ~  Global("ohprisoner","oh3020",1)
~ THEN BEGIN 2 // from:
  SAY #30627 /* ~Задай мне правильный вопрос и освободи нас обоих.~ [RSW110] */
  IF ~  Global("ohjasper_trapped","oh3020",1)
~ THEN REPLY #30628 /* ~Твоя клетка активирует ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 3
  IF ~  Global("ohjasper_trapped","oh3020",0)
~ THEN REPLY #30628 /* ~Твоя клетка активирует ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 10
  IF ~  Global("ohjasper_trapped","oh3020",1)
~ THEN REPLY #30629 /* ~Ловушка активируется другой клеткой?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 4
  IF ~  Global("ohjasper_trapped","oh3020",0)
~ THEN REPLY #30629 /* ~Ловушка активируется другой клеткой?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 11
  IF ~  Global("ohjasper_trapped","oh3020",1)
~ THEN REPLY #30630 /* ~Какую из этих клеток, по словам другого заключенного можно безопасно открыть?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 12
  IF ~  Global("ohjasper_trapped","oh3020",0)
~ THEN REPLY #30630 /* ~Какую из этих клеток, по словам другого заключенного можно безопасно открыть?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 5
  IF ~  Global("ohjasper_trapped","oh3020",1)
~ THEN REPLY #30631 /* ~Если я спрошу другого заключенного, он скажет мне правду?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 6
  IF ~  Global("ohjasper_trapped","oh3020",0)
~ THEN REPLY #30631 /* ~Если я спрошу другого заключенного, он скажет мне правду?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 13
  IF ~  Global("ohjasper_trapped","oh3020",1)
CheckStatLT(Player1,14,INT)
~ THEN REPLY #30632 /* ~Какую из этих клеток можно открыть, НЕ активировав ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 7
  IF ~  Global("ohjasper_trapped","oh3020",0)
CheckStatLT(Player1,14,INT)
~ THEN REPLY #30632 /* ~Какую из этих клеток можно открыть, НЕ активировав ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 14
  IF ~  Global("ohjasper_trapped","oh3020",1)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #30633 /* ~Ты врешь мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 8
  IF ~  Global("ohjasper_trapped","oh3020",0)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #30633 /* ~Ты врешь мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 15
  IF ~  Global("ohjasper_trapped","oh3020",1)
CheckStatLT(Player1,6,INT)
~ THEN REPLY #30634 /* ~Другой заключенный врет мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 9
  IF ~  Global("ohjasper_trapped","oh3020",0)
CheckStatLT(Player1,6,INT)
~ THEN REPLY #30634 /* ~Другой заключенный врет мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 16
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 3 // from: 2.0
  SAY #30635 /* ~Да.~ [RSW112A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 4 // from: 2.2
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 5 // from: 2.5
  SAY #30637 /* ~Другую клетку.~ [RSW114A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 6 // from: 2.6
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 7 // from: 2.8
  SAY #30637 /* ~Другую клетку.~ [RSW114A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 8 // from: 2.10
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 9 // from: 2.12
  SAY #30635 /* ~Да.~ [RSW112A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 10 // from: 2.1
  SAY #30635 /* ~Да.~ [RSW112A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 11 // from: 2.3
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 12 // from: 2.4
  SAY #30638 /* ~Мою клетку.~ [RSW114B] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 13 // from: 2.7
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 14 // from: 2.9
  SAY #30638 /* ~Мою клетку.~ [RSW114B] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 15 // from: 2.11
  SAY #30636 /* ~Нет.~ [RS113A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 16 // from: 2.13
  SAY #30635 /* ~Да.~ [RSW112A] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",4)
~ THEN BEGIN 17 // from:
  SAY #30639 /* ~Спасибо! Теперь надо уничтожить шпиона из Культа Темной Луны, пока он никого не убил!~ [RSW120] */
  IF ~~ THEN EXTERN ~RSBASSAN~ 20
END

IF ~~ THEN BEGIN 18 // from:
  SAY #30641 /* ~Надо было нападать, пока у тебя была такая возможность. Теперь неизвестно, где он выскочит из теней! Нет, извини. Это несправедливо. Я освобожден, и я благодарен тебе за это.~ [RSW122] */
  IF ~~ THEN REPLY #30642 /* ~Кто ты такой?~ */ GOTO 19
  IF ~~ THEN REPLY #30643 /* ~Кем был другой заключенный?~ */ GOTO 21
  IF ~~ THEN REPLY #30644 /* ~Ты случайно не видел, тут никакой монах не пробегал?~ */ GOTO 22
END

IF ~~ THEN BEGIN 19 // from: 18.0 23.0
  SAY #30645 /* ~Меня зовут Джаспер Банфф. Я служил в этом месте, когда оно было посвящено Темпусу, пока меня с моими собратьями не призвали присоединиться к аватаре нашего бога в Баттлдейле.~ [RSW123] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #30646 /* ~Вернувшись, я увидел, что монахи Темной Луны убили всех, кто оставался здесь и провозгласили этот храм в честь своей темной богини. Прежде чем я успел сбежать с этими скверными новостями, они схватили меня.~ [RSW124] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 18.1 23.1
  SAY #30647 /* ~Бассано был одним из монахов Темной Луны. Он сказал, что их предводитель, Гамаз, бросил его в клетку за какой-то незначительный проступок, но такой уловкой меня не обмануть. Он был шпионом, которому поручили выведать цель моего прихода сюда.~ [RSW125] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 18.2 23.2
  SAY #30648 /* ~Нет, ничего такого я не замечал. Но этих монахов Темной Луны не часто можно увидеть или услышать. В тенях они молчаливы и незаметны.~ [RSW126] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 20.0 21.0 22.0
  SAY #30649 /* ~Если тебе больше не нужна никакая информация, я должен рассказать своим собратьям о злодеяниях, совершенных против нас монахами Темной Луны.~ [RSW127] */
  IF ~~ THEN REPLY #30642 /* ~Кто ты такой?~ */ GOTO 19
  IF ~~ THEN REPLY #30643 /* ~Кем был другой заключенный?~ */ GOTO 21
  IF ~~ THEN REPLY #30644 /* ~Ты случайно не видел, тут никакой монах не пробегал?~ */ GOTO 22
  IF ~~ THEN REPLY #30653 /* ~Это всё, что мне надо было знать.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.3
  SAY #30654 /* ~Во имя Сокрушителя Врагов, мы должны отомстить этим монахам Темной Луны... если, конечно, ты оставишь кого-то из них в живых. Удачи тебе, <GIRLBOY>.~ [RSW128] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #30617 /* ~Пока что ни у кого не хватило смелости открыть клетку.~ [RSW104] */
  IF ~~ THEN EXTERN ~RSBASSAN~ 0
END

IF ~~ THEN BEGIN 26 // from:
  SAY #30619 /* ~После того, как мы расскажем тебе правила, магия клеток даст нам знать, какая из них активирует ловушку, но та же самая сила заставит одного из нас говорить правду, а другого — врать.~ [RSW106] */
  IF ~~ THEN EXTERN ~RSBASSAN~ 1
END

IF ~~ THEN BEGIN 27 // from:
  SAY #30621 /* ~А САМОЕ сложное то, что пока не начнется загадка, мы сами не знаем, кто из нас будет врать, а кто — говорить правду.~ [RSW108] */
  IF ~~ THEN EXTERN ~RSBASSAN~ 4
END
