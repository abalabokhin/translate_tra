// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8792 /* ~Не хочу показаться неприветливым, но я не люблю, когда всякие вооруженные до зубов личности, приходят ко мне домой без приглашения. Пожалуйста, выйди тем же путем, каким тебя сюда занесло.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8793 /* ~Мне бы не хотелось звать стражу, но если придется, я это сделаю.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8794 /* ~Возможно, я бы не возражал против твоего общества, если бы пригласил тебя сам. Пожалуйста, покинь мой дом.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
CheckStatGT(Myself,0,GOLD)
~ THEN BEGIN 3 // from:
  SAY #8795 /* ~Я не часто выхожу из дома, поэтому мало знаю о том, что происходит в городе. Почему бы тебя не взять этот золотой и не пойти повеселиться на рыночной площади? Там можно найти себе занятие, это уж точно.~ */
  IF ~~ THEN DO ~GivePartyGold(1)
~ EXIT
END

IF WEIGHT #1 ~  ReputationLT(Player1,3)
~ THEN BEGIN 4 // from:
  SAY #9175 /* ~Оставь меня! Тебе здесь больше не рады!~ */
  IF ~~ THEN EXIT
END
