// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMOUTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMOUTH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 4 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #27438 /* ~You may not pass.~ */
  IF ~~ THEN REPLY #10552 /* ~Why not?~ */ GOTO 1
  IF ~~ THEN REPLY #27444 /* ~We didn't come all this way just to be stopped by a talking door.~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 3.0
  SAY #27439 /* ~Only those who have two heads with no eyes, a pair of mouths, but no voice may pass beyond this door.~ */
  IF ~~ THEN REPLY #27446 /* ~What? That's ridiculous.~ */ GOTO 2
  IF ~~ THEN REPLY #27447 /* ~I grow tired of these games. Open up or you'll soon be a pile of talking splinters.~ */ GOTO 2
  IF ~~ THEN REPLY #27448 /* ~Right. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #27438 /* ~You may not pass.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #27438 /* ~You may not pass.~ */
  IF ~~ THEN REPLY #27449 /* ~Tell us again, whom will you allow to pass?~ */ GOTO 1
  IF ~~ THEN REPLY #4435 /* ~Just checking. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  PartyHasItem("Skull1")
PartyHasItem("Skull2")
~ THEN BEGIN 4 // from:
  SAY #27442 /* ~You may pass.~ */
  IF ~~ THEN DO ~TakePartyItem("skull1")
TakePartyItem("skull2")
AddXP2DA("Level_12_Hard")
StartCutSceneMode()
StartCutScene("duMMBye")
~ EXIT
END
