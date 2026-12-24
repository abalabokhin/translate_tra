// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XZARP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XZARP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
!InParty("Montaron")
~ THEN BEGIN 0 // from:
  SAY #16046 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #1 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
InParty("Montaron")
~ THEN BEGIN 1 // from:
  SAY #16047 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь. Пойдем, Монтарон. Мы с тобой как одно целое, и нас ничто не разлучит.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Montaron",ChangeAIScript("",DEFAULT))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",SetDialogue("MontaP"))
LeaveParty()
~ EXIT
END

IF WEIGHT #2 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
!InParty("Montaron")
~ THEN BEGIN 2 // from:
  SAY #16048 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Покеда.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF WEIGHT #3 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
InParty("Montaron")
~ THEN BEGIN 3 // from:
  SAY #16049 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Пойдем, Монтарон. Никто не разлучит нас.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Montaron",ChangeAIScript("",DEFAULT))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",SetDialogue("MontaP"))
ActionOverride("Montaron",EscapeArea())
EscapeArea()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
Dead("Montaron")
~ THEN BEGIN 4 // from:
  SAY #16050 /* ~Это снова ты! О, я знал, что так и будет, особенно после всего, что мы пережили! Что это было? А, тьфу, не важно. Главное, что мы снова вместе, как одна большая, счастливая семья.~ */
  IF ~~ THEN REPLY #16054 /* ~Меня весьма беспокоит состояние твоего рассудка, но, тем не менее, я снова нуждаюсь в твоем обществе.~ */ GOTO 7
  IF ~~ THEN REPLY #16057 /* ~По каждому озеру Королевств будет плавать барка полная гибберлингов, прежде чем я приму обратно такого, как ты. Поди прочь.~ */ GOTO 6
END

IF WEIGHT #6 /* Triggers after states #: 9 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
!Dead("Montaron")
~ THEN BEGIN 5 // from:
  SAY #16051 /* ~Это снова ты! О, я знал, что так и будет, особенно после всего, что мы пережили! Что это было? А, тьфу, не важно. Главное, что мы снова вместе, как одна большая, счастливая семья. Ты тоже, Монти, пошли.~ */
  IF ~~ THEN REPLY #16055 /* ~Меня весьма беспокоит состояние твоего рассудка, но, тем не менее, я снова нуждаюсь в твоем обществе.~ */ GOTO 8
  IF ~~ THEN REPLY #16058 /* ~По каждому озеру Королевств будет плавать барка полная гибберлингов, прежде чем я приму обратно такого, как ты. Поди прочь.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.1
  SAY #16052 /* ~И ты станешь искушать меня так? Как жестоко! Тогда я буду чахнуть на этом самом месте, оплакивая твою бесчеловечность. И собирать маргаритки. Ура-а-а.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
ActionOverride("Montaron",ChangeAIScript("",DEFAULT))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",SetDialogue("MontaP"))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #16053 /* ~Ура! Я бы хотел, чтобы мы пели от радости, но боюсь, меня стошнит от такого всплеска эмоций. Вперед, и все такое.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #16056 /* ~Ура! Я бы хотел, чтобы мы пели от радости, но боюсь, меня стошнит от такого всплеска эмоций. Вперед, и все такое.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
ActionOverride("Montaron",JoinParty())
JoinParty()
~ EXIT
END

IF WEIGHT #4 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #16707 /* ~Что ж, <BROTHERSISTER>, возможно, ты хочешь узнать обо мне побольше? Я принадлежу к организации, известной как Зентарим. Нас послали узнать, почему имя и репутация Зентарима, оказались опорочены на протяжении всего Прибрежного Пути. Кажется, кто-то здесь пытается выставить нашу организацию не в лучшем свете.~ */
  IF ~~ THEN EXIT
END
