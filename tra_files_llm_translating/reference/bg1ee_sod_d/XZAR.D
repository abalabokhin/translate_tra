// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : XZAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~XZAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),NEUTRAL_UPPER)
!Dead("Montaron")
~ THEN BEGIN 0 // from:
  SAY #108 /* ~Погоди, Монтарон. Этот юное создание в беде. Кто-то напал на тебя, незнаком<MALEFEMALE>, и тебе едва удалось унести ноги.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToXzar","GLOBAL",1)
~ EXTERN ~MONTAR~ 0
END

IF WEIGHT #6 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
ReactionLT(LastTalkedToBy(Myself),FRIENDLY_LOWER)
!Dead("Montaron")
~ THEN BEGIN 1 // from:
  SAY #109 /* ~Дитя, блуждающее в такой глуши? Не слишком-то умно путешествовать по этим дорогам.~ */
  IF ~~ THEN DO ~SetGlobal("SpokeToXzar","GLOBAL",1)
~ EXTERN ~MONTAR~ 1
END

IF WEIGHT #7 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
!Dead("Montaron")
~ THEN BEGIN 2 // from:
  SAY #110 /* ~Изможденное дитя в лесу?~ */
  IF ~~ THEN EXTERN ~MONTAR~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #102 /* ~В самом деле. В знак доброй воли, я могу предложить тебе целебные зелья, если пожелаешь.~ */
  IF ~~ THEN REPLY #241 /* ~Я с благодарностью приму любую помощь.~ */ GOTO 7
  IF ~~ THEN REPLY #242 /* ~Я предпочитаю справляться самостоятельно.~ */ GOTO 4
  IF ~~ THEN REPLY #243 /* ~Я вас не знаю, и помощь ваша мне не нужна!~ */ GOTO 18
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #103 /* ~Ты нам не доверяешь?~ */
  IF ~~ THEN EXTERN ~MONTAR~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #104 /* ~Послушай, Монтарон, если бы на меня только что напали, я бы тоже был таким недоверчивым. Так и быть, я не вылечу тебя.~ */
  IF ~~ THEN EXTERN ~MONTAR~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #217 /* ~Также я не потребую от тебя выполнить долг чести за неуважение к моим добрым намерениям, но возможно, это сделает твоя совесть.~ */
  IF ~~ THEN EXTERN ~MONTAR~ 5
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #218 /* ~Не надо бояться этих простых зелий, я даже не буду считать, что ты у меня в долгу, хотя твоя совесть может рассудить по-другому~ */
  IF ~~ THEN DO ~GiveItem("POTN08",LastTalkedToBy)
~ EXTERN ~MONTAR~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #219 /* ~В качестве оплаты ты можешь пойти с нами в Нашкель. Это неспокойный регион, и мы собираемся расследовать кое-какие тревожные слухи о местных шахтах. Некоторые мои знакомые очень обеспокоены нехваткой железа. А точнее тем, кого следует винить в этом вопросе. Твоя помощь нам бы пригодилась, хотя я и не буду тебя к этому принуждать. Полагаю, мы должны встретиться с мэром города, Берруном Гасткиллом.~ */
  IF ~~ THEN EXTERN ~MONTAR~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #220 /* ~Мой земляк и я направляемся в Нашкель. Наши дела тебя не касаются. Скажу лишь,  некоторые наши знакомые хотят, чтобы мы разобрались с этой нехваткой железа. Если ты пойдешь с нами, уверен, мы найдем для тебя занятие.~ */
  IF ~~ THEN REPLY #245 /* ~Мне особо нечем заняться. Могу пойти с вами.~ */ GOTO 10
  IF ~~ THEN REPLY #246 /* ~Уходите и оставьте меня в покое. Я лучше пойду своей дорогой.~ */ GOTO 11
  IF ~  Global("SpokeToKhalid","GLOBAL",0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #247 /* ~Я присоединюсь к вам, но сначала мне нужно кое с кем встретиться. Может, вы сходите со мной?~ */ GOTO 12
  IF ~  Global("SpokeToKhalid","GLOBAL",0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #248 /* ~Я присоединюсь к вам, но сначала мне нужно кое с кем встретиться. Может, вы сходите со мной?~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #221 /* ~Вот и хорошо! Мы должны поспешить в Нашкель, это недалеко, к югу отсюда. Вперед, отважные друзья.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27518 /* ~Кзар и Монтарон
Кзар и Монтарон предложили мне отправиться с ними в Нашкель.~ */ EXTERN ~MONTAR~ 10
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN EXTERN ~MONTAR~ 10
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #222 /* ~Ты не сделаешь это для меня? Ты подлюка, я позабочусь о том, чтобы кто-нибудь навредил тебе! Вот увидишь! Монти, это вовсе не хороший ребенок, это вредина!~ */
  IF ~~ THEN EXTERN ~MONTAR~ 9
END

IF ~~ THEN BEGIN 12 // from: 9.2
  SAY #223 /* ~У нас очень мало времени, но путешествовать в компании всегда лучше.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27518 /* ~Кзар и Монтарон
Кзар и Монтарон предложили мне отправиться с ними в Нашкель.~ */ EXTERN ~MONTAR~ 7
  IF ~  GlobalGT("chapter","GLOBAL",1)
~ THEN EXTERN ~MONTAR~ 7
END

IF ~~ THEN BEGIN 13 // from: 9.3
  SAY #224 /* ~Что за глупость! Твои друзья нас не волнуют. Отправляйся, куда хочешь! Надеюсь, тебе повезет больше, чем везло до сих пор.~ */
  IF ~~ THEN EXTERN ~MONTAR~ 8
END

IF WEIGHT #8 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",1)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #225 /* ~Не хочу усложнять наши отношения, но мы собирались идти в Нашкель. Наша задержка слегка... напрягает меня. А когда я напряжен, то не слишком любезен.~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",2)
SetGlobalTimer("Xzar","GLOBAL",ONE_DAY)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",2)
Global("Chapter","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #226 /* ~Меня не волнуют твои нужды, я бы предпочел, чтобы мы забыли о никому не нужных путешествиях и отправились в Нашкель!~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",3)
SetGlobalTimer("Xzar","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #227 /* ~О-о... Умно, но всё же обидно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 25 24 23 22 20 even though they appear after this state */
~  GlobalTimerExpired("Xzar","GLOBAL")
Global("VisitNashkell","GLOBAL",3)
Global("Chapter","GLOBAL",1)
!Dead("Montaron")
~ THEN BEGIN 17 // from:
  SAY #228 /* ~Мы договаривались, что пойдем в Нашкель! Договаривались! Я больше не хочу дружить с тобой! Ва-а-а!~ */
  IF ~~ THEN DO ~SetGlobal("VisitNashkell","GLOBAL",4)
~ EXTERN ~MONTAR~ 9
END

IF ~~ THEN BEGIN 18 // from: 3.2
  SAY #244 /* ~Вот те на! Хм!~ */
  IF ~~ THEN EXTERN ~MONTAR~ 9
END

IF ~~ THEN BEGIN 19 // from:
  SAY #4306 /* ~Мне больше нечего сказать тебе! Твоим выбором стали твои распрекрасные товарищи, ну так и вали к ним!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 20 // from:
  SAY #6435 /* ~Что ж, <BROTHERSISTER>, возможно, ты хочешь узнать обо мне побольше? Я принадлежу к организации, известной как Зентарим. Нас послали узнать, почему имя и репутация Зентарима, оказались опорочены на протяжении всего Прибрежного Пути. Кажется, кто-то здесь пытается выставить нашу организацию не в лучшем свете.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 25 24 23 22 even though they appear after this state */
~  True()
~ THEN BEGIN 21 // from:
  SAY #15581 /* ~Ну что, мелюзга, твои намерения изменились? Тебе нужна моя помощь?~ */
  IF ~~ THEN REPLY #17825 /* ~Да, я не против твоего общества.~ */ DO ~ActionOverride("Montaron",JoinParty())
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #17826 /* ~Нет, мои намерения не изменились.~ */ EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 22 // from:
  SAY #15915 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 23 // from:
  SAY #15916 /* ~Ты... ты прогоняешь меня? Но мы ведь столько пережили вместе... так много прекрасных моментов... Это действительно печальный день. Прощай, мне так жаль, бла-бла-бла и вся прочая чушь. Пойдем, Монтарон. Мы с тобой как одно целое, и нас ничто не разлучит.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 24 // from:
  SAY #16044 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Покеда.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 25 // from:
  SAY #16045 /* ~Да, нам самое время расстаться. Ты совершенно не разделяешь моих интересов, и я надеюсь, что когда-нибудь у меня будет маленькая, очаровательная пепельница, сделанная из твоего черепа. Пойдем, Монтарон. Никто не разлучит нас.~ */
  IF ~~ THEN EXIT
END
