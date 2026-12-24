// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSORALI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSORALI~

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
GlobalGT("bd_plot","global",415)
!Dead("bdpetsg2")
~ THEN BEGIN 0 // from:
  SAY #65726 /* ~Голем восстановлен и наносит серьёзный урон Освободительному походу. Победа у нас в руках!~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_soralis_dsc_journal","locals",0)
~ THEN DO ~SetGlobal("bd_soralis_dsc_journal","locals",1)
AddJournalEntry(66903,INFO)
~ EXIT
END

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
GlobalGT("bd_plot","global",415)
Dead("bdpetsg2")
~ THEN BEGIN 1 // from:
  SAY #65727 /* ~Освободители уничтожили голема! Бей их - без пощады!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
!GlobalGT("bd_plot","global",415)
~ THEN BEGIN 2 // from:
  SAY #44732 /* ~Хорошего тебе дня.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_soralis_dsc_journal","locals",0)
~ THEN DO ~SetGlobal("bd_soralis_dsc_journal","locals",1)
AddJournalEntry(66903,INFO)
~ EXIT
END

IF ~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 3 // from:
  SAY #66680 /* ~Они отступают! Внешний двор - наш!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_soralis_talk","global",0)
~ THEN BEGIN 4 // from:
  SAY #65702 /* ~Приветствую тебя, герой. Я Соралис, волшебник на службе Пламенного Кулака.~ */
  IF ~~ THEN REPLY #65703 /* ~Ты продаёшь вещи, Соралис?~ */ DO ~SetGlobal("bd_soralis_talk","global",1)
~ GOTO 5
  IF ~~ THEN REPLY #65704 /* ~Что именно ты делаешь в лагере?~ */ DO ~SetGlobal("bd_soralis_talk","global",1)
~ GOTO 5
  IF ~  Global("bd_125_bought_golem","global",1)
AreaCheck("bd1000")
See("bdpetsg")
!Dead("bdpetsg")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 8
  IF ~  Global("bd_125_bought_golem","global",1)
AreaCheck("bd7100")
See("bdpetsg2")
!Dead("bdpetsg2")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 8
  IF ~  Global("bd_125_bought_golem","global",1)
AreaCheck("bd3000")
See("bdpetsg2")
!Dead("bdpetsg2")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 11
  IF ~~ THEN REPLY #65705 /* ~Доброго дня. Мне надо идти.~ */ DO ~SetGlobal("bd_soralis_talk","global",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #65706 /* ~Я оказываю мистическую поддержку войскам и консультирую командиров по вопросам магии. Я не торговец, но если тебе нужно снаряжение, ты можешь поговорить с интендантом Белегармом. Доброго дня.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.5 7.3
  SAY #44732 /* ~Хорошего тебе дня.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
Global("bd_soralis_talk","global",1)
!AreaCheck("bd3000")
~ THEN BEGIN 7 // from:
  SAY #65707 /* ~Мне есть чем заняться, но я могу уделить тебе немного времени, если тебе что-то нужно.~ */
  IF ~  GlobalLT("bd_soralis_talk","global",2)
Global("bd_125_bought_golem","global",1)
AreaCheck("bd1000")
See("bdpetsg")
!Dead("bdpetsg")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 8
  IF ~  GlobalLT("bd_soralis_talk","global",2)
Global("bd_125_bought_golem","global",1)
AreaCheck("bd7100")
See("bdpetsg2")
!Dead("bdpetsg2")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 8
  IF ~  GlobalLT("bd_soralis_talk","global",2)
Global("bd_125_bought_golem","global",1)
AreaCheck("bd3000")
See("bdpetsg2")
!Dead("bdpetsg2")
~ THEN REPLY #65708 /* ~Что ты можешь сказать мне об этом големе?~ */ DO ~SetGlobal("bd_soralis_talk","global",2)
AddJournalEntry(66867,QUEST_DONE)
~ GOTO 11
  IF ~~ THEN REPLY #50124 /* ~Прямо сейчас ничего, спасибо.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 4.2 4.3 7.0 7.1
  SAY #65709 /* ~Это хорошо спроектированный образец, но плохо сделанный. Я бы сказал, что его хватит на один хороший бой. Если мы сможем сохранить его до Замка Драконьего Копья, он может оказаться бесценным в битве.~ */
  IF ~~ THEN REPLY #65710 /* ~Я не могу использовать его прямо сейчас?~ */ GOTO 9
  IF ~~ THEN REPLY #65711 /* ~Это может быть чрезвычайно полезным. Я оставлю его тебе.~ */ GOTO 10
  IF ~~ THEN REPLY #65712 /* ~Значит, это была не совсем бесполезная покупка.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #65713 /* ~Я бы не рекомендовал. Он может вырваться из-под твоего контроля или потратит свою силу бесполезно. По пути к Драконьему Копью я могу усилить его магией и сделать так, чтобы он не вырвался на свободу.~ */
  IF ~~ THEN REPLY #65714 /* ~Он может оказаться чрезвычайно полезным в большой битве. Я оставлю его у тебя.~ */ GOTO 10
  IF ~~ THEN REPLY #65715 /* ~Значит, это была не совсем бесполезная покупка.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.1 8.2 9.0 9.1
  SAY #65716 /* ~Когда мы достигнем Драконьего Копья, голем будет выглядеть намного лучше. Хорошая работа, герой.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_soralis_talk","global",2)
AreaCheck("bd3000")
~ THEN BEGIN 11 // from: 4.4 7.2
  SAY #65717 /* ~Голем был усилен, и присоединится к нам в бою, как только мы пойдем на Замок Драконьего Копья.~ */
  IF ~~ THEN EXIT
END
