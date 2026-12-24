// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNIS3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNIS3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  Global("EmersonPermission","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #764 /* ~Желаю тебе удачи там, <GIRLBOY>. Что бы ни было причиной всех неприятностей, мне бы не хотелось с этим столкнуться.~ */
  IF ~~ THEN DO ~SetGlobal("GuardMinePermission","GLOBAL",1)
ActionOverride("Amnish3",MoveToPoint([1361.762]))
ActionOverride("Amnish3",Face(SW))
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  Global("EmersonPermission","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #3314 /* ~Тебе, <GIRLBOY>, на самом деле нужно получить разрешение от Эмерсона, прежде чем входить в шахты. Он может сильно разозлиться, если кто-то самовольно будет бродить по его шахтам.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26839 /* ~Исследование шахт Нашкеля
Стражники у входа в шахты сказали, что прежде, чем они меня впустят, мне нужно встретиться с человеком по имени Эмерсон.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #5751 /* ~Эй, <GIRLBOY>, я знаю только, что в шахтах были неприятности, какие-то собакоподобные существа, как я слышал.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26840 /* ~Исследование шахт Нашкеля
Под воздействием очарования стражник сказал мне, что какие-то собакоподобные существа нападают на шахтеров на нижних уровнях.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8909 /* ~Не подходи! Я отлуплю тебя, вот увидишь!~ */
  IF ~~ THEN EXIT
END
