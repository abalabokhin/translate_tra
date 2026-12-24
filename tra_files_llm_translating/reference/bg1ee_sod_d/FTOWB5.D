// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWB5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWB5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  ReputationLT(Player1,10)
~ THEN BEGIN 0 // from:
  SAY #8811 /* ~Пожалуйста, покинь мой дом. У нас тут нечего украсть.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  ReputationGT(Player1,9)
~ THEN BEGIN 1 // from:
  SAY #8812 /* ~Я тебя совсем не знаю, но не могу просить тебя уйти. В такие тяжелые времена никому не хочу отказывать в помощи.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8813 /* ~Я бы с удовольствием приготовила тебе вкусный ужин, но еды едва хватает для моей семьи. Возможно, ты останешься и насладишься комфортом моего скромного жилища? Хотя мне кажется, что у тебя вряд ли найдется время для отдыха. Желаю тебе всего наилучшего.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  ReputationLT(Player1,3)
~ THEN BEGIN 3 // from:
  SAY #8995 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
