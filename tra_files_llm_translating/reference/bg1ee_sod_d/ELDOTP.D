// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ELDOTP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ELDOTP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Skie")
~ THEN BEGIN 0 // from:
  SAY #16164 /* ~Я лучше буду путешествовать в одиночку, чем проведу еще хоть секунду в обществе невежды, типа тебя. Прощай и скатертью дорога.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Skie")
~ THEN BEGIN 1 // from:
  SAY #16165 /* ~Я лучше буду путешествовать в одиночку, чем проведу еще хоть секунду в обществе невежды, типа тебя. Прощай и скатертью дорога. Пойдем, Ски.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Skie",ChangeAIScript("",DEFAULT))
ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #2 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Skie")
~ THEN BEGIN 2 // from:
  SAY #16166 /* ~Очень жаль. Время, которое мы провели вместе, было незабываемым. Может, мы еще встретимся?~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #3 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Skie")
~ THEN BEGIN 3 // from:
  SAY #16167 /* ~Очень жаль. Время, которое мы провели вместе, было незабываемым. Может, мы еще встретимся? Пойдем, Ски.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Skie",ChangeAIScript("",DEFAULT))
ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",SetDialogue("SkieP"))
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Skie")
~ THEN BEGIN 4 // from:
  SAY #16168 /* ~Я знал, что ты приползешь обратно. Не стыдись, я уже привык к этому. Дальше мы пойдем вместе?~ */
  IF ~~ THEN REPLY #16173 /* ~Хотя мне не нравится ни твой тон, ни твои манеры, но, тем не менее, ты мне нужен.~ */ GOTO 6
  IF ~~ THEN REPLY #16175 /* ~Ты заблуждаешься, сейчас я не нуждаюсь в тебе.~ */ GOTO 8
END

IF WEIGHT #6 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Skie")
~ THEN BEGIN 5 // from:
  SAY #16169 /* ~Я знал, что ты приползешь обратно. Не стыдись, я уже привык к этому. Дальше мы пойдем вместе?~ */
  IF ~~ THEN REPLY #16174 /* ~Хотя мне не нравится ни твой тон, ни твои манеры, но, тем не менее, ты мне нужен.~ */ GOTO 7
  IF ~~ THEN REPLY #16176 /* ~Ты заблуждаешься, сейчас я не нуждаюсь в тебе.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #16170 /* ~Так я и думал. Веди и разбуди меня, когда прибудем на место.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Skie",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #16171 /* ~Так я и думал. Веди и разбуди меня, когда прибудем на место.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1 5.1
  SAY #16172 /* ~В самом деле? Ну, ладно. Если понадобится мое общество, думаю, я буду где-нибудь здесь поблизости. Я постараюсь сделать так, чтобы тебе не пришлось искать меня слишком долго.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Skie",ChangeAIScript("",DEFAULT))
ActionOverride("Skie",LeaveParty())
ActionOverride("Skie",SetDialogue("SkieP"))
~ EXIT
END

IF WEIGHT #4 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #16762 /* ~Ну, как твой лучший друг, я могу рассказать тебе кое-что. Во Вратах Балдура сейчас проблемы с экономикой. Сказывается нехватка железа, а учитывая напряженные отношения между Амном и Вратами Балдура, это вызывает некоторое беспокойство. Торговая организация под названием Железный Трон добилась значительных успехов в экономических кругах Врат Балдура.~ */
  IF ~~ THEN EXIT
END
