// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ITHTYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ITHTYL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 12 11 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8401 /* ~You seem very pleased with yourself, Anomen. I see that knighthood agrees with you.~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8411 /* ~Young Anomen, a samurai of the west, roaming in service of god and lord. Tell me something of your adventures.~ [YOSHIM46] */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8412 /* ~Madman Aganalo~ */ GOTO 2
  IF ~Gender(LastTalkedToBy,MALE)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8413 /* ~A tale of a foul beast slain, perhaps. A story of your jousts, if you wish.~ */ GOTO 3
  IF ~Gender(LastTalkedToBy,MALE)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8414 /* ~Raevilin Strathi~ */ GOTO 4
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8415 /* ~~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8416 /* ~Raevilin Strathi~ */ GOTO 6
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #8417 /* ~And what shall I tell you of?~ [ANOMEN61] */ GOTO 7
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8418 /* ~Kuo-toan Leader~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8402 /* ~It is never a grand day, Anomen.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8403 /* ~This is not a good time to have a conversation, Anomen. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8404 /* ~My church dictates that I search these depths. If you do the same, tell me what you know. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8405 /* ~I don't jump for paladins, so move aside. We'll not disturb your precious quest.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #8406 /* ~I have similar objectives to your own. What you have found out about this place?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #8407 /* ~It does. I am well content. When one's dreams have come true, one cannot help but rejoice. So, as I said, it is truly a grand day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #8408 /* ~For some it is. Perhaps you should seek the enlightened path. With perseverance, you can find contentment. Think on it. For now, let us continue our travels.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #8409 /* ~When that presence has been felled, search for me at the Order of the Radiant Heart and perhaps we can benefit more fully from each other's company. Until then, walk in faith...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #8410 /* ~It is nothing important regardless, <CHARNAME>. It is simply good to be a knight after all this. Let us continue on.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 12 11 even though they appear after this state */
~True()~ THEN BEGIN 10 // from:
  SAY #8419 /* ~Very well. Two summers past, chosen squires of Torm were invited to a tournament in Riatavin. I traveled as the captain of our delegation, of course.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
NumTimesTalkedToLT(3)
~ THEN BEGIN 11 // from:
  SAY #8420 /* ~Kuo-toa Leader~ */
  IF ~~ THEN DO ~GivePartyGold(20)
~ EXIT
END

IF WEIGHT #1 ~False()
~ THEN BEGIN 12 // from:
  SAY #9205 /* ~Aye, Plooty had a way of attracting golems. Brilliant, really. You start with a saucer of milk—golems are suckers for milk...~ */
  IF ~~ THEN EXIT
END
