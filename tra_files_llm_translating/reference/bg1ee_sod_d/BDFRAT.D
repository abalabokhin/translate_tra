// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFRAT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFRAT~

IF ~  GlobalLT("bd_sdd302_rat_hunt","global",2)
~ THEN BEGIN 0 // from: 1.2
  SAY #48307 /* ~Квик-квик!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd302_rat_hunt","global",2)
~ THEN BEGIN 1 // from:
  SAY #61482 /* ~Писк?~ */
  IF ~  !Class(Player1,SHAMAN)
OR(2)
Class(Player1,DRUID_ALL)
Class(Player1,RANGER_ALL)
~ THEN REPLY #48308 /* ~Привет, маленькая крыска. Я хочу поговорить с тобой о болезни в нашем лагере.~ */ GOTO 2
  IF ~  OR(3)
IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48309 /* ~Ой, привет, крыса. Это может показаться странным, но мне интересно, не хотела бы ты поговорить с моим другом?~ */ GOTO 2
  IF ~  OR(2)
!Class(Player1,DRUID_ALL)
Class(Player1,SHAMAN)
!Class(Player1,RANGER_ALL)
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Corwin")
~ THEN REPLY #48310 /* ~Я не понимаю тебя. Мне лучше вернуться со следопытом или друидом, который поможет перевести для меня.~ */ GOTO 0
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #48311 /* ~ПИИИСК!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdsd302f",FALSE)
~ EXIT
END

IF ~  Global("bd_sdd302_rat_hunt","global",3)
Dead("bdwrat")
~ THEN BEGIN 3 // from:
  SAY #48307 /* ~Квик-квик!~ */
  IF ~  !Class(Player1,SHAMAN)
OR(2)
Class(Player1,DRUID_ALL)
Class(Player1,RANGER_ALL)
~ THEN REPLY #48321 /* ~Привет, маленькая крыса. Я хотел бы поговорить с тобой о болезни в нашем лагере.~ */ GOTO 4
  IF ~  OR(3)
IsValidForPartyDialogue("Corwin")
IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48322 /* ~Ой, привет, крыса. Это может показаться странным, но мне интересно, не хотела бы ты поговорить с моим другом?~ */ GOTO 8
  IF ~  OR(2)
!Class(Player1,DRUID_ALL)
Class(Player1,SHAMAN)
!Class(Player1,RANGER_ALL)
!IsValidForPartyDialogue("Corwin")
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48323 /* ~Я не понимаю тебя. Мне лучше вернуться со следопытом или друидом, который поможет перевести для меня.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #48324 /* ~Писклявый писк.~ */
  IF ~~ THEN REPLY #48325 /* ~Некоторые из нашего народа болеет. У них сильный жар и перед смертью они становятся агрессивными. Я знаю, что подобное происходит и с твоим видом.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #48326 /* ~Писк-писк.~ */
  IF ~~ THEN REPLY #48327 /* ~Когда вы заболеваете, вы залезаете в кору терновника?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #48328 /* ~Писк! Писк.~ */
  IF ~~ THEN REPLY #48329 /* ~Ах, покрытая МХОМ кора терновника. И она растёт в лесу вокруг лагеря. Спасибо тебе, маленькая крыса.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #48330 /* ~Писк.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd302_rat_hunt","global",4)
SetGlobal("bd_sdd302_blackthorn","global",1)
AddJournalEntry(61440,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.1
  SAY #48324 /* ~Писклявый писк.~ */
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48332 /* ~Джахейра, ты можешь поговорить с крысой?~ */ EXTERN ~BDJAHEIJ~ 96
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN REPLY #48333 /* ~Минск, ты можешь поговорить с крысой?~ */ EXTERN ~BDMINSCJ~ 121
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN REPLY #61479 /* ~Корвин, ты можешь поговорить с крысой?~ */ EXTERN ~BDCORWIJ~ 205
END

IF ~~ THEN BEGIN 9 // from:
  SAY #48342 /* ~Писк-писк.~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 97
END

IF ~~ THEN BEGIN 10 // from:
  SAY #48349 /* ~Писк-писк.~ */
  IF ~~ THEN EXTERN ~BDMINSCJ~ 122
END
