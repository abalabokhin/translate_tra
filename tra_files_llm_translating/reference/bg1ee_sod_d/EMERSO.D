// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : EMERSO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~EMERSO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  Global("SpokeToEmerson","GLOBAL",0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #766 /* ~Итак, ты хочешь попасть в шахты? Что ж, не вижу в этом ничего плохого. Более того, помощь нам бы очень пригодилась. Проблемы были на нижнем уровне, там мы потеряли нескольких рабочих. Оставшиеся говорят, там внизу что-то двигается, но кто знает наверняка? Земля много чего скрывает в себе.~ */
  IF ~~ THEN DO ~SetGlobal("EmersonPermission","GLOBAL",1)
SetGlobal("SpokeToEmerson","GLOBAL",1)
EraseJournalEntry(26839)
EraseJournalEntry(31444)
AddJournalEntry(31445,QUEST)
~ UNSOLVED_JOURNAL #27042 /* ~Исследование шахт Нашкеля
Эмерсон разрешил мне осмотреть шахты Нашкеля. Хотя, он и сам не знает, что происходит там внизу.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  Global("SpokeToEmerson","GLOBAL",0)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
~ THEN BEGIN 1 // from:
  SAY #767 /* ~На самом деле, мне не нужны отважные тупицы, типа тебя, разгуливающие по моим шахтам. Особенно такие, которые думают, что могут попасть всюду, не спрашивая на это разрешения! Хм! У тебя есть ровно один день. Если я увижу тебя после этого, заставлю вырыть новый ствол шахты! Понятно?! Отлично!~ */
  IF ~~ THEN DO ~SetGlobal("EmersonPermission","GLOBAL",1)
SetGlobal("SpokeToEmerson","GLOBAL",1)
EraseJournalEntry(26839)
EraseJournalEntry(31444)
AddJournalEntry(31445,QUEST)
~ UNSOLVED_JOURNAL #27043 /* ~Исследование шахт Нашкеля
Эмерсон дал мне один день, чтобы исследовать шахты Нашкеля. Хотя я не думаю, что потом он спустит на меня свою стражу. Похоже, там внизу есть более опасные вещи, о которых стоит волноваться.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 even though they appear after this state */
~  Global("SpokeToEmerson","GLOBAL",1)
GlobalLT("CHAPTER","GLOBAL",3)
~ THEN BEGIN 2 // from:
  SAY #6133 /* ~Надеюсь, исследование шахт продвигается.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  Global("SpokeToEmerson","GLOBAL",1)
GlobalGT("CHAPTER","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #6134 /* ~Тебе и вправду удалось добиться успеха. Желаю удачи в путешествиях.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #6135 /* ~Как твой хороший друг, я могу рассказать тебе кое-что: в шахтах завелись какие-то собакоподобные существа, которые убивают моих работников. Тебе нужно остановить их!~ */
  IF ~~ THEN DO ~SetGlobal("EmersonPermission","GLOBAL",1)
SetGlobal("SpokeToEmerson","GLOBAL",1)
EraseJournalEntry(31444)
AddJournalEntry(31445,QUEST)
~ UNSOLVED_JOURNAL #27044 /* ~Исследование шахт Нашкеля
Под воздействием очарования бригадир шахт Нашкеля заявил, что какие-то «собакоподобные» существа доставляют проблемы на нижних уровнях.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #5 ~  Global("SpokeToEmerson","GLOBAL",3)
~ THEN BEGIN 5 // from:
  SAY #8982 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END
