// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDYESTIM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDYESTIM~

IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN BEGIN 0 // from:
  SAY #48185 /* ~Аааа... АААА!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd302_uncommon_cold","global",1)
~ THEN BEGIN 1 // from:
  SAY #48186 /* ~Аааа... АААА! Так... больно. Везде БОЛИТ... АААУЧ!~ */
  IF ~  !CheckStatGT(Player1,14,INT)
!Class(Player1,CLERIC_ALL)
!Class(Player1,DRUID_ALL)
~ THEN REPLY #48187 /* ~Спокойно. Я тут, чтобы помочь. Дай-ка я осмотрю тебя.~ */ DO ~SetGlobal("bd_patient_yestimell","global",1)
~ GOTO 4
  IF ~  OR(3)
CheckStatGT(Player1,14,INT)
Class(Player1,CLERIC_ALL)
Class(Player1,SHAMAN)
~ THEN REPLY #48187 /* ~Спокойно. Я тут, чтобы помочь. Дай-ка я осмотрю тебя.~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ GOTO 2
  IF ~  !Class(Player1,SHAMAN)
Class(Player1,DRUID_ALL)
~ THEN REPLY #48187 /* ~Спокойно. Я тут, чтобы помочь. Дай-ка я осмотрю тебя.~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
SetGlobal("bd_sdd302_rat_hunt","global",1)
~ GOTO 3
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #48188 /* ~Постарайся не двигаться, чтобы Викония смогла тебя осмотреть.~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDVICONJ~ 140
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #48189 /* ~Мы здесь, чтобы помочь. Глинт собирается осмотреть тебя, хорошо?~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDGLINTJ~ 213
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48190 /* ~Джахейра, что ты думаешь об этом?~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
SetGlobal("bd_sdd302_rat_hunt","global",1)
~ EXTERN ~BDJAHEIJ~ 93
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #48192 /* ~Минск, похоже, у тебя есть что сказать.~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
SetGlobal("bd_sdd302_rat_hunt","global",1)
~ EXTERN ~BDMINSCJ~ 119
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN REPLY #61462 /* ~А ты что думаешь, Корвин?~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
SetGlobal("bd_sdd302_rat_hunt","global",1)
~ EXTERN ~BDCORWIJ~ 204
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #61463 /* ~Скажи, что ты об этом думаешь, М'Кхиин.~ */ DO ~SetGlobal("bd_patient_yestimell","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDMKHIIJ~ 119
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #48193 /* ~Аааа....~ */
  IF ~~ THEN REPLY #48194 /* ~Я вижу, что тебе больно, но ты также взволнован. Мне нужно, чтобы ты успокоился. Дыши медленно и глубоко.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #61464 /* ~Стон...~ */
  IF ~~ THEN REPLY #61465 /* ~Я бы сказал, что ты испытываешь боль и становишься чересчур перевозбужденным. Я видел подобное у больных лесных крыс - они вели себя так же перед тем как напасть. Успокойся. Дыши медленно и глубоко.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #48210 /* ~Нет... НЕТ!~ */
  IF ~~ THEN REPLY #48211 /* ~Потерпи, друг. Я сделаю всё, что в моих силах, чтобы помочь тебе.~ */ GOTO 5
  IF ~~ THEN REPLY #48212 /* ~Я вернусь, когда буду больше знать об этой чуме. А пока постарайся сдерживать свои стоны.~ */ GOTO 5
  IF ~~ THEN REPLY #48213 /* ~Прояви хоть немного достоинства, солдат. Терпи свою боль молча.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0 4.1 4.2
  SAY #48216 /* ~Аааа... АААА!~ */
  IF ~~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
Polymorph(FIGHTER_MALE_HUMAN)
ChangeAIScript("WTASIGHT",CLASS)
Enemy()
Attack([PC])
~ EXIT
END
