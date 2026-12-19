// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRBOB01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRBOB01~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #48255 /* ~Meat and grog, innkeep!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #48256 /* ~Blasted crew! Think they can drink me under the table! I'll show 'em!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #48257 /* ~By Umberlee's teat, where is my meat and grog?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #48258 /* ~Cursed Desharik! Charging fees like a stuffed-tunic harbormaster... he won't be a pirate lord forever, says I!~ */
  IF ~~ THEN EXIT
END
