// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUGGER1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUGGER1~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #19611 /* ~Ye'll hand o'er yer coin, and all o' it, or suffer the ends of me blade!~ */
  IF ~ReactionLT(LastTalkedToBy,18)~ THEN REPLY #19612 /* ~I'll not be robbed by the likes of you.~ */ GOTO 1
  IF ~ReactionGT(LastTalkedToBy,17)~ THEN REPLY #19625 /* ~I'll not be robbed by the likes of you.~ */ GOTO 4
  IF ~PartyGoldGT(0)~ THEN REPLY #19613 /* ~All right here, I don't want a fight.~ */ DO ~TakePartyGold(1000)~ GOTO 2
  IF ~~ THEN REPLY #19616 /* ~I have no money to give you, I'm afraid.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19619 /* ~As ye wish!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #19622 /* ~Th' smartest thing ye've done all yer life!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #19624 /* ~A likely story! An' if it be th' case, I'll have yer boots off o' yer corpse!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #19626 /* ~Er... get out o' here, we don't like yer kind! Aye!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
