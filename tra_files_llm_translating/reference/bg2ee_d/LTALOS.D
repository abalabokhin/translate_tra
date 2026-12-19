// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LTALOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LTALOS~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #26568 /* ~One for Talos. *gulp* One for me. *gulp*~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #26569 /* ~Lester's a good man. Just won't stay dead... where's that Baalor Ale?~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #26570 /* ~Blessed be chaos! Blessed be the sweet nectar of chaos! Blessed be the numbing effects of said nectar! Blessed be the inflated sense of self-worth!~ */
  IF ~~ THEN EXIT
END
