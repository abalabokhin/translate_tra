// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDZIDRAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDZIDRAN~

IF ~  Global("bd_sdd302_uncommon_cold","global",0)
~ THEN BEGIN 0 // from:
  SAY #69639 /* ~Ах-х-х.. помоги мне...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd302_uncommon_cold","global",1)
Global("bd_patient_zidrand","global",0)
~ THEN BEGIN 1 // from:
  SAY #48217 /* ~Уух... Пожалуйста, помогите мне...~ */
  IF ~  CheckStatLT(Player1,15,WIS)
!Class(Player1,CLERIC_ALL)
!Class(Player1,DRUID_ALL)
~ THEN REPLY #48218 /* ~Я попытаюсь. Минутку полежи спокойно, пока я осматриваю тебя.~ */ DO ~SetGlobal("bd_patient_zidrand","global",1)
~ GOTO 2
  IF ~  OR(3)
CheckStatGT(Player1,14,WIS)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
~ THEN REPLY #48223 /* ~Ты выглядишь намного хуже, чем другие. Также ты находишься в центре группы. Может это повлияло на твоё состояние?~ */ DO ~SetGlobal("bd_patient_zidrand","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ GOTO 2
  IF ~  IsValidForPartyDialogue("Viconia")
~ THEN REPLY #48219 /* ~Если не будешь двигаться, пока Викония будет осматривать тебя, мы, возможно, сможем сделать это.~ */ DO ~SetGlobal("bd_patient_zidrand","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDVICONJ~ 141
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #48220 /* ~Для этого мы и здесь. Просто постарайся не двигаться, пока Глинт будет осматривает тебя.~ */ DO ~SetGlobal("bd_patient_zidrand","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDGLINTJ~ 214
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48221 /* ~Мы попытаемся. Минутку полежи спокойно, пока Джахайра осматривает на тебя.~ */ DO ~SetGlobal("bd_patient_zidrand","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDJAHEIJ~ 94
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #61466 /* ~М'Кхиин? Можешь взглянуть на неё?~ */ DO ~SetGlobal("bd_patient_zidrand","global",2)
IncrementGlobal("bd_sdd302_death_count","global",-1)
~ EXTERN ~BDMKHIIJ~ 120
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #48236 /* ~Ухх... всё кружится...~ */
  IF ~~ THEN REPLY #48237 /* ~Не шевелись. Береги свои силы. Если повезёт, у меня скоро будет лекарство.~ */ GOTO 3
  IF ~~ THEN REPLY #48238 /* ~У меня обычно уходит несколько бутылок вина, чтобы впасть в такую кондицию. Держись и постарайся наслаждаться этим чувством. Я скоро вернусь.~ */ GOTO 3
  IF ~~ THEN REPLY #48239 /* ~Никого не заботит. Лежи смирно и молчи.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2
  SAY #48240 /* ~Ухх...~ */
  IF ~~ THEN DO ~AddJournalEntry(61436,QUEST)
AddJournalEntry(66967,QUEST)
~ EXIT
  IF ~  GlobalLT("bd_sdd302_patients_talked","bd3000",2)
~ THEN DO ~IncrementGlobal("bd_sdd302_patients_talked","bd3000",1)
AddJournalEntry(61436,QUEST)
~ EXIT
END

IF ~  GlobalGT("bd_patient_zidrand","global",0)
~ THEN BEGIN 4 // from:
  SAY #48240 /* ~Ухх...~ */
  IF ~~ THEN EXIT
END
