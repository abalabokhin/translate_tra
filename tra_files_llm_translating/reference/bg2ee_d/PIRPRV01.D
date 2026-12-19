// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPRV01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPRV01~

IF ~~ THEN BEGIN 0 // from:
  SAY #48277 /* ~I'm not the last, pirate scum!~ */
  IF ~~ THEN EXTERN ~PIRGRD01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #48279 /* ~We will not stop until you're wiped from the face of Toril! You cannot continue to get away with murder!~ */
  IF ~~ THEN EXTERN ~PIRGRD01~ 2
END

IF ~Exists("pirexe01")~ THEN BEGIN 2 // from:
  SAY #48281 /* ~Desharik is no match for the privateers, pirate. You tell him that.~ */
  IF ~~ THEN EXTERN ~PIRGRD01~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #48285 /* ~Tell him that his death is coming. Tell him the privateers are coming!~ */
  IF ~~ THEN EXTERN ~PIRGRD01~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #48290 /* ~For Amn!~ */
  IF ~~ THEN DO ~ActionOverride("pirexe01",Attack("pirprv01"))


~ EXIT
END

IF ~True()~ THEN BEGIN 5 // from:
  SAY #61290 /* ~Leave me be!~ */
  IF ~~ THEN EXIT
END
