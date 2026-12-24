// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWB4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWB4~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8807 /* ~Обычно я не отказываю незнакомым, но нам едва хватает еды, чтобы прокормить самих себя. Мне жаль.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8808 /* ~Пожалуйста, не плати воровством за мои хорошие манеры.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8809 /* ~Стража! Разберитесь с этим отребьем!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8810 /* ~Я бы с удовольствием приготовила тебе вкусный ужин, но еды едва хватает для моей семьи. Возможно, ты останешься и насладишься комфортом моего скромного жилища? Хотя мне кажется, что у тебя вряд ли найдется время для отдыха. Желаю тебе всего наилучшего.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8994 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
