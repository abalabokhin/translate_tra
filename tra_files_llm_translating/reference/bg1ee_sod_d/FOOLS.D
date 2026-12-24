// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FOOLS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FOOLS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #19560 /* ~Эй, опрокинь стаканчик с Горпелом Хиндом и его отрядом Веселых Придурков.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Dead("GORPEL")
~ THEN BEGIN 1 // from:
  SAY #19612 /* ~Мне нужно идти. Приятно было подружиться с тобой, но эта дружба навлекла на нас тьму. Горпел Хинд, наш лидер и единомышленник, пал в этом пустячном сражении.~ */
  IF ~~ THEN DO ~ActionOverride("FARLUCK",EscapeArea())
ActionOverride("TURPIN",EscapeArea())
ActionOverride("NELIK",EscapeArea())
~ EXIT
END

IF WEIGHT #1 ~  Dead("GRETEK")
Dead("PARGUS")
Dead("WILF")
Dead("NADER")
Dead("ARLIN")
Dead("CATURAK")
~ THEN BEGIN 2 // from:
  SAY #19613 /* ~Славное вышло сражение, мне было приятно драться с тобой плечом к плечу. А теперь нам пора идти и где-нибудь залечить свои раны. Не думаю, что бармен позволит нам и дальше так веселиться. Рад был познакомиться с тобой, <CHARNAME>, а ты не из робкого десятка, будь осторожнее по ночам.~ */
  IF ~~ THEN DO ~ActionOverride("FARLUCK",EscapeArea())
ActionOverride("TURPIN",EscapeArea())
ActionOverride("NELIK",EscapeArea())
ActionOverride("GORPEL",EscapeArea())
~ EXIT
END
