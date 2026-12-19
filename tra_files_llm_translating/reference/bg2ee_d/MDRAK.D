// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MDRAK.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MDRAK~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #70566 /* ~~ */
  IF ~~ THEN REPLY #70596 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #70570 /* ~~ */ GOTO 2
  IF ~~ THEN REPLY #70571 /* ~~ */ GOTO 3
  IF ~~ THEN REPLY #70572 /* ~~ */ GOTO 4
  IF ~~ THEN REPLY #70573 /* ~~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #70574 /* ~~ */
  IF ~~ THEN REPLY #70575 /* ~~ */ GOTO 5
  IF ~~ THEN REPLY #70576 /* ~~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #70577 /* ~~ */
  IF ~~ THEN REPLY #70578 /* ~~ */ GOTO 8
  IF ~~ THEN REPLY #70579 /* ~~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #70580 /* ~~ */
  IF ~~ THEN REPLY #70581 /* ~~ */ GOTO 4
  IF ~~ THEN REPLY #70582 /* ~~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.1 3.0 9.1
  SAY #70583 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4 1.0 2.1 3.1
  SAY #70584 /* ~~ */
  IF ~~ THEN REPLY #70585 /* ~~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #70586 /* ~~ */
  IF ~~ THEN REPLY #70587 /* ~~ */ GOTO 7
  IF ~~ THEN REPLY #70588 /* ~~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #70589 /* ~~ */
  IF ~~ THEN REPLY #70590 /* ~~ */ GOTO 8
  IF ~~ THEN REPLY #70591 /* ~~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 2.0 7.0 9.0
  SAY #70592 /* ~~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #70593 /* ~~ */
  IF ~~ THEN REPLY #70594 /* ~~ */ GOTO 8
  IF ~~ THEN REPLY #70595 /* ~~ */ GOTO 4
END
