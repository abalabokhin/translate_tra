// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GARRIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GARRIP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from: 2.1
  SAY #15773 /* ~Что ж, полагаю, теперь у меня, наконец, появится возможность поработать над новой балладой, которую я задумал... Бьюсь об заклад, ты ни за что не догадаешься, кто будет в главных ролях!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #15774 /* ~Ты не лучше, чем госпожа Силке! Это тебе еще аукнется, помяни мои слова.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
EscapeArea()
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #15778 /* ~А вот и ты! И как раз вовремя. Мне нужен материал для еще нескольких стихов, которые я собираюсь посвятить нашей дружбе.~ */
  IF ~~ THEN REPLY #15781 /* ~Мне будет приятно снова быть рядом с тобой. Хороший бард — всегда желанный спутник.~ */ GOTO 3
  IF ~~ THEN REPLY #15782 /* ~Извини, но я пока не хочу принимать тебя обратно.~ */ GOTO 0
END

IF ~  False()
~ THEN BEGIN 3 // from: 2.0
  SAY #15796 /* ~Мы с тобой, без сомнения, стоим у истоков эпической поэмы. Веди!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END
