// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CYTHAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CYTHAN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20389 /* ~М-м... итак, ты снова здесь. Будь в твоей голове побольше мозгов, <CHARNAME>, у тебя не возникло бы мысли заявляться сюда. Не знаю, как тебе удалось избежать ловушки моего господина в Кендлкипе, но дальше этого места тебе не пройти. Зачем тебе понадобилось возвращаться сюда? Могу предположить, теперь ты идешь непосредственно за Саревоком?~ */
  IF ~~ THEN REPLY #20390 /* ~Кто ты такая, чтобы угрожать мне?~ */ GOTO 1
  IF ~~ THEN REPLY #20391 /* ~Кое-кто сказал мне, что сюда стоит заглянуть.~ */ GOTO 4
  IF ~~ THEN REPLY #20392 /* ~Заткнись и защищайся!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20393 /* ~Сколько гнева и решимости! Я Ситандрия, супруга Саревока. Я была с ним еще до того, как он узнал о своем истинном наследии. О наследии, которое ТЫ разделяешь с ним. Он будет рад узнать, что я убила тебя... возможно, этого будет достаточно, чтобы я смогла снова стать его возлюбленной.~ */
  IF ~~ THEN REPLY #20394 /* ~Так ты одна из его любовниц. И что с того?! Защищайся!~ */ GOTO 2
  IF ~~ THEN REPLY #20395 /* ~Сомневаюсь, что ты когда-нибудь станешь его «возлюбленной». Саревок насквозь пропитан злом... Помоги мне одолеть его, и я отпущу тебя.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0
  SAY #20397 /* ~Я не так уж беззащитна, <CHARNAME>. Я умелая вызывательница, по крайней мере, так обо мне говорят. Придите, мои любимчики, и сделайте то, что обычно делаете с незваными гостями!~ */
  IF ~~ THEN DO ~CreateCreature("ARGHH",[835.718],S)
CreateCreature("UGHH",[795.654],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #20398 /* ~Какое милое предложение. Я никогда не предам своего господина. Можешь попробовать свои хитрости на Тамоко, уверена, она будет куда восприимчивее к твоим уговорам. Никогда не понимала, что Саревок в ней нашел. Но хватит об этом! Придите, мои зверушки, и сделайте то, что обычно делаете с незваными гостями!~ */
  IF ~~ THEN DO ~CreateCreature("ARGHH",[835.718],S)
CreateCreature("UGHH",[795.654],S)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #20399 /* ~Кто сказал тебе явиться сюда?! Кто предал моего господина?! Это была Тамоко, ведь так? Я всегда знала, что она вероломная шлюха! Впрочем, не важно, она это сделала или нет, важно то, что ты сейчас умрешь!~ */
  IF ~~ THEN DO ~CreateCreature("ARGHH",[835.718],S)
CreateCreature("UGHH",[795.654],S)
Enemy()
~ EXIT
END

IF ~  HPPercentLT(Myself,50)
~ THEN BEGIN 5 // from:
  SAY #20400 /* ~Погоди! Не убивай меня... пожалуйста. Я... я скажу, где искать моего господина. Тебе нужно идти в Ниж... Нижний Погреб. Там ты и найдешь Саревока. В Нижний Погреб можно попасть через канализацию... Пожалуйста, отпусти меня теперь... Мне стыдно, что мне не хватило храбрости.~ */
  IF ~~ THEN REPLY #20401 /* ~Еще бы тебе не было стыдно, трусиха. Сейчас ты умрешь!~ */ GOTO 6
  IF ~~ THEN REPLY #20402 /* ~Отдай всё, что у тебя есть, и убирайся с моих глаз!~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #20403 /* ~Тебе незнакомо милосердие? Вы с Саревоком еще больше похожи, чем он мог себе представить.~ */
  IF ~~ THEN EXIT
  IF ~  !Dead("Krystin")
!Dead("Slythe")
!GlobalGT("SarevokBehavior","GLOBAL",0)
~ THEN UNSOLVED_JOURNAL #26925 /* ~По следам Саревока
Когда Ситандрия признала свое поражение, она сказала, что я смогу найти Саревока в Нижнем Погребе — это бордель, куда можно попасть через канализацию Врат Балдура.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #20405 /* ~Забирай всё! Это уже ничего не значит. Моя жизнь кончена.~ */
  IF ~~ THEN DO ~ActionOverride("ARGHH",DestroySelf())
ActionOverride("UGHH",DestroySelf())
GiveItem("SCRL2L",LastTalkedToBy)
GiveItem("SCRL2M",LastTalkedToBy)
GiveItem("SCRL3F",LastTalkedToBy)
EscapeArea()
~ EXIT
  IF ~  !Dead("Krystin")
!Dead("Slythe")
!GlobalGT("SarevokBehavior","GLOBAL",0)
~ THEN DO ~ActionOverride("ARGHH",DestroySelf())
ActionOverride("UGHH",DestroySelf())
GiveItem("SCRL2L",LastTalkedToBy)
GiveItem("SCRL2M",LastTalkedToBy)
GiveItem("SCRL3F",LastTalkedToBy)
EscapeArea()
~ UNSOLVED_JOURNAL #26925 /* ~По следам Саревока
Когда Ситандрия признала свое поражение, она сказала, что я смогу найти Саревока в Нижнем Погребе — это бордель, куда можно попасть через канализацию Врат Балдура.~ */ EXIT
END
