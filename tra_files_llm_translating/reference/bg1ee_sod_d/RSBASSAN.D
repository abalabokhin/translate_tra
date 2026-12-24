// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSBASSAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSBASSAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #30618 /* ~Ты сможешь освободить нас обоих, отрыв нужную клетку первой. Я лично буду очень признателен тебе за это.~ [RSW105] */
  IF ~~ THEN EXTERN ~RSJASPER~ 26
END

IF ~~ THEN BEGIN 1 // from:
  SAY #30620 /* ~Сложность в том, что ты можешь задать только один вопрос.~ [RSW107] */
  IF ~~ THEN EXTERN ~RSJASPER~ 27
END

IF ~~ THEN BEGIN 2 // from:
  SAY #30609 /* ~Откроешь не ту клетку, и все погибнут ужасной смертью!~ [RSW101] */
  IF ~~ THEN REPLY #30610 /* ~И вы не знаете, какая клетка активирует ловушку?~ */ EXTERN ~RSJASPER~ 1
  IF ~~ THEN REPLY #30611 /* ~Кто вы оба такие?~ */ EXTERN ~RSJASPER~ 1
  IF ~~ THEN REPLY #30612 /* ~Кто посадил вас в эти клетки?~ */ EXTERN ~RSJASPER~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #30614 /* ~Как только кто-то из нас ответит на вопрос, клетка поразит взрывом всех, кто находится в помещении.~ [RSW103] */
  IF ~~ THEN REPLY #30615 /* ~Я не верю ни единому слову.~ */ EXTERN ~RSJASPER~ 25
  IF ~~ THEN REPLY #30616 /* ~Раз это правда, почему вы еще не погибли?~ */ EXTERN ~RSJASPER~ 25
END

IF ~~ THEN BEGIN 4 // from:
  SAY #30622 /* ~И как только кто-то из нас ответит на твой вопрос, клетки не позволят нам больше говорить с тобой, пока ты не откроешь одну из них.~ [RSW109] */
  IF ~~ THEN REPLY #30623 /* ~Ладно, это будет несложно.~ */ EXIT
  IF ~~ THEN REPLY #30624 /* ~Даже не знаю, всё это звучит сложновато.~ */ EXIT
  IF ~~ THEN REPLY #30625 /* ~Подсказывайте, как правильно сформулировать вопрос?~ */ EXIT
  IF ~~ THEN REPLY #30626 /* ~Забудьте. Можете оба сгнить в этих клетках.~ */ EXIT
END

IF ~  Global("ohprisoner","oh3020",1)
~ THEN BEGIN 5 // from:
  SAY #31191 /* ~Задай мне правильный вопрос и освободи нас обоих.~ [RSW111] */
  IF ~  Global("ohbassano_trapped","oh3020",1)
~ THEN REPLY #30628 /* ~Твоя клетка активирует ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 6
  IF ~  Global("ohbassano_trapped","oh3020",0)
~ THEN REPLY #30628 /* ~Твоя клетка активирует ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 13
  IF ~  Global("ohbassano_trapped","oh3020",1)
~ THEN REPLY #30629 /* ~Ловушка активируется другой клеткой?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 7
  IF ~  Global("ohbassano_trapped","oh3020",0)
~ THEN REPLY #30629 /* ~Ловушка активируется другой клеткой?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 14
  IF ~  Global("ohbassano_trapped","oh3020",1)
~ THEN REPLY #30630 /* ~Какую из этих клеток, по словам другого заключенного можно безопасно открыть?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 15
  IF ~  Global("ohbassano_trapped","oh3020",0)
~ THEN REPLY #30630 /* ~Какую из этих клеток, по словам другого заключенного можно безопасно открыть?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 8
  IF ~  Global("ohbassano_trapped","oh3020",1)
~ THEN REPLY #30631 /* ~Если я спрошу другого заключенного, он скажет мне правду?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 9
  IF ~  Global("ohbassano_trapped","oh3020",0)
~ THEN REPLY #30631 /* ~Если я спрошу другого заключенного, он скажет мне правду?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 16
  IF ~  Global("ohbassano_trapped","oh3020",1)
CheckStatLT(Player1,14,INT)
~ THEN REPLY #30632 /* ~Какую из этих клеток можно открыть, НЕ активировав ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 10
  IF ~  Global("ohbassano_trapped","oh3020",0)
CheckStatLT(Player1,14,INT)
~ THEN REPLY #30632 /* ~Какую из этих клеток можно открыть, НЕ активировав ловушку?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 17
  IF ~  Global("ohbassano_trapped","oh3020",1)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #30633 /* ~Ты врешь мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 11
  IF ~  Global("ohbassano_trapped","oh3020",0)
CheckStatLT(Player1,10,INT)
~ THEN REPLY #30633 /* ~Ты врешь мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 18
  IF ~  Global("ohbassano_trapped","oh3020",1)
CheckStatLT(Player1,6,INT)
~ THEN REPLY #30634 /* ~Другой заключенный врет мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 12
  IF ~  Global("ohbassano_trapped","oh3020",0)
CheckStatLT(Player1,6,INT)
~ THEN REPLY #30634 /* ~Другой заключенный врет мне?~ */ DO ~SetGlobal("ohprisoner","oh3020",2)
~ GOTO 19
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 6 // from: 5.0
  SAY #31192 /* ~Да.~ [RS113C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 7 // from: 5.2
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 8 // from: 5.5
  SAY #31194 /* ~Другую клетку.~ [RSW114D] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 9 // from: 5.6
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 10 // from: 5.8
  SAY #31194 /* ~Другую клетку.~ [RSW114D] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 11 // from: 5.10
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 12 // from: 5.12
  SAY #31192 /* ~Да.~ [RS113C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 13 // from: 5.1
  SAY #31192 /* ~Да.~ [RS113C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 14 // from: 5.3
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 15 // from: 5.4
  SAY #31195 /* ~Мою клетку.~ [RS114C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 16 // from: 5.7
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 17 // from: 5.9
  SAY #31195 /* ~Мою клетку.~ [RS114C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 18 // from: 5.11
  SAY #31193 /* ~Нет.~ [RS112C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~  Global("ohprisoner","oh3020",2)
~ THEN BEGIN 19 // from: 5.13
  SAY #31192 /* ~Да.~ [RS113C] */
  IF ~~ THEN DO ~SetGlobal("ohprisoner","oh3020",3)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #30640 /* ~Это нереально. Теперь, когда я освободился из своей клетки, вы больше никогда меня не увидите.~ [RS_30640] */
  IF ~~ THEN DO ~ApplySpell(Myself,WIZARD_IMPROVED_INVISIBILITY)
SmallWait(15)
JumpToPoint([1596.1906])
SetGlobal("ohprisoner","oh3020",5)
~ EXTERN ~RSJASPER~ 18
END
