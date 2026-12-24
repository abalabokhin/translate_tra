// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXERRA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXERRA~

IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN BEGIN 0 // from:
  SAY #48161 /* ~Ах...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd302_uncommon_cold","global",1)
Global("bd_patient_xerra","global",0)
~ THEN BEGIN 1 // from:
  SAY #48162 /* ~Ух... как жарко. Такое чувство, что я в Пустыне Калим...~ */
  IF ~  CheckStatLT(Player1,15,INT)
!Class(Player1,DRUID_ALL)
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #48163 /* ~Не шевелись. Я здесь, чтобы помочь. Я просто собираюсь осмотреть тебя, хорошо?~ */ DO ~SetGlobal("bd_patient_xerra","global",1)
~ GOTO 2
  IF ~  OR(3)
CheckStatGT(Player1,14,INT)
Class(Player1,DRUID_ALL)
Class(Player1,CLERIC_ALL)
~ THEN REPLY #48168 /* ~Ты весь горишь. Нам нужно немедленно найти способ снять эту лихорадку.~ */ DO ~SetGlobal("bd_patient_xerra","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ GOTO 2
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #48164 /* ~Попытайся расслабиться. Викония собирается осмотреть тебя.~ */ DO ~SetGlobal("bd_patient_xerra","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDVICONJ~ 138
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #48165 /* ~Глинт здесь, чтобы попытаться помочь тебе в этом.~ */ DO ~SetGlobal("bd_patient_xerra","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDGLINTJ~ 212
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48166 /* ~Не шевелись, солдат. Я собираюсь попросить Джахейру осмотреть тебя.~ */ DO ~SetGlobal("bd_patient_xerra","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDJAHEIJ~ 92
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #61460 /* ~М'Кхиин, что ты думаешь?~ */ DO ~SetGlobal("bd_patient_xerra","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDMKHIIJ~ 118
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #61494 /* ~Как же жарко... Я горю, я горю...~ */
  IF ~~ THEN REPLY #48182 /* ~Держись, солдат. Я найду лекарство от этого.~ */ GOTO 3
  IF ~~ THEN REPLY #48183 /* ~Я всё ещё работаю над этим. Не уходи никуда, хорошо?~ */ GOTO 3
  IF ~~ THEN REPLY #48184 /* ~Прекрати ныть. У других дела обстоять ещё хуже, чем у тебя.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #48167 /* ~Ауч...~ */
  IF ~~ THEN DO ~AddJournalEntry(61434,QUEST)
AddJournalEntry(66967,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd302_patients_talked","bd3000",2)
~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
AddJournalEntry(61434,QUEST)
~ EXIT
END

IF ~  GlobalGT("bd_patient_xerra","global",0)
~ THEN BEGIN 4 // from:
  SAY #48181 /* ~Боги, помогите мне... ауч...~ */
  IF ~~ THEN EXIT
END
