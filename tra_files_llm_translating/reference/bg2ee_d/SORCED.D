// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SORCED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SORCED~

IF ~~ THEN BEGIN 0 // from:
  SAY #9274 /* ~Can we not come to some sort of agreement? I simply want to know what has provoked the druids of this region to such behavior.~ */
  IF ~~ THEN EXTERN ~VOICE~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #9275 /* ~Do you see that, Boo? There goes a nice man.~ */
  IF ~~ THEN EXTERN ~VOICE~ 10
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9276 /* ~Tell me, Edwina, would you like me to let out the seams on your robe? I am quite handy with a needle. You do, after all, have more, ah... bulk... in the upper chest area.~ [YOSHIM54] */
  IF ~~ THEN EXTERN ~VOICE~ 13
END
