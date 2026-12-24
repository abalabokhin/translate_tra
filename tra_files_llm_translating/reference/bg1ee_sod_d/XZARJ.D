// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XZARJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XZARJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #16703 /* ~Не хочу усложнять наши отношения, но мы собирались идти в Нашкель. Наша задержка слегка... напрягает меня. А когда я напряжен, то не слишком любезен.~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",2)
SetGlobalTimer("Xzar","GLOBAL",SIX_DAYS)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",2)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #16704 /* ~Хотя я и забочусь о твоих нуждах, я бы предпочел, чтобы мы забыли о твоих никому не нужных путешествиях и отправились в Нашкель!~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",3)
SetGlobalTimer("Xzar","GLOBAL",SEVEN_DAYS)
~ EXIT
END

IF WEIGHT #2 ~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",3)
Global("Chapter","GLOBAL",1)
!Dead("Montaron")
~ THEN BEGIN 2 // from:
  SAY #16705 /* ~Мы договаривались, что пойдем в Нашкель! Договаривались! Я больше не хочу дружить с тобой! Ва-а-а!~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",4)
~ EXTERN ~MONTAJ~ 4
END

IF WEIGHT #5 /* Triggers after states #: 6 5 even though they appear after this state */
~  False()
~ THEN BEGIN 3 // from:
  SAY #16706 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("XzarP")
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 5 even though they appear after this state */
~  False()
~ THEN BEGIN 4 // from:
  SAY #16708 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь. Пойдем, Монтарон. Мы с тобой как одно целое, и нас ничто не разлучит.~ */
  IF ~~ THEN DO ~ActionOverride("Montaron",ChangeAIScript("",DEFAULT))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",SetDialogue("MontaP"))
LeaveParty()
SetDialogue("XzarP")
~ EXIT
END

IF WEIGHT #3 ~  HappinessLT(Myself,-290)
!InParty("Montaron")
~ THEN BEGIN 5 // from:
  SAY #16709 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Покеда.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #4 ~  HappinessLT(Myself,-290)
InParty("Montaron")
~ THEN BEGIN 6 // from:
  SAY #16710 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Пойдем, Монтарон. Никто не разлучит нас.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ActionOverride("Montaron",ChangeAIScript("",DEFAULT))
ActionOverride("Montaron",LeaveParty())
ActionOverride("Montaron",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #16711 /* ~О-о... Умно, но всё же оскорбительно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30417 /* ~У нас же есть круг доверия. Сейчас мы в нём стоим. Если кто-то нарушит его, тогда... Ах, вот дерьмо. Я забыл остальное. Даже не знаю, правильно ли я сказал первую часть!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 111
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30564 /* ~А? Что? Ах, ну да. Я не жалею ни о...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 162
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30417 /* ~У нас же есть круг доверия. Сейчас мы в нём стоим. Если кто-то нарушит его, тогда... Ах, вот дерьмо. Я забыл остальное. Даже не знаю, правильно ли я сказал первую часть!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 202
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30564 /* ~А? Что? Ах, ну да. Я не жалею ни о...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 253
END
