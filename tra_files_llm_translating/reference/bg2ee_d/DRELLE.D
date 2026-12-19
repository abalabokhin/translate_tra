// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRELLE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRELLE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59630 /* ~Awaken. Awaken and hear me.~ [ELLESD01] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut68b")
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #59631 /* ~I bring visions of warning, of what is happening now and what may happen soon.~ [ELLESD02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #59632 /* ~This image will speak true, for you are of two sides, and the liars have said their part.~ [ELLESD03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #59633 /* ~You travel in search of yourself, divided, splintered. There is a piece of you missing. ~ [ELLESD04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #59634 /* ~The hole inside you fills with death, with darkness, while another—Irenicus—kills with your strength. ~ [ELLESD05] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #59635 /* ~Look. Look at the destruction he has wrought. See the corruption that he brings.~ [ELLESD06] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut68c")
~ EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 6 // from:
  SAY #59636 /* ~He has stolen your future to replace his own, avoided his proper fate. This must be undone!~ [ELLESD07] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #59637 /* ~For your sake, and theirs, you must take back what has been stolen. ~ [ELLESD08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #59638 /* ~If their lives are not enough, then think of your own. You will lose yourself to the hole within.~ [ELLESD09] */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #59639 /* ~Yours is the potential to be your own worst enemy... or your own savior.~ [ELLESD10] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut68e")
~ EXIT
END
