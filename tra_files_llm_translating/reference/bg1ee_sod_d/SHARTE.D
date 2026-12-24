// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHARTE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHARTE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("TalkedTo","LOCALS",0)
HPPercentGT(StrongestOfMale,49)
~ THEN BEGIN 0 // from:
  SAY #498 /* ~Стой, странн<MANWOMAN>! Я ищу умелого воина для поединка. Я не сражаюсь с женщинами, так что только мужчина должен выступить вперед.~ */
  IF ~~ THEN REPLY #509 /* ~У меня нет времени на такие глупости.~ */ DO ~SetGlobal("TalkedTo","LOCALS",1)
~ GOTO 6
  IF ~~ THEN REPLY #510 /* ~Конечно, каковы правила и награда за победу?~ */ DO ~SetGlobal("TalkedTo","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #499 /* ~Если побеждаю я, ты даешь мне 20 золотых. В том маловероятном случае, если победа окажется на твоей стороне, я стану сражаться с тобой плечом к плечу.~ */
  IF ~~ THEN REPLY #511 /* ~Меня это не интересует.~ */ GOTO 6
  IF ~  PartyGoldGT(19)
InParty([0.0.0.0.0.FEMALE])
InParty([0.0.0.0.0.MALE])
~ THEN REPLY #512 /* ~Звучит неплохо.~ */ GOTO 2
  IF ~  PartyGoldGT(19)
!InParty([0.0.0.0.0.FEMALE])
~ THEN REPLY #515 /* ~Звучит неплохо.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.1 4.1
  SAY #500 /* ~Выступит ли вперед твой лучший воин? Я сражаюсь лишь с мужчинами, так что женщинам придется удовлетвориться просмотром. И даже не вздумай жульничать. Если кто-то еще попытается вмешаться в поединок, тут же умрет.~ */
  IF ~~ THEN DO ~SetGlobal("SHARTEELFIGHT","GLOBAL",1)
SetGlobal("SharteelKilledPlayer","AR3500",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2 4.2
  SAY #501 /* ~Выступит ли вперед твой лучший воин? И даже не вздумай жульничать. Если кто-то еще попытается вмешаться в поединок, тут же умрет.~ */
  IF ~~ THEN DO ~SetGlobal("SHARTEELFIGHT","GLOBAL",1)
SetGlobal("SharteelKilledPlayer","AR3500",0)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 17 14 13 12 9 5 even though they appear after this state */
~  Global("BeatSharteel","GLOBAL",3)
~ THEN BEGIN 4 // from:
  SAY #503 /* ~Собираешься попробовать еще раз? Если хочешь, чтобы из тебя выбили все сопли, буду рада услужить.~ */
  IF ~~ THEN REPLY #513 /* ~Я и так знаю, что проиграю.~ */ DO ~ChangeAIScript("SHARTEEL",OVERRIDE)
~ GOTO 6
  IF ~  InParty([0.0.0.0.0.MALE])
PartyGoldGT(19)
InParty([0.0.0.0.0.FEMALE])
~ THEN REPLY #514 /* ~Конечно, но на этот раз к тебе не будет такого снисхождения.~ */ GOTO 2
  IF ~  InParty([0.0.0.0.0.MALE])
PartyGoldGT(19)
!InParty([0.0.0.0.0.FEMALE])
~ THEN REPLY #516 /* ~Конечно, но на этот раз к тебе не будет такого снисхождения.~ */ GOTO 3
END

IF WEIGHT #1 ~  Global("BeatSharteel","GLOBAL",2)
~ THEN BEGIN 5 // from:
  SAY #505 /* ~Не могу поверить. Я побеждена, причем мужчиной. Видимо, я должна сдержать свое слово. Как бы глупо это ни звучало, но отныне мой меч будет служить твоему делу.~ */
  IF ~~ THEN REPLY #517 /* ~Вообще-то, мне не нужна твоя помощь.~ */ DO ~ClearActions(Myself)
ClearActions(StrongestOfMale)
AddexperienceParty(300)
ChangeAIScript("SHARTEEL",OVERRIDE)
SetGlobal("BeatSharteel","GLOBAL",5)
EscapeArea()
~ GOTO 7
  IF ~~ THEN REPLY #518 /* ~Хорошо, но лучше бы тебе доказать свою ценность.~ */ DO ~ClearActions(Myself)
ClearActions(StrongestOfMale)
ChangeAIScript("SHARTEEL",OVERRIDE)
~ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 0.0 1.0 4.0
  SAY #506 /* ~Увидев тебя впервые, мне показалось, что у тебя кишка тонка. Похоже, я была права. Скатертью дорога.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #507 /* ~Если из-за своей глупости, ты не можешь разглядеть мою ценность, это твоя проблема.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #508 /* ~Конечно, я докажу свою ценность! Не думаю, что для меня это будет слишком сложно.~ */
  IF ~~ THEN DO ~DestroyItem("MIHP1")
JoinParty()
~ EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 9 // from:
  SAY #2147 /* ~Зачем ты это делаешь, Анджело?~ */
  IF ~~ THEN EXTERN ~ANGELO~ 5
END

IF ~~ THEN BEGIN 10 // from:
  SAY #2148 /* ~С тобой говорит твоя дочь, Анджело, или ты уже забыл об этом?~ */
  IF ~~ THEN EXTERN ~ANGELO~ 6
END

IF ~~ THEN BEGIN 11 // from:
  SAY #6391 /* ~У тебя нет денег?! Ну, тогда придется содрать с тебя шкуру.~ */
  IF ~~ THEN DO ~DestroyItem("MIHP1")
ChangeAIScript("",OVERRIDE)
Enemy()
~ EXIT
END

IF WEIGHT #3 ~  Global("BeatSharteel","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #13960 /* ~Что ж, это было жалкое зрелище, но что поделать, мужчины — слабый пол. Спасибо за легкие деньги.~ */
  IF ~~ THEN DO ~ClearActions(Myself)
ClearActions(StrongestOfMale)
ApplySpell(Myself,HEAL_NO_VISUAL)
TakePartyGold(20)
ChangeAIScript("SHARTEEL",OVERRIDE)
SetGlobal("BeatSharteel","GLOBAL",3)
~ EXIT
END

IF WEIGHT #4 ~  HPPercentLT(StrongestOfMale,50)
~ THEN BEGIN 13 // from:
  SAY #13961 /* ~Такую бездарность, как ты, искате<SONDAUGHTER> приключений, я еще не встречала. Убирайся с глаз моих, пока меня не стошнило.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("TalkedTo","LOCALS",0)
!InParty([0.0.0.0.0.MALE])
~ THEN BEGIN 14 // from:
  SAY #13753 /* ~Женщина значит, да? Рада встрече. Если за тобой когда-нибудь увяжется мужик, приведи его сюда. Я с удовольствием разъясню ему, что к чему.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #13754 /* ~Ах, наконец-то я свободна от этого адского обязательства! Клянусь всеми богами в миллионе пантеонов, больше НИКОГДА в жизни не проиграю поединок ни одному мужеподобному отморозку.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #13755 /* ~Проклятье, проигрываешь один неплохой поединок какой-то тупоголовой деревенщине, а потом так тяжело расставаться. Не хочу этого говорить, но тебе удалось заслужить мое уважение.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  Global("Sharhit","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #10638 /* ~Я же сказала тебе, что дерусь только с мужчинами! Не трогай меня, а то пожалеешь и ты, и все кто будет рядом!~ */
  IF ~~ THEN DO ~DestroyItem("MIHP1")
ChangeAIScript("",OVERRIDE)
Enemy()
~ EXIT
END
