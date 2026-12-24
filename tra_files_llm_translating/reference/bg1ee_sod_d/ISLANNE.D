// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ISLANNE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ISLANNE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #24079 /* ~Тебе удалось зайти далеко и увидеть многое... но не всем суждено остаться... я предлагаю тебе уйти... не тревожь больше духов... оставь это место и безумие, заключенное в нём... твой мир наверху... глубины принадлежат мертвым, которые не отпустят тебя...~ */
  IF ~~ THEN REPLY #24085 /* ~Добрый дух, ты можешь унести меня из этого места? Я принимаю твое предложение.~ */ GOTO 1
  IF ~~ THEN REPLY #24087 /* ~Спасибо, но я пока что останусь.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #24080 /* ~Возвращайся к небу и свету... призрак неудач останется здесь... мой сильный, упрямый Дурлаг... пусть спадет груз прошедших лет... так же быстро, как я отправлю это дитя...~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("bd_dur_exit","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("dtower",TRUE)
DialogueInterrupt(TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #24081 /* ~Свет зовет... ты не идешь... ты еще упрямее моего Дурлага... я отправлю тебя, когда захочешь... хотела бы я так же легко снять бремя с его плеч...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Dead("DeathK")
~ THEN BEGIN 3 // from:
  SAY #24082 /* ~Здесь ощущалось присутствие... но его больше нет... тебе удалось убить того, кого не должно было быть здесь... другого нарушителя, что пришел взять не свое... он отступил, как и должно было произойти... Если бы это помогло унять горе... он упрям, мой Дурлаг... это место изменится со временем... скорбь не будет длиться вечно... ты можешь уйти, когда захочешь, я унесу тебя отсюда...~ */
  IF ~~ THEN REPLY #24086 /* ~Да, больше мне здесь делать нечего. Отправь меня на поверхность.~ */ GOTO 1
  IF ~~ THEN REPLY #24088 /* ~Нет, я еще не хочу уходить.~ */ GOTO 2
END
