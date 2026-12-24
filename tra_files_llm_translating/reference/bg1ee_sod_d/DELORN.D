// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DELORN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DELORN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN BEGIN 0 // from:
  SAY #2863 /* ~Что за вторжение?! Говори, что ты здесь делаешь!~ */
  IF ~  Global("ASSNUTS","GLOBAL",1)
~ THEN REPLY #2985 /* ~Отдай мне свой компонент летучего корабля, или пожалеешь о последствиях!~ */ GOTO 1
  IF ~~ THEN REPLY #2986 /* ~Мои извинения, я здесь совсем недавно и еще очень плохо знаю это поместье. Я больше не доставлю беспокойства.~ */ GOTO 2
  IF ~~ THEN REPLY #2987 /* ~Остуди свой пыл! Я знаю о твоей миссии и хочу купить то, что ты охраняешь. Назови свою цену.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.1 4.1
  SAY #2988 /* ~Я дочь Шандалара, а не какая-то беспомощная девица! Если хочешь забрать у меня то, что я храню, тебе придется вырвать это из моих рук силой!~ */
  IF ~~ THEN DO ~ActionOverride("ITHMEERA",Enemy())
ActionOverride("HELSHARA",Enemy())
Enemy()
~ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.0 4.0
  SAY #2989 /* ~Ты не слуга! Ты здесь шпионишь или еще что похуже. И если тебе казалось, что ты сможешь застать меня врасплох, это было твоей большой ошибкой!~ */
  IF ~~ THEN DO ~ActionOverride("ITHMEERA",Enemy())
ActionOverride("HELSHARA",Enemy())
Enemy()
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 3 // from:
  SAY #2990 /* ~Нет такой обязанности, которая заставила бы тебя тайком пробраться в мою комнату! Всё, как и предполагал отец, и даже хуже. Воры проникли в дом, где мы тщетно искали уединения! Убирайся, пока дочь Шандалара не отправила тебя в могилу!~ */
  IF ~~ THEN REPLY #2992 /* ~Уже ухожу! Я больше не побеспокою тебя!~ */ GOTO 2
  IF ~~ THEN REPLY #2993 /* ~Пустые слова перепуганной девчонки! Давай сюда компонент летучего корабля!~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #2991 /* ~Твое предложение — еще большее оскорбление, чем вторжение в мои покои! Убирайся немедленно, пока ты еще в состоянии это сделать!~ */
  IF ~~ THEN REPLY #2995 /* ~Уже ухожу! Я больше не побеспокою тебя!~ */ GOTO 2
  IF ~~ THEN REPLY #2996 /* ~Пустые слова перепуганной девчонки! Давай сюда компонент летучего корабля~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #2994 /* ~Глупо нападать на паука в его собственном логове! Мы здесь хорошо защищены, и тебе придется сражаться не только со мной! На помощь! У нас вторжение!~ */
  IF ~~ THEN DO ~ActionOverride("ITHMEERA",Enemy())
ActionOverride("HELSHARA",Enemy())
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7093 /* ~Я Делорна, дочь великого мага Шандалара. Отец поручил мне продать кое-какие компоненты Великим Герцогам Врат Балдура. Они жизненно необходимы для постройки летучего корабля Халруаа. Хотя, ты, скорее всего, сможешь это сделать и за меня. Возьми мой компонент, если желаешь, он находится в столе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9118 /* ~Ты поступаешь плохо! Ты за это поплатишься!~ */
  IF ~~ THEN EXIT
END
