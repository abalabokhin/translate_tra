// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPFARM03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPFARM03~

IF ~~ THEN BEGIN 0 // from:
  SAY #40582 /* ~An' this one was worse than all the others! All of them! My farm was completely sotted!~ */
  IF ~~ THEN EXTERN ~KPFARM02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #40587 /* ~Well, either the dike needs to be fixed, or all of our farmholds have to be rebuilt. Or both. Or there's going to be a LOT of angry people!~ */
  IF ~~ THEN EXTERN ~KPDOMO01~ 106
END

IF ~~ THEN BEGIN 2 // from:
  SAY #40606 /* ~Well, let's get back, then, and start rebuilding what we can...~ */
  IF ~~ THEN EXTERN ~KPFARM02~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #40610 /* ~You've done little else here than add to our miseries, <PRO_LADYLORD> <CHARNAME>!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #40613 /* ~You're no <PRO_LADYLORD> fit to rule us!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #40627 /* ~You... you are our <PRO_LADYLORD> and you intend to do NOTHING?!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 1
END

IF ~~ THEN BEGIN 6 // from:
  SAY #40631 /* ~Well... I suppose that's better than nothing...~ */
  IF ~~ THEN EXTERN ~KPFARM01~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #40636 /* ~Do you not understand, my <PRO_LADYLORD>?! We've been wiped out! You... you've GOT to help us!~ */
  IF ~~ THEN EXTERN ~KPFARM04~ 1
END
