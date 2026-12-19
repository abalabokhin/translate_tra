// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GROMG02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GROMG02~

IF ~~ THEN BEGIN 0 // from:
  SAY #64004 /* ~If you know what's good for you, you'll all head back to your homes.~ [2GROMG06] */
  IF ~~ THEN EXTERN ~SARMAN01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #64005 /* ~Clear these gates—you won't get another warning!~ [2GROMG07] */
  IF ~~ THEN EXTERN ~SARMEL01~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #64006 /* ~I told you to clear these gates! You brought this on yourselves! ~ [2GROMG08] */
  IF ~~ THEN EXTERN ~SARMEL01~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #64014 /* ~Slay the invaders! Attack!~ [2GROMG09] */
  IF ~~ THEN EXTERN ~SARMEL01~ 5
END
