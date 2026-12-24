// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSHADOW.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSHADOW~

IF ~  NumTimesTalkedTo(0)
!CheckSpellState(Myself,SPECTACLES_QUEST)
~ THEN BEGIN 0 // from:
  SAY #45099 /* ~С-с-с-с-с...~ */
  IF ~~ THEN REPLY #45100 /* ~Ты меня понимаешь?~ */ GOTO 1
  IF ~~ THEN REPLY #45101 /* ~С-с-с-с?~ */ GOTO 1
  IF ~~ THEN REPLY #45102 /* ~Ах, злая тень. Именно то, что я хотел уничтожить.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #45103 /* ~Дасссс...~ */
  IF ~~ THEN REPLY #45104 /* ~Что ты хочешь, тень?~ */ GOTO 2
  IF ~~ THEN REPLY #45105 /* ~Какая захватывающая беседа. Я могу тебе чем-нибудь помочь?~ */ GOTO 2
  IF ~~ THEN REPLY #45106 /* ~Пришло время тебе умереть.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #45107 /* ~Пустое... м-межзвёздное п-пространство...~ */
  IF ~~ THEN REPLY #45108 /* ~Понятно. Ты всего лишь никчёмное существо.~ */ GOTO 3
  IF ~~ THEN REPLY #45109 /* ~Я, конечно, наслаждаюсь этой небольшой беседой, но мне пора идти. А это значит, что ты должна умереть.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,15,WIS)
~ THEN REPLY #45110 /* ~Если это смерть, которую ты жаждешь, то в туннеле есть пару багбиров, с которыми тебе стоит побеседовать.~ */ GOTO 4
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #45111 /* ~Возможно, ты захочешь оказать мне услугу, после того, как я тебя освободил? Скажем, уничтожив багбиров в конце туннеля?~ */ GOTO 4
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #45112 /* ~Викония, ты можешь поговорить с этим существом?~ */ EXTERN ~BDVICONJ~ 46
  IF ~~ THEN REPLY #45113 /* ~Твоё время подошло к концу, тень.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.0 2.1 2.5
  SAY #45099 /* ~С-с-с-с-с...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2 2.3
  SAY #45099 /* ~С-с-с-с-с...~ */
  IF ~~ THEN DO ~SetGlobal("bd_shadow_help","locals",1)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ChangeSpecifics(Myself,ALLIES_NEUTRAL)
AddJournalEntry(45253,QUEST)
~ EXIT
END
