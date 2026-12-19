// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWB5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWB5~

IF ~~ THEN BEGIN 0 // from:
  SAY #8811 /* ~I shall not stand here and listen to this dwarven self-loathing any longer. Truly, you are the one who wallows though in self-pity.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #8812 /* ~So... what draws you to this part of Faerûn? Amn? Athkatla? I seem to recall you mentioning something about a mission or some bother.~ [VICONI67] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8813 /* ~I have to rescue Imoen. She's been my companion since I was young.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8995 /* ~Shut up.~ */
  IF ~~ THEN EXIT
END
