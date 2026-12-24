// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARRIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARRIJ~

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16697 /* ~Ты не лучше, чем госпожа Силке! Это тебе еще аукнется, помяни мои слова.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #16698 /* ~Что ж, полагаю, теперь у меня, наконец, появится возможность поработать над новой балладой, которую я задумал... Бьюсь об заклад, ты ни за что не догадаешься, кто будет в главных ролях!~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("GarriP")
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #28178 /* ~Не слушай его, Ски. Он издевается над тобой.~ [NEG3C] */
  IF ~~ THEN EXTERN ~NEGOBB02~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #28333 /* ~Твоя своенравная группа напомнила мне мою бывшую труппу, за исключением того, что ты, кажется, был полностью причастен к злодеяниям. Я же, наоборот, всегда стремился к благосклонности богов.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 47
END

IF ~~ THEN BEGIN 4 // from:
  SAY #30397 /* ~<CHARNAME>, ты сомневаешься в моей верности?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 101
END

IF ~~ THEN BEGIN 5 // from:
  SAY #30544 /* ~Что? Если я что-то и говорил про Дорна, то естественно в шутку. Я не...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 152
END

IF ~~ THEN BEGIN 6 // from:
  SAY #30397 /* ~<CHARNAME>, ты сомневаешься в моей верности?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 192
END

IF ~~ THEN BEGIN 7 // from:
  SAY #30544 /* ~Что? Если я что-то и говорил про Дорна, то естественно в шутку. Я не...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 243
END
