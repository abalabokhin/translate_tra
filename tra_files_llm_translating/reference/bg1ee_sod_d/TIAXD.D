// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TIAXD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TIAXD~

IF ~~ THEN BEGIN 0 // from:
  SAY #3360 /* ~Ха! Это дело — жалкая затея! Это всего лишь узкая дорога, пересекающая путь странствий к величию Тиакса! Если бы не... хм... не долг перед стражей Врат Балдура, Тиакса вообще бы здесь не было! Поступайте, как знаете, но всё это напрасно! Тиакс должен править!~ */
  IF ~~ THEN EXTERN ~SATOS~ 6
END

IF ~~ THEN BEGIN 1 // from:
  SAY #3361 /* ~Хм, Тиакс не пытается, он делает, а вот это уже нехорошо. У этих монахов нечего красть!~ */
  IF ~~ THEN EXTERN ~AJANTD~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #3362 /* ~*ворчит* При правлении Тиакса паладины не будут такой занозой в заднице.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #3363 /* ~Тиакс ничего ему не сделал! Нет ничего плохого в том, что Тиакс тренирует свои навыки! В конце концов, они ему понадобятся... хе-хе... когда Тиакс найдет кого-нибудь, у кого будет что украсть.~ */
  IF ~~ THEN EXTERN ~AJANTD~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #3364 /* ~Твои оскорбления не задевают меня. Тиакс знает, что, в конце концов, он будет править.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #3365 /* ~Тиакс поступает так, как считает нужным, хотя кое-что плохое он иногда делает! Никто не станет скучать по этому дураку Утору. Он был посмешищем, а не человеком.~ */
  IF ~~ THEN EXTERN ~AJANTD~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #3366 /* ~Тиакс и его величие раздавят тебя как букашку, ты... ты... наглая БУКАШКА!~ */
  IF ~~ THEN EXIT
END
