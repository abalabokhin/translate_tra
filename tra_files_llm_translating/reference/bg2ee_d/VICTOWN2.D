// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICTOWN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICTOWN2~

IF ~~ THEN BEGIN 0 // from:
  SAY #29406 /* ~Burn the drow!~ [VICTO201] */
  IF ~~ THEN EXTERN ~VICG2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29413 /* ~Burn her!~ [VICTO202] */
  IF ~~ THEN EXTERN ~VICONI~ 9
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #29459 /* ~She was up to no good, she was! Sneakin' around the markets, hidin' from us in her cloaks! A spy... or an assassin! Burn, I says!~ */
  IF ~~ THEN EXIT
END
