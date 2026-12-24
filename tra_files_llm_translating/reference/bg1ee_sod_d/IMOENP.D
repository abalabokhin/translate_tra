// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IMOENP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IMOENP~

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #16408 /* ~Просто... вот так просто? Но мы же с тобой не разлей вода и всё такое! Мы ведь дружим уже столько лет! Думаю... думаю, я просто подожду, пока снова тебе не понадоблюсь, а это случится! Вот увидишь!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
~ THEN BEGIN 1 // from:
  SAY #16411 /* ~Ну и ладно! В любом случае, тебя словно подменили с тех пор, как наша дружба дала трещину. Теперь с тобой уже не так весело. Надо мне было остаться в Кендлкипе, вместо того, чтобы тратить время с такой помойной дешевкой, как ты.~ */
  IF ~~ THEN DO ~EscapeArea()
SetGlobal("KickedOut","LOCALS",1)
ChangeAIScript("",DEFAULT)
~ EXIT
END

IF ~  !HappinessLT(Myself,UNHAPPY_ANGRY_BOUNDARY)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 2 // from:
  SAY #16412 /* ~Тебя долго не было, чудачина! Я знала, что ты вернешься! Давай продолжим наше путешествие, а?~ */
  IF ~~ THEN REPLY #16413 /* ~Прости, малышка, но сейчас мне не нужна твоя компания.~ */ GOTO 3
  IF ~~ THEN REPLY #16414 /* ~Прости, что пришлось заставить тебя ждать. Пошли.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #16415 /* ~Ох, ладно! Я просто поброжу здесь вокруг, пока ты не поймешь, что не можешь жить без малышки Имоен. И ты знаешь, что так и будет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #16416 /* ~Еще бы! У нас будут полные карманы приключений еще до окончания ночи!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END
