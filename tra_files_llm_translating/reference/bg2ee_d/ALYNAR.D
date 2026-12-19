// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ALYNAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ALYNAR~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #40839 /* ~<CHARNAME>! A runner told of your coming! I am to direct you to where you are needed! We must hurry if we are to save our besieged knights! Come, this way to the battle!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut29a")~ EXIT
END

IF ~True()~ THEN BEGIN 1 // from:
  SAY #40840 /* ~Here! Here is the fight! I regret that I cannot join the fray, as I must report to the Order the enemy's numbers and tactics! Even if all my friends should fall, someone must live to report of this. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #40841 /* ~Fight well, <CHARNAME>, and see our brethren safely home.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
