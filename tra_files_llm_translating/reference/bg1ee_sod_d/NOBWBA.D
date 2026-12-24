// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBWBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBWBA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #1640 /* ~Насколько я слышала, этот новичок из Железного Трона, Саревок, не женат. Я планирую это изменить.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27328 /* ~Расследование деятельности Железного Трона
Саревок, сын одного из руководителей Железного Трона, становится всё более и более популярным во Вратах Балдура.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #1641 /* ~Надеюсь, моя дочь вернется в город. В последнее время бандиты стали такими жестокими.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #1642 /* ~Не можешь ли ты отойти? Мне неприятно находиться рядом с теми, кто ниже меня по статусу.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6326 /* ~Хотя с моей стороны это и не прилично, общаться с теми, кто ниже меня по положению, но я нахожу, что ты обладаешь неким непреодолимым обаянием. Поэтому я расскажу тебе всё, что захочешь. Думаю, тебе будет интересно узнать про последний бал, который я посетила. Это было чудесно, я была в центре внимания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9123 /* ~Не смей больше подходить ко мне!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(6,4)
~ THEN BEGIN 5 // from:
  SAY #17994 /* ~Мне никогда не нравились платья, которые шьет Эльма Спитрек. Работа небрежная, да и ткань грубая. Никогда не понимала, почему ее так высоко ценят в кругах моды Вотердипа. Думаю, слепой гоблин и тот мог бы сшить платье лучше.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(6,5)
~ THEN BEGIN 6 // from:
  SAY #17995 /* ~Очень интересно... Если смешать мандрагору и белладонну, мир начинает замедляться, а кролики пытаются украсть мои штаны. Лорд Энгльс утверждает, что в этом замешано чье-то воплощение, но мне кажется, что он просто несет чушь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  RandomNum(6,6)
~ THEN BEGIN 7 // from:
  SAY #17996 /* ~Прошу прощения, но я не нахожу ни одной причины для разговора с всякими паршивыми и чумазыми искателями приключений. Иди куда-нибудь и играй там со своими ничтожными мечами и заклинаниями, но только, пожалуйста, подальше от меня.~ */
  IF ~~ THEN EXIT
END
