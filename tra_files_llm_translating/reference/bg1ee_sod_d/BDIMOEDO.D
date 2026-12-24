// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDIMOEDO.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDIMOEDO~

IF ~  Global("bd_child_plot","bd0120",7)
OR(2)
!Range("bdkorlas",15)
Dead("bdkorlas")
~ THEN BEGIN 0 // from:
  SAY #46190 /* ~Ты закончил?~ */
  IF ~  IsValidForPartyDialogue("faldorn")
~ THEN REPLY #46191 /* ~Имоен? Я думал, ты останешься с Кулаком.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDFALDOJ~ 3
  IF ~  !IsValidForPartyDialogue("faldorn")
~ THEN REPLY #46191 /* ~Имоен? Я думал, ты останешься с Кулаком.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ GOTO 2
  IF ~~ THEN REPLY #46192 /* ~Боги, я надеюсь на это. Не могу дождаться когда выйду из этого мавзолея.~ */ DO ~SetGlobal("bd_child_plot","bd0120",9)
~ GOTO 4
  IF ~~ THEN REPLY #57783 /* ~Пока нет. Я хочу убедиться, что ничего тут не пропустил.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ GOTO 1
  IF ~~ THEN REPLY #46193 /* ~Да, хотя от тебя было мало помощи.~ */ DO ~SetGlobal("bd_child_plot","bd0120",9)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #57784 /* ~Мы этого не хотим. Я подожду тебя здесь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #46194 /* ~Я передумала.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_child_plot","bd0120",8)
~ THEN BEGIN 3 // from:
  SAY #46195 /* ~УМРИ!~ */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",10)
AddJournalEntry(59574,QUEST_DONE)
ChangeAnimation("bddoppgr")
~ EXIT
  IF ~  IsValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("bd_child_plot","bd0120",10)
~ EXTERN ~BDRASAAJ~ 4
END

IF ~~ THEN BEGIN 4 // from: 0.2 0.4
  SAY #46197 /* ~Давайте же отправимся в путь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_child_plot","bd0120",9)
~ THEN BEGIN 5 // from:
  SAY #46198 /* ~Ты не должен был поворачиваться ко мне спиной, дурак!~ */
  IF ~~ THEN DO ~SetGlobal("bd_child_plot","bd0120",10)
AddJournalEntry(59574,QUEST_DONE)
ChangeAnimation("bddoppgr")
~ EXIT
  IF ~  IsValidForPartyDialogue("edwin")
~ THEN DO ~SetGlobal("bd_child_plot","bd0120",10)
~ EXTERN ~BDEDWINJ~ 1
END

IF ~  Global("bd_child_plot","bd0120",7)
Range("bdkorlas",15)
!Dead("bdkorlas")
~ THEN BEGIN 6 // from:
  SAY #46200 /* ~Закончили?~ */
  IF ~  IsValidForPartyDialogue("ajantis")
~ THEN REPLY #46201 /* ~Имоен? Что ты тут делаешь? Ты должна быть с Кулаком. Тебе, конечно, не стоило остваться одной с этим злодеем.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDAJANTJ~ 5
  IF ~  !IsValidForPartyDialogue("ajantis")
~ THEN REPLY #46201 /* ~Имоен? Что ты тут делаешь? Ты должна быть с Кулаком. Тебе, конечно, не стоило остваться одной с этим злодеем.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDKORLAS~ 13
  IF ~~ THEN REPLY #46202 /* ~Корлаз. Ты согласилась сдаться Пламенному Кулаку. Так ты выполняешь свои обещания?~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDKORLAS~ 15
  IF ~~ THEN REPLY #46203 /* ~Что это значит? Вы должны быть с Пламенным Кулаком - вы оба.~ */ DO ~SetGlobal("bd_child_plot","bd0120",8)
~ EXTERN ~BDKORLAS~ 15
END

IF ~~ THEN BEGIN 7 // from:
  SAY #57787 /* ~Лучше бы ты повернулся ко мне спиной - было бы легче для нас всех. Корлаз, убей их!~ */
  IF ~~ THEN DO ~ActionOverride("bdkorlas",Enemy())
AddJournalEntry(59575,QUEST_DONE)
ChangeAnimation("bddoppgr")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 9.0
  SAY #46209 /* ~Я получишь свою свободу - Умри!~ */
  IF ~~ THEN DO ~ActionOverride("bdkorlas",Enemy())
AddJournalEntry(59575,QUEST_DONE)
ChangeAnimation("bddoppgr")
~ EXIT
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 11
END

IF ~~ THEN BEGIN 9 // from:
  SAY #46213 /* ~Всё в порядке. Всё будет в порядке...~ */
  IF ~~ THEN GOTO 8
END
