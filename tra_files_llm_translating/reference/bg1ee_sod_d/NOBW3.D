// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBW3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBW3~

IF ~~ THEN BEGIN 0 // from:
  SAY #3740 /* ~Похоже, тебе понадобится удача, дорогуша.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6325 /* ~Хотя с моей стороны это и не прилично, общаться с теми, кто ниже меня по положению, но я нахожу, что ты обладаешь неким непреодолимым обаянием. Поэтому я расскажу тебе всё, что захочешь. Думаю, тебе будет интересно узнать про последний бал, который я посетила. Это было чудесно, я была в центре внимания.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9131 /* ~Не смей больше подходить ко мне!~ */
  IF ~~ THEN EXIT
END
