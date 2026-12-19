// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWNUL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWNUL~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #21315 /* ~Well, the choice is yours. If you change your mind and wish to collect, I would consider it. I wouldn't wait too long, however. Eventually, I'll do it myself.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #21316 /* ~In defense of virtue!~ [MAZZY11] */
  IF ~~ THEN REPLY #21328 /* ~Hold! You tread on sacred ground. Only those who serve the Unseeing Eye may enter. I am Gaal, high priest of the One God.~ [GAAL02] */ GOTO 2
  IF ~~ THEN REPLY #21329 /* ~Watch yerself here.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #21317 /* ~I shall overcome!~ [MAZZY12] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #21318 /* ~~ [MAZZY13] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 4 // from:
  SAY #21319 /* ~~ [MAZZY14] */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #21320 /* ~The tale of your deed has already reached my ear, as such things tend to. Well done, I say! Your reward is well earned.~ [RENAL10] */
  IF ~~ THEN REPLY #21331 /* ~I'm not here to be talkin'.~ */ GOTO 6
  IF ~~ THEN REPLY #21332 /* ~Go an' talk to Renal, that's what I suggest.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #21321 /* ~Undroppable helmet with no animation~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #21322 /* ~Aran Linvail~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 8 // from:
  SAY #21323 /* ~Aran Linvail~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 9 // from:
  SAY #21325 /* ~Ye've made quite th' mistake, showin' yer face around here!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 10 // from:
  SAY #21326 /* ~Aye now. You there! You a friend of Gaelan's? Me boss says ye're welcome to enter, if ye likes.~ */
  IF ~~ THEN EXIT
END
