// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MUGGER3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MUGGER3~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #19917 /* ~Oy, me good noble <LADYLORD>. A good business to ye. And a good business to me as well. Kindly hand o'er yer fat purse, aye?~ */
  IF ~ReactionGT(LastTalkedToBy,17)~ THEN REPLY #19919 /* ~I'll not be robbed by the likes of you.~ */ GOTO 2
  IF ~ReactionLT(LastTalkedToBy,18)~ THEN REPLY #19920 /* ~I'll not be robbed by the likes of you.~ */ GOTO 1
  IF ~PartyGoldGT(0)~ THEN REPLY #19921 /* ~All right, here you go.~ */ DO ~TakePartyGold(1000)~ GOTO 3
  IF ~~ THEN REPLY #19923 /* ~I am afraid I have no money to give.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #19924 /* ~Well then, ye'll be murdered by the likes o' me, aye?~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #19925 /* ~Mmmm... mayhap I'll be lookin' somewhere else then.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #19927 /* ~Thank ye, me <LADYLORD>, ye're a kind soul, you is.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #19928 /* ~Surely a rich noble such as yerself must ha' something. I will jus' have t' find it fer meself.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
