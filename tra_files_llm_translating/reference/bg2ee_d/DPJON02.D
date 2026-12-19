// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DPJON02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPJON02~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 7 5 1 even though they appear after this state */
~False()~ THEN BEGIN 0 // from:
  SAY #59621 /* ~Stand.~ [DPJON118] */
  IF ~~ THEN DO ~
~ EXIT
END

IF WEIGHT #0 ~Global("JonDialogue","LOCALS",0)~ THEN BEGIN 1 // from:
  SAY #59622 /* ~You rest each night uneasy. Yes, you are weary. You struggle daily.~ [DPJON119] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #59623 /* ~It will not end, you know, until you acknowledge what you are.~ [DPJON120] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #59624 /* ~You walk as a mortal, taking no advantage from your heritage, from your talents within. So many things of flesh are greater than you.~ [DPJON121] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #59625 /* ~Walk among them, these beasts that are less than you are. See their strength; see how easily you fall to their muscle and skill.~ [DPJON122] */
  IF ~~ THEN DO ~SetGlobal("JonDialogue","LOCALS",1)
StartCutSceneMode()
StartCutScene("cut69b")~ EXIT
END

IF WEIGHT #1 ~Global("JonDialogue","LOCALS",1)~ THEN BEGIN 5 // from:
  SAY #59626 /* ~Why do you stand for this? Why do you submit to the flesh when death is bred in your bones?~ [DPJON123] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #59627 /* ~Do you realize the power you might hold? When the world of flesh is beneath you, even creatures mysterious and magical will fall!~ [DPJON124] */
  IF ~~ THEN DO ~SetGlobal("JonDialogue","LOCALS",2)
StartCutSceneMode()
StartCutScene("cut69c")~ EXIT
END

IF WEIGHT #2 ~Global("JonDialogue","LOCALS",2)~ THEN BEGIN 7 // from:
  SAY #59628 /* ~Follow, and receive the gift you are owed by the blood in your veins.~ [DPJON125] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #59629 /* ~Follow, if only to protect the weak that fell because of you.~ [DPJON126] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("cut69d")~ EXIT
END
