// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMEROME.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMEROME~

IF ~  NumTimesTalkedTo(0)
GlobalLT("bd_210_status","global",2)
~ THEN BEGIN 0 // from:
  SAY #49483 /* ~Приветствую. Я - Мером. У тебя есть что-нибудь поесть? Хоть что-то? Мы с мамой умираем от голода.~ */
  IF ~~ THEN REPLY #49484 /* ~Дал бы, если было бы, Мером. Моё имя - <CHARNAME>. Скажите мне, миледи, как вы здесь очутились?~ */ DO ~SetGlobal("bd_210_status","global",1)
~ EXTERN ~BDSENDER~ 1
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49485 /* ~Я тебе сообщу, если появится.~ */ DO ~SetGlobal("bd_210_status","global",1)
~ EXTERN ~BDJAHEIJ~ 25
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49485 /* ~Я тебе сообщу, если появится.~ */ DO ~SetGlobal("bd_210_status","global",1)
~ EXTERN ~BDSENDER~ 1
  IF ~~ THEN REPLY #49486 /* ~Попрошайничаешь? У тебя что, нет гордости, юнец?~ */ DO ~SetGlobal("bd_210_status","global",1)
~ EXTERN ~BDSENDER~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #49488 /* ~У тебя есть что-нибудь поесть?~ */
  IF ~~ THEN REPLY #49484 /* ~Дал бы, если было бы, Мером. Моё имя - <CHARNAME>. Скажите мне, миледи, как вы здесь очутились?~ */ DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~BDSENDER~ 1
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49485 /* ~Я тебе сообщу, если появится.~ */ DO ~SetNumTimesTalkedTo(1)
SetGlobal("bd_210","myarea",1)
~ EXTERN ~BDJAHEIJ~ 25
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #49485 /* ~Я тебе сообщу, если появится.~ */ DO ~SetNumTimesTalkedTo(1)
SetGlobal("bd_210","myarea",1)
~ EXTERN ~BDSENDER~ 1
  IF ~~ THEN REPLY #49486 /* ~Попрошайничаешь? У тебя что, нет гордости, юнец?~ */ DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~BDSENDER~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #49495 /* ~Они убили папу и всех наших лошадей, кроме Тарта и Бресса. Но они голодны, как и мы, и больны.~ */
  IF ~  Class(Player1,CLERIC_ALL)
~ THEN REPLY #49496 /* ~Возможно, я могу им помочь.~ */ DO ~SetGlobal("bd_210_party_help","locals",1)
~ EXTERN ~BDSENDER~ 5
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #49497 /* ~Возможно, моя подруга Викония сможет чем-нибудь помочь.~ */ DO ~SetGlobal("bd_210_party_help","locals",1)
~ EXTERN ~BDVICONJ~ 11
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #49498 /* ~Глинт, ты можешь чем-нибудь помочь этим животным?~ */ DO ~SetGlobal("bd_210_party_help","locals",1)
~ EXTERN ~BDGLINTJ~ 5
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #49499 /* ~В этом форте должен быть где-то священник.~ */ EXTERN ~BDGLINTJ~ 6
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #49499 /* ~В этом форте должен быть где-то священник.~ */ EXTERN ~BDVICONJ~ 12
  IF ~  !IsValidForPartyDialogue("GLINT")
!IsValidForPartyDialogue("VICONIA")
!Class(Player1,CLERIC_ALL)
~ THEN REPLY #49499 /* ~В этом форте должен быть где-то священник.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #49502 /* ~Ты настоящий лучик солнца, малыш.~ */ EXTERN ~BDRASAAJ~ 26
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #49502 /* ~Ты настоящий лучик солнца, малыш.~ */ EXTERN ~BDSENDER~ 4
  IF ~~ THEN REPLY #49503 /* ~Это трудные времена. Особенно для слабых. Прощайте.~ */ EXTERN ~BDSENDER~ 5
END

IF ~~ THEN BEGIN 3 // from: 2.5
  SAY #49510 /* ~Тажик бесполезен. Он не поможет нам. Всё, что его беспокоит, так это его тупая паршивая собака.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49514 /* ~Не удивлены. Просто голодны.~ */
  IF ~~ THEN DO ~AddJournalEntry(61765,QUEST)
~ EXIT
  IF ~  OR(3)
Class(Player1,CLERIC_ALL)
InParty("glint")
InParty("viconia")
~ THEN DO ~AddJournalEntry(61766,QUEST)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
OR(2)
Global("bd_210_status","global",1)
Global("bd_210_status","global",3)
~ THEN BEGIN 5 // from:
  SAY #49525 /* ~Я так гооооолоден...~ */
  IF ~  Global("bd_210_party_help","locals",0)
Global("bd_210_status","global",1)
!Global("bd_210_tajik_help","global",2)
~ THEN REPLY #49526 /* ~Я бы помог вам, если мог. Но я не могу.~ */ GOTO 7
  IF ~~ THEN REPLY #49527 /* ~Постарайся подумать о чём-нибудь другом. Разговоры об этом не сделают тебя более сытым.~ */ GOTO 6
  IF ~~ THEN REPLY #49528 /* ~Голод хорош для души.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #49529 /* ~То, что тебя не убивает, только делает тебя сильнее.~ */ EXTERN ~BDDORNJ~ 9
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #49529 /* ~То, что тебя не убивает, только делает тебя сильнее.~ */ EXTERN ~BDSENDER~ 10
END

IF ~~ THEN BEGIN 6 // from: 5.1 5.2
  SAY #49530 /* ~Легко тебе говорить. Ты не голодаешь.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 10
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #49533 /* ~Ты МОЖЕШЬ помочь мне. Помоги лошадям.~ */
  IF ~~ THEN REPLY #49534 /* ~Они так много для тебя значат?~ */ EXTERN ~BDSENDER~ 11
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #49535 /* ~Я над этим работаю.~ */ EXTERN ~BDSAFANJ~ 64
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #49535 /* ~Я над этим работаю.~ */ EXTERN ~BDSENDER~ 11
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #49536 /* ~Этим клячам уже никто не сможет помочь.~ */ EXTERN ~BDKHALIJ~ 15
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #49536 /* ~Этим клячам уже никто не сможет помочь.~ */ EXTERN ~BDSENDER~ 11
END

IF ~~ THEN BEGIN 8 // from:
  SAY #49544 /* ~Нет, не придёт. Мы умрём. Мы умрём от пустых животов.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 13
END

IF ~~ THEN BEGIN 9 // from:
  SAY #49546 /* ~Легче нам от этого не стало. Мы умрём. Мы умрём от пустых животов.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 13
END

IF ~~ THEN BEGIN 10 // from:
  SAY #49547 /* ~Мы умрём. Мы умрём от пустых животов.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 13
END

IF ~~ THEN BEGIN 11 // from:
  SAY #49560 /* ~Ты не слишком умный, не так ли? Эти лошади не для верховой езды. Они для еды. Почему по-твоему я так голоден?~ */
  IF ~~ THEN REPLY #49561 /* ~Вот почему ты хотел, чтобы вылечили Тарта и Бресса? Чтобы ты мог их съесть?~ */ EXTERN ~BDSENDER~ 18
  IF ~~ THEN REPLY #49562 /* ~Ты не ездишь на своих лошадях?~ */ EXTERN ~BDSENDER~ 17
  IF ~~ THEN REPLY #49563 /* ~Если вы едите лошадей, я понятия не имею, почему вы тогда голодны. У вас тут как раз две лошади.~ */ EXTERN ~BDSENDER~ 18
END

IF ~~ THEN BEGIN 12 // from:
  SAY #49566 /* ~Ты же не позволишь ему взять лошадь для еды, чтобы ездить на ней, мама. Ты просто не можешь.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 19
END

IF ~  GlobalGT("bd_210_status","global",2)
~ THEN BEGIN 13 // from:
  SAY #49582 /* ~Тарт была очень вкусной. Я знал, что она будет...~ */
  IF ~~ THEN DO ~SetGlobal("bd_210_status","global",5)
~ EXTERN ~BDSENDER~ 25
END

IF ~~ THEN BEGIN 14 // from:
  SAY #49586 /* ~Привет. Если ты тут, чтобы увидеть Тарта, тебе придётся подождать несколько часов. Ха!~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 28
END
