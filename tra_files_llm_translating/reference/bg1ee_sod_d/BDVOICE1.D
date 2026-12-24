// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVOICE1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVOICE1~

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #51578 /* ~ВЫ ВОССТАНОВИЛИ ИКОНУ ТЕМПУСА. ЛОРД БИТВ БЛАГОСКЛОННЕН К ВАМ.~ [BD51578] */
  IF ~~ THEN REPLY #51579 /* ~Я склоняюсь перед Темпусом.~ */ EXTERN ~BDKJARVA~ 8
  IF ~~ THEN REPLY #51580 /* ~Не меня стоит благодарить. На самом деле эти двое здесь, Кьярван и Квинг, сделали эту работу.~ */ EXTERN ~BDKJARVA~ 8
  IF ~~ THEN REPLY #51581 /* ~Я с гордостью стою перед божьим оком.~ */ EXTERN ~BDKJARVA~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51583 /* ~ВЫ НА ПОРОГЕ БИТВЫ. ВЫ ДУМАЕТЕ, ЧТО ПОБЕДИТЕ?~ [BD51583] */
  IF ~~ THEN REPLY #51584 /* ~Моя сторона определённо победит.~ */ EXTERN ~BDQING~ 5
  IF ~~ THEN REPLY #51585 /* ~Не могу знать. Успех зависит от многих факторов - воля богов один из них.~ */ EXTERN ~BDQING~ 5
  IF ~~ THEN REPLY #51586 /* ~Любая сила, благословленная моей поддержкой, победит. В этом нет сомнений.~ */ EXTERN ~BDQING~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51588 /* ~ПРОСИТЕ И ВЫ ПОДВЕРГНЕТЕСЬ ИСПЫТАНИЮ. ПРЕТЕНДУЙТЕ НА ПОБЕДУ И ТЕМПУС ПРЕДОСТАВИТ СВОЮ ПОМОЩЬ.~ [BD51588] */
  IF ~~ THEN REPLY #51589 /* ~Я бы хотел быть подвергнут испытанию.~ */ EXTERN ~BDKJARVA~ 9
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #51590 /* ~Подвергнетесь испытанию? Как именно?~ */ EXTERN ~BDGLINTJ~ 223
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #51590 /* ~Подвергнетесь испытанию? Как именно?~ */ GOTO 3
  IF ~~ THEN REPLY #51591 /* ~Я не хочу, чтобы я был подвергнут.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #51592 /* ~ИСПЫТАНИЕ БИТВОЙ. ЭТО ПУТЬ ТЕМПУСА.~ [BD51592] */
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #51589 /* ~Я бы хотел быть подвергнут испытанию.~ */ EXTERN ~BDMKHIIJ~ 152
  IF ~  !IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #51589 /* ~Я бы хотел быть подвергнут испытанию.~ */ EXTERN ~BDKJARVA~ 9
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN REPLY #59506 /* ~Тогда давай. <CHARNAME> покажет кому-то, на что он способен!~ */ EXTERN ~BDCORWIJ~ 323
  IF ~  !IsValidForPartyDialogue("Corwin")
~ THEN REPLY #59506 /* ~Тогда давай. <CHARNAME> покажет кому-то, на что он способен!~ */ EXTERN ~BDKJARVA~ 9
  IF ~~ THEN REPLY #51591 /* ~Я не хочу, чтобы я был подвергнут.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.3 3.4
  SAY #51593 /* ~БЫТЬ ПО СЕМУ.~ [BD51593] */
  IF ~~ THEN DO ~AddJournalEntry(61877,QUEST_DONE)
AddexperienceParty(6000)
SetGlobal("BD_FOEHAMMER_BLESSING","GLOBAL",2)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #51595 /* ~ПРИГОТОВСЯ К ВЫЗОВУ МОЛОТА ВРАГА.~ [BD51595] */
  IF ~~ THEN DO ~SetGlobal("BD_FOEHAMMER_BLESSING","GLOBAL",2)
ChangeSpecifics("bdqing",HOSTILES3)
ChangeSpecifics("bdkjarva",HOSTILES3)
CreateVisualEffect("CALLLIGH",[1761.945])
PlaySound("Tra_22")
CreateCreature("BDSENTRY",[1761.945],SEE)
ActionOverride("bdqing",Attack("BDSENTRY"))
ActionOverride("bdkjarva",Attack("BDSENTRY"))
DestroySelf()
~ EXIT
END
