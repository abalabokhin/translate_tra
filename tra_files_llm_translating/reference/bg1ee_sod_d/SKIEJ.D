// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SKIEJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SKIEJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~  False()
~ THEN BEGIN 0 // from:
  SAY #16767 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда?~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("SkieP")
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16768 /* ~Ты... ты больше не нуждаешься во мне? Но... но куда же я пойду? Ох, я надеялась, всё будет совсем не так. Ты же вернешься за мной... правда? Элдот, ты ведь останешься со мной? Пожалуйста?~ */
  IF ~~ THEN DO ~ActionOverride("Eldoth",ChangeAIScript("",DEFAULT))
ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",SetDialogue("EldotP"))
LeaveParty()
SetDialogue("SkieP")
~ EXIT
END

IF WEIGHT #0 ~  HappinessLT(Myself,-290)
!InParty("Eldoth")
~ THEN BEGIN 2 // from:
  SAY #16769 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  HappinessLT(Myself,-290)
InParty("Eldoth")
~ THEN BEGIN 3 // from:
  SAY #16770 /* ~Прекрасно! Я уже и так собиралась уходить! Ты явно не из тех, с кем мне следовало бы путешествовать. В любом случае, с Элдотом гораздо лучше, чем с тобой.~ */
  IF ~~ THEN DO ~ActionOverride("Eldoth",LeaveParty())
ActionOverride("Eldoth",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #28177 /* ~Правда? Ты так много знаешь о музыке.~ [NEG3B] */
  IF ~  InParty("Garrick")
~ THEN EXTERN ~GARRIJ~ 2
  IF ~  !InParty("Garrick")
~ THEN EXTERN ~NEGOBB02~ 1
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30395 /* ~Мы должны стоять здесь и выслушивать теории заговора Дорна?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 100
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30542 /* ~Что? Это какая-то глупая шутка. Дорн не станет...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 151
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30395 /* ~Мы должны стоять здесь и выслушивать теории заговора Дорна?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 191
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30542 /* ~Что? Это какая-то глупая шутка. Дорн не станет...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 242
END

IF ~~ THEN BEGIN 9 // from:
  SAY #32847 /* ~Отец, пожалуйста. Всё в порядке. Я с друзьями.~ */
  IF ~~ THEN EXTERN ~ENTAR~ 8
  IF ~  IsValidForPartyDialogue("eldoth")
~ THEN EXTERN ~ENTAR~ 3
  IF ~  IsValidForPartyDialogue("kagain")
~ THEN EXTERN ~ENTAR~ 6
END

IF ~~ THEN BEGIN 10 // from:
  SAY #32851 /* ~Но отец...~ */
  IF ~~ THEN EXTERN ~ENTAR~ 5
END

IF ~~ THEN BEGIN 11 // from:
  SAY #32853 /* ~Так это правда?~ */
  IF ~~ THEN EXTERN ~BIP~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #32855 /* ~Да... Нет. То есть... Нет. Я сожалею о том, что случилось с отцом, но теперь я с Элдотом. Я не могу просто... Извини, я должна идти.~ */
  IF ~~ THEN EXTERN ~ELDOTJ~ 21
END

IF WEIGHT #4 ~  Global("EstateAttacked","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #32857 /* ~Чем ты вообще думаешь? Это же мой дом. Стража! Сюда!~ */
  IF ~  AreaCheck("AR0101")
~ THEN DO ~SetGlobal("EstateAttacked","GLOBAL",2)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[356.1315],NE)
CreateCreature("GUARD",[389.1336],NE)
CreateCreature("GUARD",[1768.307],SW)
CreateCreature("GUARD",[1800.333],SW)
ActionOverride("eldoth",LeaveParty())
ActionOverride("eldoth",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
  IF ~  AreaCheck("AR0102")
~ THEN DO ~SetGlobal("EstateAttacked","GLOBAL",2)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
CreateCreature("GUARD",[665.1414],NE)
CreateCreature("GUARD",[663.1387],NE)
CreateCreature("GUARD",[614.1379],NE)
ActionOverride("eldoth",LeaveParty())
ActionOverride("eldoth",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END
