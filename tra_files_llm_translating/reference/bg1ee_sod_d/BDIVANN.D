// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIVANN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIVANN~

IF ~  GlobalLT("bd_plot","global",145)
~ THEN BEGIN 0 // from:
  SAY #35660 /* ~Назови себя!~ */
  IF ~~ THEN REPLY #35661 /* ~Меня зовут <CHARNAME>. По какому праву вы перекрыли проход по Торговому Пути?~ */ DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDWILHM~ 1
  IF ~~ THEN REPLY #35662 /* ~Поверь, ты не захочешь это знать.~ */ DO ~SetGlobal("bd_plot","global",145)
~ EXTERN ~BDWILHM~ 1
  IF ~~ THEN REPLY #35663 /* ~Спасите<PRO_SONDAUGHTER> Врат Балдура. Если ты не дашь мне пройти, готовься к печальному исходу.~ */ DO ~SetGlobal("bd_plot","global",145)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #35664 /* ~Спасите<PRO_SONDAUGHTER>?.. Но ты не долж... О, боги!~ */
  IF ~~ THEN EXTERN ~BDWILHM~ 2
END

IF ~  Global("bd_plot","global",155)
~ THEN BEGIN 2 // from:
  SAY #60188 /* ~Мост рухнул, дьявол бы его побрал!~ [BD60188] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",156)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #64918 /* ~Это наш шанс доказать верность Каэлар. Ей нужен герой Врат Балдура - быстрее заблокируйте его отступление!~ [BD64918] */
  IF ~~ THEN DO ~StartCutSceneMode()
SmallWait(5)
ActionOverride("bdcrus13",ForceSpellPointRES("bdwforce",[3780.1110]))
SmallWait(30)
CreateVisualEffect("SPFLESHS",[3540.1135])
CreateVisualEffect("SPFLESHS",[3625.1195])
SmallWait(10)
AmbientActivate("force_wall",TRUE)
CloseDoor("force_wall_door")
SmallWait(5)
DisplayStringHead("bdcrus12",60189)
SetGlobalTimer("bd_caelar_timer","bd1000",THREE_ROUNDS)
SmallWait(20)
DestroyItem("minhp1")
ActionOverride("bdcrus13",DestroyItem("minhp1"))
ActionOverride("bdcrus10",Enemy())
ActionOverride("bdcrus11",Enemy())
ActionOverride("bdcrus12",Enemy())
ActionOverride("bdcrus13",Enemy())
ActionOverride("bdcrus14",Enemy())
Enemy()
EndCutSceneMode()
~ EXIT
END

IF ~  GlobalGT("bd_plot","global",169)
Global("bd_crusaders_leave","bd1000",0)
~ THEN BEGIN 4 // from:
  SAY #64778 /* ~Ты слышал Сияющую Леди, <CHARNAME>. Ты знаешь, что наше дело праведное.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #64779 /* ~В наших рядах всегда найдётся ещё одно место, <CHARNAME>. Присоединяйся к нам, нам нужны такие, как ты. С тобой даже Ад нас не остановит.~ */
  IF ~~ THEN REPLY #64780 /* ~Я не могу свернуть со своего пути также, как она со своего.~ */ GOTO 6
  IF ~~ THEN REPLY #64781 /* ~Я мог бы подумать над этим, если бы Каэлар не делала попыток меня убить... или что это было.~ */ GOTO 6
  IF ~~ THEN REPLY #64782 /* ~Нет, но не бойся. Твоя Леди присоединится к тебе В СМЕРТИ очень скоро.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #64783 /* ~Твоё чувство долга дает тебе силу, как нам наша Леди. Это редкое качество в наше время.~ */
  IF ~~ THEN REPLY #64784 /* ~Служить Каэлар - безумие, а не сила. Возвращайтесь к своей прежней жизни, а не умирайте ради неё.~ */ GOTO 8
  IF ~~ THEN REPLY #64785 /* ~Я никому не служу.~ */ GOTO 8
  IF ~~ THEN REPLY #64786 /* ~Одним освободителем меньше - Каэлар слабее. Ты готов умереть? ~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.2 6.2
  SAY #64787 /* ~Во имя Каэлар, СДОХНИ!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0 6.1
  SAY #64788 /* ~Ты слышал слова Леди, но ничего не понял. Раскрой глаза, пока не стало слишком поздно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_crusaders_leave","bd1000",1)
~ EXIT
END
