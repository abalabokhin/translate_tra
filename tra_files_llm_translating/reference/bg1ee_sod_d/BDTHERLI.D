// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHERLI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHERLI~

IF ~  Global("bd_sdd318_plot","bd5100",0)
~ THEN BEGIN 0 // from:
  SAY #41714 /* ~Не нападайте! Все назад!~ [BD41714] */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_plot","bd5100",1)
~ EXTERN ~BDSHAPUR~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41716 /* ~Это нападение не выгодно ни одному из нас. Предлагаю начать переговоры.~ [BD41716] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41721 /* ~Эти дроу напали на нас без всякого повода. Мы защищались.~ */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 8
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~BDSHAPUR~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #65911 /* ~Вы слышали <PRO_HIMHER>! Разрежем темнокожих ублюдков на куски!~ */
  IF ~~ THEN DO ~ChangeEnemyAlly(Myself,GOODBUTBLUE)
SetGlobal("bd_sdd318_drows_hostile","bd5100",1)
SetGlobal("bd_sdd318_journal_69489","bd5100",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41784 /* ~Большое спасибо за помощь, незнаком<PRO_MALEFEMALE>. Мы могли бы убить этого дроу, но это бы нелегко нам далось. Они опытные воины, особенно в этих условиях.~ */
  IF ~  IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41785 /* ~Приятно помочь.~ */ EXTERN ~BDSHAPUR~ 17
  IF ~  IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41785 /* ~Приятно помочь.~ */ EXTERN ~BDSHAPUR~ 18
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #41785 /* ~Приятно помочь.~ */ EXTERN ~BDSHAPUR~ 21
  IF ~  IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41786 /* ~Мне нужна оплата, а не благодарность.~ */ EXTERN ~BDSHAPUR~ 17
  IF ~  IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41786 /* ~Мне нужна оплата, а не благодарность.~ */ EXTERN ~BDSHAPUR~ 18
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #41786 /* ~Мне нужна оплата, а не благодарность.~ */ EXTERN ~BDSHAPUR~ 21
  IF ~  IsValidForPartyDialogue("BAELOTH")
!IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41787 /* ~Твои солдаты и их 	продуктивность — позор для освободительного похода.~ */ EXTERN ~BDSHAPUR~ 17
  IF ~  IsValidForPartyDialogue("BAELOTH")
IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #41787 /* ~Твои солдаты и их 	продуктивность — позор для освободительного похода.~ */ EXTERN ~BDSHAPUR~ 18
  IF ~  !IsValidForPartyDialogue("BAELOTH")
~ THEN REPLY #41787 /* ~Твои солдаты и их 	продуктивность — позор для освободительного похода.~ */ EXTERN ~BDSHAPUR~ 21
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
~ THEN BEGIN 5 // from:
  SAY #41889 /* ~С возвращением.~ [BD41889] */
  IF ~~ THEN EXTERN ~BDSHAPUR~ 23
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
~ THEN EXTERN ~BDSHAPUR~ 31
END

IF ~~ THEN BEGIN 6 // from: 7.0 7.3 7.6
  SAY #41924 /* ~Пора возвращаться на поверхность.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_plot","bd5100",5)
SetGlobal("bd_sdd318_crusaders_leave","bd5100",1)
~ EXIT
END

IF ~  Global("bd_sdd318_therli_patrols","bd5100",0)
OR(2)
Global("bd_sdd318_drows_leave","bd5100",1)
Global("bd_sdd318_drows_hostile","bd5100",1)
OR(2)
Global("bd_sdd318_drows_leave","bd5100",1)
Dead("bdshapur")
~ THEN BEGIN 7 // from:
  SAY #41920 /* ~Несомненно без тебя мы бы не выпутались из этой нелегкой ситуации. Эти дроу убили бы нас на месте. Вот... это немного, но я надеюсь, что примешь этот плащ в благодарность.~ */
  IF ~  OR(3)
!GlobalLT("bd_sdd318_drow_teens","bd5100",3)
Dead("bdumar")
Dead("bdkaelet")
~ THEN REPLY #41921 /* ~Я ценю это.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 6
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41921 /* ~Я ценю это.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 9
  IF ~  GlobalLT("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41921 /* ~Я ценю это.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 8
  IF ~  OR(3)
!GlobalLT("bd_sdd318_drow_teens","bd5100",3)
Dead("bdumar")
Dead("bdkaelet")
~ THEN REPLY #41922 /* ~Как раз мой размер. Спасибо.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 6
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41922 /* ~Как раз мой размер. Спасибо.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 9
  IF ~  GlobalLT("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41922 /* ~Как раз мой размер. Спасибо.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 8
  IF ~  OR(3)
!GlobalLT("bd_sdd318_drow_teens","bd5100",3)
Dead("bdumar")
Dead("bdkaelet")
~ THEN REPLY #41923 /* ~Сойдет.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 6
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41923 /* ~Сойдет.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 9
  IF ~  GlobalLT("bd_sdd318_drow_teens","bd5100",2)
!Dead("bdumar")
!Dead("bdkaelet")
~ THEN REPLY #41923 /* ~Сойдет.~ */ DO ~GiveItem("bdclck05",LastTalkedToBy(Myself))
~ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2 7.5 7.8
  SAY #66052 /* ~Мы останемся здесь и продолжим исследовать местность. Безопасных тебе путешествий.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_therli_patrols","bd5100",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.4 7.7
  SAY #66053 /* ~И кто эта молодёжь?~ */
  IF ~~ THEN REPLY #66054 /* ~Это сбежавшие молодые дроу. Я думаю, ты мог бы помочь им найти дорогу на поверхность.~ */ EXTERN ~BDUMAR~ 14
  IF ~~ THEN REPLY #66055 /* ~Это сбежавшие молодые дроу. Я думаю, что ты захочешь взять их в плен и выяснить, какую информацию можно у них узнать.~ */ DO ~SetGlobal("bd_sdd318_prisoners","LOCALS",1)
~ EXTERN ~BDKAELET~ 15
  IF ~~ THEN REPLY #66056 /* ~Они никто. Давайте, молодёжь. Убирайтесь отсюда.~ */ EXTERN ~BDKAELET~ 16
END

IF ~~ THEN BEGIN 10 // from:
  SAY #66059 /* ~Отличный план. Марш тогда, молодёжь. Давай двигайся.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd318_drow_teens","bd5100",3)
SetGlobal("bd_sdd318_crusaders_leave","bd5100",1)
AddJournalEntry(61926,QUEST_DONE)
~ EXIT
  IF ~  Global("bd_sdd318_prisoners","LOCALS",1)
~ THEN DO ~ActionOverride("bdumar",EscapeAreaObject("Crusexit"))
ActionOverride("bdkaelet",EscapeAreaObject("Crusexit"))
SetGlobal("bd_sdd318_crusaders_leave","bd5100",1)
AddJournalEntry(61927,QUEST_DONE)
~ EXIT
END

IF ~  Global("bd_sdd318_therli_patrols","bd5100",1)
~ THEN BEGIN 11 // from:
  SAY #66061 /* ~Приветствую.~ */
  IF ~  !Global("bd_sdd318_drow_teens","bd5100",2)
~ THEN REPLY #66062 /* ~Привет ещё раз. Я надеюсь, что всё хорошо.~ */ GOTO 12
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
~ THEN REPLY #66063 /* ~Я привёл к тебе беглых юнцов дроу. Я подумал, ты мог бы помочь им найти дорогу на поверхность.~ */ EXTERN ~BDUMAR~ 14
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
~ THEN REPLY #66064 /* ~Я привёл к тебе беглых юнцов дроу. Я подумал, что ты захочешь взять их в плен и выяснить, какую информацию можно у них узнать.~ */ DO ~SetGlobal("bd_sdd318_prisoners","LOCALS",1)
~ EXTERN ~BDKAELET~ 15
  IF ~  Global("bd_sdd318_drow_teens","bd5100",2)
~ THEN REPLY #66065 /* ~Я привёл сюда беглых юнцов дроу. Я подумал, что они захотят увидеть тела своих преследователей, прежде чем покинут эти пещеры.~ */ EXTERN ~BDKAELET~ 16
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #66066 /* ~Да. И тебе того же.~ */
  IF ~~ THEN EXIT
  IF ~  OR(3)
!GlobalLT("bd_sdd318_drow_teens","bd5100",3)
Dead("bdumar")
Dead("bdkaelet")
~ THEN DO ~SetGlobal("bd_sdd318_crusaders_leave","bd5100",1)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 13 // from:
  SAY #66061 /* ~Приветствую.~ */
  IF ~~ THEN EXIT
END
