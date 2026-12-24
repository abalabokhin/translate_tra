// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DRUNK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DRUNK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5018 /* ~Привет, <GIRLBOY>, как твои дела? Хе-хе, я, кажись, забыл дорогу *икает* домой. Ну да ладно, не важно, давай-ка ты лучше сюда все свои денежки.~ */
  IF ~~ THEN REPLY #5019 /* ~Эй, послушай, дружок, я не собираюсь отдавать тебе все свои деньги.~ */ GOTO 2
  IF ~~ THEN REPLY #5020 /* ~Ладно, вот все мои деньги. Надеюсь, тебе они пригодятся.~ */ GOTO 1
  IF ~~ THEN REPLY #5021 /* ~Ты напрашиваешься на неприятности, дружище! Почему бы тебе не исчезнуть, пока еще цел?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.1 3.0
  SAY #5022 /* ~*рыгает* Рад, что ты знаешь, как для тебя будет лучше.~ */
  IF ~~ THEN DO ~TakePartyGold(1000000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #5023 /* ~Неверный ответ, <GIRLBOY>. *икает* Тебе надо было отдать мне деньги, как я и просил. Ты хоть знаешь, кто я? Поделюсь с тобой маленьким секретом... Я ЛИЧ. Да-а, и владею мощной магией, а ты меня злишь. У тебя есть последний шанс отдать мне все свои деньги! *икает*~ */
  IF ~~ THEN REPLY #5024 /* ~Слышь, мужик, я ничего тебе не дам. Отвали.~ */ GOTO 3
  IF ~~ THEN REPLY #5025 /* ~Ладно, забирай всё что есть.~ */ GOTO 1
  IF ~~ THEN REPLY #5026 /* ~Так если ты лич, мне придется уничтожить тебя!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2
  SAY #5027 /* ~Эй, <GIRLBOY>, ты что, не догоняешь, а? Я сам могу уничтожить тебя своей могучей магической силой. Так что выбирай, смерть или... или... или чего там?~ */
  IF ~~ THEN REPLY #5028 /* ~Ладно, вот все мои деньги. Ты уж прости, мне не хотелось так тебя разозлить.~ */ GOTO 1
  IF ~~ THEN REPLY #5029 /* ~Я ухожу. Пока.~ */ GOTO 4
  IF ~~ THEN REPLY #5030 /* ~Иди ты к дьяволу, старый бездельник!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2
  SAY #5031 /* ~Эй! Чего это ты, э-э-э...~ */
  IF ~~ THEN DO ~ApplySpell(Myself,SURE_SLEEP)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6126 /* ~Хе-хе, я пьян. Что ты хочешь от меня услышать? Что я в другой жизни был каким-нибудь надменным, ищущим приключений сыном короля, и что я просто шатаюсь тут по трущобам, и жду, пока мой народ не восстанет и не вернет меня назад? Дьявол, здесь что, все такие?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 6 // from:
  SAY #8981 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
