// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRORC02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRORC02~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #33542 /* ~Pleeze, mercy on us! Me sorry. Don't kill. Me just following orders. Didn't want to eat children or kick old people. Just job! ~ */
  IF ~~ THEN REPLY #33543 /* ~Foul orc! You will suffer the same fate as all your kind! ~ */ GOTO 2
  IF ~~ THEN REPLY #33544 /* ~Flee from here, foul creature, and never harm another!~ */ GOTO 1
  IF ~~ THEN REPLY #37412 /* ~Cowardly creature, have some dignity in death even if you had none in life.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #33545 /* ~Tank yous, tank yous. I promising, no more killings here. Not as job, anyway. Maybe hobby. That okay, I think.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #37431 /* ~Gah! No fun! Help meeeees!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #37432 /* ~Dig...? You torment wit funny words and projecting voice. You gonna kill, just says so. I scream now. Gaaaahh!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
