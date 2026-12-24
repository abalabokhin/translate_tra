// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FALDOP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FALDOP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 4 3 even though they appear after this state */
~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #15468 /* ~Мы встретились вновь. Надеюсь, всё это время законы природы были под твоей непрестанной защитой? Думаю, мы должны возобновить наш прежний союз и в дальнейшем действовать вместе.~ */
  IF ~~ THEN REPLY #15469 /* ~Сейчас мне не нужна твоя помощь, но, быть может, она мне потребуется в будущем.~ */ GOTO 1
  IF ~~ THEN REPLY #15470 /* ~Хорошее предложение. Добро пожаловать обратно, Фалдорн.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15471 /* ~Хорошо, но не забывай, чему я учила тебя, <PRO_GIRLBOY>, обрати свой гнев против тех, кто угрожает Великой Матери.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #15514 /* ~Вместе мы всех заставим соблюдать законы природы, даже безжалостной силой, если потребуется.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #0 ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 3 // from:
  SAY #15430 /* ~Не могу больше выносить твоих слабостей. Если я хочу действовать, думаю, мне придется сделать это самой.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 4 // from:
  SAY #15436 /* ~Хорошо, но не забывай, чему я учила тебя, <PRO_GIRLBOY>, обрати свой гнев против тех, кто угрожает Великой Матери.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF WEIGHT #2 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16691 /* ~Я Фалдорн, одна из Теневых Друидов. Теневые Друиды — это орден друидов, которые верят в разрушительное воздействие цивилизации на природу. Я пришла сюда для разобщения тех орденов друидов, которые слишком слабы, чтобы разделять наши взгляды.~ */
  IF ~~ THEN SOLVED_JOURNAL #27061 /* ~Фалдорн и Теневые Друиды
Под воздействием очарования Фалдорн сказала мне, что она принадлежит к Теневым Друидам, ордену друидов, которые считают влияние человеческой цивилизации на природу разрушительным.~ */ EXIT
END
