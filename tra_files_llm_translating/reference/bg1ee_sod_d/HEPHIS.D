// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HEPHIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HEPHIS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19505 /* ~Девяносто девять кружек эля за стеной,
девяносто девять кружек эля!
Возьми одну и передай по кругу...
Девяносто восемь кружек эля за стеной!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #19506 /* ~Семьдесят шесть кружек эля за стеной,
семьдесят шесть кружек эля!
Возьми одну и передай по кругу...
Семьдесят пять кружек эля за стеной!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #19507 /* ~Тридцать восемь кружек эля за стеной,
тридцать восемь кружек эля!
Возьми одну и передай по кругу...
Тридцать семь кружек эля за стеной!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #19508 /* ~Две кружки эля за стеной,
Две кружки эля!
Возьми одну и передай по кругу...
Одна кружка эля за стеной!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(4)
~ THEN BEGIN 4 // from:
  SAY #19509 /* ~Одна кружка эля за стеной,
Последняя кружка эля!
Возьми ее и передай по кругу, и...

Проклятье, может, перестанешь лезть ко мне? Честное слово, в последнее время окружающие стали просто невыносимы! Так, на чем я остановился?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
