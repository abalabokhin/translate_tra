// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ENTAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ENTAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 7 2 even though they appear after this state */
~  IsGabber("Skie")
~ THEN BEGIN 0 // from:
  SAY #32846 /* ~Ски! С кем это ты там шляешься?~ */
  IF ~~ THEN EXTERN ~SKIEJ~ 9
END

IF WEIGHT #3 /* Triggers after states #: 7 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #1517 /* ~Кто ты? Что ты делаешь в моем поместье? Стража! У нас вторжение!~ */
  IF ~~ THEN DO ~SetGlobal("EntarCalled","GLOBAL",1)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
Shout(99)
CreateCreature("GUARD",[188.1064],NE)
CreateCreature("GUARD",[215.1080],NE)
CreateCreature("GUARD",[251.1070],NE)
EscapeArea()
~ EXIT
  IF ~  IsValidForPartyDialogue("Skie")
~ THEN EXTERN ~SKIEJ~ 9
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6136 /* ~Я Энтар Сильвершилд, один из Великих Герцогов Врат Балдура. Я многое могу поведать тебе, <BROTHERSISTER>. Возможно, тебе хотелось бы услышать о Железном Троне. Эта торговая организация появилась во Вратах Балдура недавно. Многие обеспокоены действиями Железного Трона, но они обещали поставлять нам железо, которое стало крайне редким ресурсом в последнее время. Мы с подозрением относимся к Амну, нашему соседу на юге. Мы думаем, что Амн заключил союз с Зентаримом, чтобы захватить наш славный город. Однако Скар считает, что улики против Амна нашлись слишком быстро, как будто кто-то пытается подставить Амн, чтобы испортить отношения между двумя нашими державами. И раз уж мы друзья, я должен сказать тебе еще кое-что, у меня есть очень красивая дочь. Ее зовут Ски, и она уже достигла брачного возраста.~ */
  IF ~~ THEN JOURNAL #6598 /* ~Под воздействием очарования Энтар Сильвершилд многое рассказал мне. Железный Трон обосновался во Вратах Балдура недавно и пытается продавать железо городу. Великие Герцоги обеспокоены возможным вторжением из Амна и относятся к Железному Трону серьезно, несмотря на некоторые неясности по поводу их намерений.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #32849 /* ~С друзьями? Надеюсь, что нет. Я вижу с тобой парня, с которым ты уже как-то сбегала. Странно, что он вернулся во Врата Балдура.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #32850 /* ~Ни на секунду не сомневайся, дорогая Ски, будто я не знаю, что у тебя на уме, и я этого не потерплю! С этим простаком не может быть и намека на продолжение рода. Почему ты так упорно подкидываешь мне эти бесконечные трудности? Наша жизнь достаточно сложна и без твоих выходок. А теперь, пожалуйста, выведи их из нашего дома, иначе я позову стражу.~ */
  IF ~~ THEN EXTERN ~SKIEJ~ 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #32852 /* ~И НИ слова больше. Увидимся за ужином, у нас важные гости. Теперь, когда ты достигла брачного возраста, для тебя нужно подобрать подходящего мужа. Не то чтобы он уже дал свое согласие, но вопрос решен. На этом я удаляюсь. Ски, я требую, чтобы они ушли.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #32848 /* ~С друзьями? Но я вижу убийцу твоего брата. Довериться тебе, дворф, было ошибкой, которую я не совершу дважды. Зачем ты здесь? Чтобы позлорадствовать? Или попросить прощения? Ты не получишь ни того, ни другого. Забирай своих так называемых друзей и уходи, Ски, иначе я устраню их навсегда.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  !IsValidForPartyDialogue("Skie")
IsValidForPartyDialogue("Kagain")
~ THEN BEGIN 7 // from:
  SAY #32858 /* ~Убирайся. Убирайся! Тебе недостаточно смерти моего сына? Стража!~ */
  IF ~~ THEN DO ~SetGlobal("EntarCalled","GLOBAL",1)
SaveObjectLocation("GLOBAL","DefaultLocation",Myself)
Shout(99)
CreateCreature("GUARD",[188.1064],NE)
CreateCreature("GUARD",[215.1080],NE)
CreateCreature("GUARD",[251.1070],NE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #32859 /* ~У меня нет на это времени. А теперь, пожалуйста, выведи это отребье из нашего дома, иначе я позову стражу.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
