// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRCUT06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRCUT06~

IF ~~ THEN BEGIN 0 // from:
  SAY #43691 /* ~Indeed!~ [TRCUTX01] */
  IF ~ReputationLT(LastTalkedToBy,8)~ THEN EXTERN ~TRCUT07~ 5
  IF ~ReputationLT(LastTalkedToBy,15)
ReputationGT(LastTalkedToBy,7)~ THEN EXTERN ~TRCUT07~ 6
  IF ~ReputationGT(LastTalkedToBy,14)~ THEN EXTERN ~TRCUT07~ 7
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #43698 /* ~Hmph! I see that that vicious harpy has already pounced upon you. Ignore whatever she says... she is a conniving witch and a liar.~ [TRCUTX02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43699 /* ~I am Lord Skarmaen Alibakkar, and it is MY family that founded Trademeet, NOT hers. So I greet you in the name of the town's premiere family.~ [TRCUTX03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43700 /* ~No doubt Lady Lilith has asked you to perform a service for her... I happen to need the same service done, so I ask that you come to see me in my home so that we may discuss it further.~ [TRCUTX04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #43701 /* ~If you are foolish and work for the Lurraxols, however, you will not be welcome in my home! Think carefully on this.~ [TRCUTX05] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut37d")
~ EXIT
END
