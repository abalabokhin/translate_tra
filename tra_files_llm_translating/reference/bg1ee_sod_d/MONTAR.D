// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONTAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONTAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #229 /* ~Да, Кзара изрядно потрепало.~ */
  IF ~~ THEN EXTERN ~XZAR~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #230 /* ~Да и выглядит слегка потрепанно. Похоже, у тебя неприятности.~ */
  IF ~~ THEN EXTERN ~XZAR~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #231 /* ~У нас нет времени разбираться с твоими проблемами, однако мы можем тебе кое-что предложить.~ */
  IF ~~ THEN EXTERN ~XZAR~ 9
END

IF ~~ THEN BEGIN 3 // from:
  SAY #232 /* ~Меня не оскорбит эта малявка!~ */
  IF ~~ THEN EXTERN ~XZAR~ 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #233 /* ~Если хочешь, можешь отказаться.~ */
  IF ~~ THEN EXTERN ~XZAR~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #234 /* ~Как и все достойные люди.~ */
  IF ~~ THEN EXTERN ~XZAR~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #235 /* ~Пусть совесть руководит тобой.~ */
  IF ~~ THEN REPLY #249 /* ~Мне особо нечем заняться. Могу пойти с вами.~ */ EXTERN ~XZAR~ 10
  IF ~~ THEN REPLY #250 /* ~Уходите и оставьте меня в покое. Я лучше пойду своей дорогой.~ */ EXTERN ~XZAR~ 11
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #251 /* ~Я присоединюсь к вам, но сначала мне нужно кое с кем встретиться. Может, вы сходите со мной?~ */ EXTERN ~XZAR~ 12
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #252 /* ~Я присоединюсь к вам, но сначала мне нужно кое с кем встретиться. Может, вы сходите со мной?~ */ EXTERN ~XZAR~ 13
END

IF ~~ THEN BEGIN 7 // from:
  SAY #236 /* ~Да, мы пойдем с тобой. Но с тебя причитается за наше время.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Montaron","GLOBAL",SIX_DAYS)
SetGlobalTimer("Xzar","GLOBAL",FOUR_DAYS)
SetGlobal("VisitNashkell","GLOBAL",1)
ActionOverride("Xzar",JoinParty())
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #237 /* ~Ночь не бывает добра к глупцам. Да пребудет с тобой удача. Она тебе понадобится.~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",MoveToPoint([4551.2374]))
ActionOverride("Xzar",EscapeArea())
MoveToPoint([4482.2375])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #239 /* ~Ну вот, из-за тебя он завелся! Этот проклятый маг теперь будет трещать часами! Уходи! Я не вынесу вас обоих!~ */
  IF ~~ THEN DO ~ActionOverride("Xzar",MoveToPoint([4551.2374]))
ActionOverride("Xzar",EscapeArea())
MoveToPoint([4482.2375])
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #240 /* ~Держи себя в узде, волшебник! Я не выношу твою болтовню. Мы что, не можем спокойно путешествовать?~ */
  IF ~~ THEN DO ~SetGlobalTimer("Montaron","GLOBAL",NINE_DAYS)
SetGlobalTimer("Xzar","GLOBAL",SEVEN_DAYS)
SetGlobal("VisitNashkell","GLOBAL",1)
ActionOverride("Xzar",JoinParty())
JoinParty()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 16 15 14 13 12 even though they appear after this state */
~  True()
~ THEN BEGIN 11 // from:
  SAY #15437 /* ~Привет, мелюзга. Странноватое место для прогулок, не правда ли? Мой спутник хочет тебе что-то сказать.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("SpokeToXzar","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #15582 /* ~Не желаю с тобой разговаривать!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  False()
~ THEN BEGIN 13 // from:
  SAY #16059 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 14 // from:
  SAY #16060 /* ~Как хочешь. Когда-нибудь я воткну в тебя кинжал, но пока что, от тебя было достаточно пользы. Пойдем, волшебник, ведь мы с тобой неразлучны до самой твоей смерти.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 15 // from:
  SAY #16061 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 16 // from:
  SAY #16062 /* ~Скатертью дорога, ничтожество! Отныне, советую спать с одним открытым глазом. Пойдем, волшебник! Я не собираюсь оставлять тебя здесь и тем самым пропустить момент твоей неминуемой смерти!~ */
  IF ~~ THEN EXIT
END
