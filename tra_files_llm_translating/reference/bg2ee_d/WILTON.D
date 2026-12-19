// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILTON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILTON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 3 2 1 even though they appear after this state */
~NumTimesTalkedTo(0)
Global("GaveAnkheg","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #106 /* ~And who is it that has you so afraid? Are you so weak that you can be ordered about?~ */
  IF ~~ THEN DO ~GiveItem("CLCK03",LastTalkedToBy)
~ JOURNAL #5833 /* ~Journey to the Windspear Hills

My current predicament seems to have been caused by Jierdan Firkraag, the very man who hired me to kill the ogres in the first place. He also engineered Garren's downfall. Why Firkraag would target me even Garren does not know, but Garren offered to go to Athkatla and tell the Order of the Radiant Heart of my innocence. We are to make his cabin our haven and home while he is gone.~ */ EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 1 // from:
  SAY #6431 /* ~A wise decision, lout. We should go to Mae'Var's room promptly. It's on the floor below this one. I have the key that will let us into his strongbox.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6432 /* ~This is not an offer to be ignored. We shall find no better sanctuary than that of this man, Garren. Let us base our investigation from his cabin.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 3 // from:
  SAY #9036 /* ~Good t'ing too. Don' come back!~ */
  IF ~~ THEN EXIT
END
