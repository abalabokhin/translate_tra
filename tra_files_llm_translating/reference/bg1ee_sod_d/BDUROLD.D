// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDUROLD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDUROLD~

IF ~  OR(2)
!Dead("bdtherli")
CombatCounter(1)
~ THEN BEGIN 0 // from:
  SAY #71333 /* ~Мы пленники. Помогите нам!~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~  Dead("bdtherli")
CombatCounter(0)
~ THEN BEGIN 1 // from:
  SAY #71296 /* ~Ты... герой Врат Балдура, да? Спасибо тебе. Освободители не слишком любезны с пленными, и мы бы не продержались долго.~ */
  IF ~~ THEN REPLY #71297 /* ~Рад помочь.~ */ GOTO 2
  IF ~~ THEN REPLY #71298 /* ~Тогда идите. Коалиция защитит вас. ~ */ GOTO 2
  IF ~~ THEN REPLY #71299 /* ~У них есть чем поживиться. Это касается всех.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #71300 /* ~Ты прибыл с Коалицией? Скажи, не знаешь ли ты жрицу Темпуса, идущую с ними? Её имя... Мижена.~ */
  IF ~  !Dead("bdmizhen")
Global("bd_mizhenas_father_quest","GLOBAL",1)
~ THEN REPLY #71301 /* ~Ты отец Мижены?~ */ GOTO 3
  IF ~  Dead("bdmizhen")
Global("bd_talked_to_mizhena","GLOBAL",1)
~ THEN REPLY #71302 /* ~Она погибла в битве.~ */ GOTO 9
  IF ~  Global("bd_talked_to_mizhena","GLOBAL",0)
~ THEN REPLY #71303 /* ~Понятия не имею, кто это.~ */ DO ~SetGlobal("bd_spoke_to_Mizhenas_father","GLOBAL",3)
~ GOTO 10
  IF ~  !Dead("bdmizhen")
Global("bd_talked_to_mizhena","GLOBAL",1)
Global("bd_mizhenas_father_quest","GLOBAL",0)
~ THEN REPLY #71304 /* ~Она была с Коалицией, когда я её видел последний раз.~ */ DO ~SetGlobal("bd_spoke_to_Mizhenas_father","GLOBAL",2)
~ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #71305 /* ~Да. Откуда ты можешь меня знать? ~ */
  IF ~~ THEN REPLY #71306 /* ~Мижена попросила найти тебя.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #71307 /* ~Это похоже на неё. Она всегда тряслась надо мной с тех пор, как умерла её мать, как будто я не был солдатом всю свою жизнь.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #71308 /* ~Приятно знать, что она всё ещё беспокоится. Между нами... не всё было гладко, но я стараюсь.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71309 /* ~Не мог бы ты сказать ей, что я в порядке. Скажи, что я... горжусь тем, чего она достигла и надеюсь вскоре её увидеть. Мы сможем порассказать армейские истории под кружку эля.~ */
  IF ~~ THEN REPLY #71363 /* ~Конечно. Прощай.~ */ DO ~SetGlobal("bd_spoke_to_Mizhenas_father","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #71364 /* ~Я уверен, она будет рада услышать об этом от тебя самого. Прощай.~ */ DO ~SetGlobal("bd_spoke_to_Mizhenas_father","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #71365 /* ~Думаю, нет. Последователь Темпуса гордится тем, что исхудал в клетке? Ты мне противен и не доживешь до конца дня.~ */ DO ~SetGlobal("bd_spoke_to_Mizhenas_father","GLOBAL",1)
~ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1 8.0 8.1 9.0
  SAY #71310 /* ~Прощай, Герой, и пусть Темпус следит за тобой.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
ActionOverride("bdpris01",EscapeArea())
ActionOverride("bdpris02",EscapeArea())
ActionOverride("bdpris03",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  OR(2)
Global("bd_mizhenas_father_quest","GLOBAL",1)
Global("bd_talked_to_mizhena","GLOBAL",1)
Dead("bdmizhen")
~ THEN DO ~AddJournalEntry(71327,QUEST_DONE)
AddexperienceParty(5000)
ActionOverride("bdpris01",EscapeArea())
ActionOverride("bdpris02",EscapeArea())
ActionOverride("bdpris03",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  Global("bd_mizhenas_father_quest","GLOBAL",1)
!Dead("bdmizhen")
~ THEN DO ~AddJournalEntry(71325,QUEST)
AddexperienceParty(5000)
ActionOverride("bdpris01",EscapeArea())
ActionOverride("bdpris02",EscapeArea())
ActionOverride("bdpris03",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.3
  SAY #71311 /* ~Так моя дочь жива. Темпус... неожиданно милосерден сегодня. ~ */
  IF ~~ THEN REPLY #71363 /* ~Конечно. Прощай.~ */ GOTO 7
  IF ~~ THEN REPLY #71366 /* ~Боги часто непостоянны, но иногда это оборачивается нам к лучшему. Прощай.~ */ GOTO 7
  IF ~~ THEN REPLY #71367 /* ~Милосердие для слабаков. Темпус не может быть доволен тем, что тебя держал в клетке этот сброд. Ты не найдёшь пощады от моей руки.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 2.1
  SAY #71312 /* ~Ах. Темпус требует свою дань, как всегда. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 2.2
  SAY #71313 /* ~Конечно. Я постараюсь поискать самостоятельно. Спасибо, Герой.~ */
  IF ~~ THEN DO ~AddexperienceParty(5000)
ActionOverride("bdpris01",EscapeArea())
ActionOverride("bdpris02",EscapeArea())
ActionOverride("bdpris03",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 6.2 8.2
  SAY #71368 /* ~Я был в плену и безоружен, но я не уклонюсь от битвы! ТЕМПУС!~ */
  IF ~~ THEN DO ~ActionOverride("bdpris01",EscapeArea())
ActionOverride("bdpris02",EscapeArea())
ActionOverride("bdpris03",EscapeArea())
Enemy()
~ EXIT
END
