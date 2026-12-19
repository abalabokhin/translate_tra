// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ASHEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ASHEN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18443 /* ~Beneath the earth, our fates await us... and just think, we shan't need go far to lie in our graves!~ [HAERDA19] */
  IF ~~ THEN REPLY #18445 /* ~All that stand in my way shall fall!~ */ GOTO 1
  IF ~~ THEN REPLY #18446 /* ~Mmm... the sky, it is a brilliant azure shade. Pity you primes have only the one sun.~ [HAERDA20] */ GOTO 2
  IF ~~ THEN REPLY #18449 /* ~I won't be givin' 'em to you. Come and get 'em... if you can!~ */ GOTO 3
  IF ~~ THEN REPLY #18465 /* ~I shall be glad to dance to your tune... if you but learn to play.~ [HAERDA33] */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18456 /* ~Readier than a red-cheeked maiden, my friend.~ [HAERDA25] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18460 /* ~Aye! A fair gambit.~ [HAERDA29] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18462 /* ~Thy will be done.~ [HAERDA31] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #18466 /* ~Enter Haer'Dalis!~ [HAERDA34] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
