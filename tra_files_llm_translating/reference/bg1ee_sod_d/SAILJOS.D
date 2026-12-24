// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAILJOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAILJOS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19629 /* ~Что тебе делать с пьяным матросом?
Что тебе делать с пьяным матросом?
Что тебе делать с пьяным матросом,
В такую рань?~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #19630 /* ~Запри его в карцер, пусть протрезвеет!
Запри его в карцер, пусть протрезвеет!
Запри его в карцер, пусть протрезвеет,
В такую рань!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #19631 /* ~Прицепи его к якорю, сбрось за борт!
Прицепи его к якорю, сбрось за борт!
Прицепи его к якорю, сбрось за борт,
В такую рань!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #19632 /* ~Раздень до трусов и помочись на него!
Раздень до трусов и помочись на него!
Раздень до трусов и помочись на него,
В такую рань!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #19633 /* ~Засунь его в ящик и мамаше отправь!
Засунь его в ящик и мамаше отправь!
Засунь его в ящик и мамаше отправь,
В такую рань!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
