// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWB6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWB6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8814 /* ~Вряд ли ты найдешь здесь что-нибудь интересное. Я всего лишь обычная жительница этого города.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8815 /* ~Пожалуйста, веди себя прилично в моем доме. Мне бы очень не хотелось звать стражу. Они обычно проявляют излишнее усердие.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8816 /* ~Ты не оставляешь мне выбора! На помощь!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8817 /* ~Я бы с удовольствием приготовила тебе вкусный ужин, но еды едва хватает для моей семьи. Возможно, ты останешься и насладишься комфортом моего скромного жилища? Хотя мне кажется, что у тебя вряд ли найдется время для отдыха. Желаю тебе всего наилучшего.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  ReputationLT(Player1,3)
~ THEN BEGIN 4 // from:
  SAY #8996 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
