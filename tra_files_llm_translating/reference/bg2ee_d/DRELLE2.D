// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRELLE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRELLE2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #59640 /* ~Rise... rise and listen to what must be said. ~ [ELLESD11] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut70b")
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #59643 /* ~Your rest is deserved, but time grows short, and hope of victory is fading.~ [ELLESD12] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #59644 /* ~You have progressed despite your loss, but you must know that you are tainted and will not survive, no matter your power.~ [ELLESD13] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #59645 /* ~You must retrieve what was stolen, but you must also master what you have become. This, above all else, is vital!~ [ELLESD14] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut70c")
~ EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 4 // from:
  SAY #59646 /* ~Look to this grove when the time comes. This grove is your salvation. Here you will meet the test to come.~ [ELLESD15] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #59647 /* ~You must change what you are, for your own sake and for those whose lives are also in the balance.~ [ELLESD16] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut70d")
~ EXIT
END

IF ~NumTimesTalkedTo(3)
~ THEN BEGIN 6 // from:
  SAY #59648 /* ~The Slayer consumes; that is its purpose. You will cease to exist if you do not confront it, master it!~ [ELLESD17] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #59649 /* ~Remember this grove. This place of power will give physical form to the battle you must fight. Remember when you wake. Remember!~ [ELLESD18] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #59650 /* ~Your fall is inevitable if you ignore what is within.~ [ELLESD19] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut70e")
~ EXIT
END
