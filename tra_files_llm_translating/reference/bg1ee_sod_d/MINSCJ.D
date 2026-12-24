// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINSCJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINSCJ~

IF ~  GlobalTimerExpired("Minsc","GLOBAL")
Global("HelpMinsc","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #16716 /* ~Мы слишком медлим! Моя подопечная в ужасной опасности! Если мы сейчас же не отправимся, значит, у тебя кишка тонка!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Minsc","GLOBAL",SIX_DAYS)
SetGlobal("HelpMinsc","GLOBAL",1)
~ JOURNAL #4344 /* ~Минск начинает терять терпение, и мне нужно как можно скорее отправиться на спасение его подруги. До этого он говорил, что ее держат в каком-то лагере гноллов, к западу от Нашкеля.~ */ EXIT
END

IF ~  GlobalTimerExpired("Minsc","GLOBAL")
Global("HelpMinsc","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #16717 /* ~Сначала ты соглашаешься помочь мне, а теперь нарушаешь свое же слово бездействием! Я этого не потерплю! Почувствуй гнев Минска и Бу!~ */
  IF ~~ THEN DO ~SetGlobal("HelpMinsc","GLOBAL",2)
LeaveParty()
ChangeAIScript("WTASIGHT",CLASS)
Enemy()
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
!InParty("Dynaheir")
~ THEN BEGIN 2 // from:
  SAY #16718 /* ~За всю свою жизнь, мне еще не доводилось видеть такого поведения! И ты еще утверждаешь, что всегда поступаешь по-геройски? Ра-а-аргх!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF ~  HappinessLT(Myself,-290)
InParty("Dynaheir")
~ THEN BEGIN 3 // from:
  SAY #16719 /* ~Мы с Бу и так собирались уходить! За всю свою жизнь, мне еще не доводилось видеть такого поведения! И ты еще утверждаешь, что всегда поступаешь по-геройски? Скатертью дорога! Пойдем, Динахейр, я не буду чувствовать, что ты в безопасности, пока мы не уйдем отсюда.~ */
  IF ~~ THEN DO ~SetGlobal("DynaheirGone","GLOBAL",1)
ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",EscapeArea())
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #16720 /* ~Я очень опечален тем, что ты хочешь, чтобы Минск и Бу ушли. Если тебе когда-нибудь понадобится крепкий клинок, и еще более крепкий человек, владеющий им, обращайся ко мне без стеснения.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("MinscP")
~ EXIT
END

IF ~  False()
~ THEN BEGIN 5 // from:
  SAY #16721 /* ~Я очень опечален тем, что ты хочешь, чтобы Минск и Бу ушли. Если тебе когда-нибудь понадобится крепкий клинок, и еще более крепкий человек, владеющий им, обращайся ко мне без стеснения. Пойдем, Динахейр. Что бы ни случилось, со мной ты в безопасности.~ */
  IF ~~ THEN DO ~ActionOverride("Dynaheir",ChangeAIScript("",DEFAULT))
ActionOverride("Dynaheir",LeaveParty())
ActionOverride("Dynaheir",SetDialogue("DynahP"))
LeaveParty()
SetDialogue("MinscP")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #16722 /* ~Боюсь, куда идет Динахейр, туда и я! Либо мы вдвоем, либо никак.~ */
  IF ~~ THEN REPLY #16723 /* ~Тогда не будет никого. Вы мне не нужны.~ */ DO ~SetGlobal("DynaheirGone","GLOBAL",1)
ActionOverride("Dynaheir",EscapeArea())
EraseJournalEntry(27171)
EraseJournalEntry(27274)
EraseJournalEntry(27031)
LeaveParty()
EscapeArea()
~ SOLVED_JOURNAL #27029 /* ~Спасение Динахейр
Освободив Динахейр от гноллов, я отправил ее на все четыре стороны.~ */ EXIT
  IF ~~ THEN REPLY #16725 /* ~Раз так, я с радостью приму вас обоих.~ */ EXTERN ~DYNAHE~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #16724 /* ~~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28168 /* ~Ты слышал это, Бу? Возможно, она превратится в хомяка, и тогда у тебя появится маленький партнер для спарринга.~ [NED7] */
  IF ~~ THEN EXTERN ~NEERAJ~ 26
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28311 /* ~Не нравится мне это всё! Этот Дорн гордый и высокорослый, как черный жеребец, но его глаза наполнены яростью, как у кастрированного демона! Бу говорит, к нему лучше спиной не поворачиваться.~ */
  IF ~~ THEN EXTERN ~DORN~ 16
  IF ~  InParty("Jaheira")
~ THEN EXTERN ~JAHEIJ~ 9
  IF ~  InParty("xan")
~ THEN EXTERN ~XANJ~ 4
END

IF ~~ THEN BEGIN 10 // from:
  SAY #28976 /* ~Смотри, Бу! Он тоже сражается без оружия. Ты должен научить его некоторым из своих особых приемов.~ */
  IF ~~ THEN EXIT
  IF ~  InParty("VICONIA")
~ THEN EXTERN ~VICONJ~ 8
  IF ~  InParty("KHALID")
!InParty("VICONIA")
~ THEN EXTERN ~KHALIJ~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #28977 /* ~Исключение для пинка под зад! Бу любит этого лысого монаха всё больше и больше.~ */
  IF ~~ THEN EXTERN ~RSSORREM~ 2
END

IF ~~ THEN BEGIN 12 // from:
  SAY #28978 /* ~Бу тоже чувствует этот запах. Это смрад зла!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #28979 /* ~Столько задниц заслуживающих пинков, тут понадобится больше сапог! Мы с Бу поможем, хотя он, кажется, забыл свои сапоги в лагере.~ */
  IF ~~ THEN EXTERN ~RSGAMAZ~ 6
END

IF ~~ THEN BEGIN 14 // from:
  SAY #30377 /* ~Что такое, Бу? Кто-то сомневается в нашей преданности?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 91
END

IF ~~ THEN BEGIN 15 // from:
  SAY #30379 /* ~Ты осмелился назвать Бу ПЕСЧАНОЙ КРЫСОЙ! Забери назад столь злостное обвинение, дабы не получить могучими сапогами правосудия по своей заднице.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 92
END

IF ~~ THEN BEGIN 16 // from:
  SAY #30524 /* ~Но я ничего не говорил про Дорна. Ну, кроме того случая, когда мы с Бу обсуждали, имеет ли размер клыков полуорка какое-то отношение к...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 142
END

IF ~~ THEN BEGIN 17 // from:
  SAY #30526 /* ~Это не правда! Бу говорит только хорошее о наших компаньонах. Он вот буквально на днях любовался клыками Дорна, и я сказал, что...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 143
END

IF ~~ THEN BEGIN 18 // from:
  SAY #30377 /* ~Что такое, Бу? Кто-то сомневается в нашей преданности?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 182
END

IF ~~ THEN BEGIN 19 // from:
  SAY #30379 /* ~Ты осмелился назвать Бу ПЕСЧАНОЙ КРЫСОЙ! Забери назад столь злостное обвинение, дабы не получить могучими сапогами правосудия по своей заднице.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 183
END

IF ~~ THEN BEGIN 20 // from:
  SAY #30524 /* ~Но я ничего не говорил про Дорна. Ну, кроме того случая, когда мы с Бу обсуждали, имеет ли размер клыков полуорка какое-то отношение к...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 233
END

IF ~~ THEN BEGIN 21 // from:
  SAY #30526 /* ~Это не правда! Бу говорит только хорошее о наших компаньонах. Он вот буквально на днях любовался клыками Дорна, и я сказал, что...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 234
END
