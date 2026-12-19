// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CYDERM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CYDERM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 4 10 9 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #8473 /* ~I am not "about" anything. I've no ulterior motive outside the betterment of a squire. Best you listen to the wisdom of those who have gone before you.~ */
  IF ~Global("AcceptedJob","GLOBAL",1)
~ THEN REPLY #8482 /* ~Delryn Family Shield~ */ GOTO 1
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Global("AcceptedJob","GLOBAL",1)
~ THEN REPLY #8483 /* ~Delryn Family Shield~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
Global("AcceptedJob","GLOBAL",1)
~ THEN REPLY #8484 /* ~Squire Anomen, it is time that I had a word with you. I must say that you do not always act in a manner befitting a squire of the Order. You must learn to show deference to your leaders and elders.~ [KELDOR51] */ GOTO 6
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
Global("AcceptedJob","GLOBAL",1)
~ THEN REPLY #8485 /* ~~ */ GOTO 5
  IF ~Global("AcceptedJob","GLOBAL",1)
~ THEN REPLY #8486 /* ~This is Anomen's family shield, given to him by his father. In addition to magical protection, the shield radiates an aura that grants the wielder fire and cold resistance. To protect against ranged attacks, Anomen can use the shield to erect a field of energy. This protection from normal missiles can be used three times per day.

STATISTICS:

Equipped abilities:
– Armor Class: +2
– Fire Resistance: +30%
– Cold Resistance: +30%

Charge abilities:
– Protection From Normal Missiles three times per day
  Duration: 1 hour
  Area of Effect: The wearer

Weight: 7~ */ GOTO 2
  IF ~Global("AcceptedJob","GLOBAL",0)
~ THEN REPLY #17544 /* ~Very well, then. I shall do what I can.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.2 5.1 7.1
  SAY #8474 /* ~I shall take, Sir Keldorn, what path I deem appropriate. I have not bothered you, so it seems rude that you find the time to bother me.~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.4 4.1 5.0 7.0
  SAY #8475 /* ~Book of Rituals~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #8476 /* ~Very well. I see that you are not prepared to learn. ~ */
  IF ~~ THEN DO ~SetGlobal("CyrdemacMoves","GLOBAL",1)
MoveToPoint([675.784])
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 9 even though they appear after this state */
~Global("CyrdemacMoves","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #8477 /* ~Book of Rituals~ */
  IF ~~ THEN REPLY #8487 /* ~Firecam Full-Plate Armor~ */ GOTO 5
  IF ~~ THEN REPLY #8488 /* ~Firecam Full-Plate Armor~ */ GOTO 2
  IF ~~ THEN REPLY #8489 /* ~Full plate armor is the best armor a warrior can buy, both in appearance and protection. This armor increases the wearer's Armor Class by one above that of normal full plate. While equipped, the suit provides the wearer with a +1 bonus to all Saving Throws and grants the wearer Free Action (the ability to pass through webs and other effects). This suit was designed for Keldorn, and only he may wear it.

STATISTICS:

Equipped abilities:
– Saving Throws: +1
– Free Action

Armor Class: 0 (-4 vs. slashing, -3 vs. piercing and missile)

Weight: 70~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 0.3 4.0
  SAY #8478 /* ~Sword of Arvoreen~ */
  IF ~~ THEN REPLY #8490 /* ~Sir Keldorn, I thought that I made it clear the last time you brought this up: I have no need of further lessons, especially from you! I near my knighthood now.~ [ANOMEN56] */ GOTO 2
  IF ~~ THEN REPLY #8491 /* ~Hallowed Redeemer~ */ GOTO 1
  IF ~~ THEN REPLY #17543 /* ~Hm. Why not report them and let the garrison handle this, Hendak?~ */ DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2
  SAY #8479 /* ~Sword of Arvoreen +2~ */
  IF ~~ THEN REPLY #8492 /* ~Hallowed Redeemer +2~ */ GOTO 7
  IF ~~ THEN REPLY #8493 /* ~Keldorn distinguished himself early in his career as a paladin and received this blade as a boon from Torm. It is exceptionally accurate, but also protects him in battle with a special Fireshield, and any that strike him while he wields it suffer Torm's wrath in the form of magical damage. None but Keldorn may use this sword.

STATISTICS:

Equipped abilities:
– 5 points of magic damage to any who damage the wielder

THAC0: +2
Damage: 1d10+2 (slashing)
Speed Factor: 8
Proficiency Type: Two-handed Sword
Type: Two-handed
Requires:
 5 Strength
 12 Intelligence

Weight: 8~ */ GOTO 8
  IF ~~ THEN REPLY #8494 /* ~You are brave and strong. Do not fool yourself into believing that your time of learning is through. All of life is a school of sorts.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.2
  SAY #8480 /* ~Murder! Death! KILL! Murder! Death! KILL! Muhuhahahahahaha!~ [SSWORD31] */
  IF ~~ THEN REPLY #8495 /* ~If that is so, then there is no reason that you need to be my teacher. Life will take care of it for you.~ */ GOTO 2
  IF ~~ THEN REPLY #8496 /* ~In this, you are correct; I need not be your teacher. Learn the lesson where you will, but learn it. If you do not, the future will be unlike how you envision it.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #8481 /* ~Another gift to Mazzy from Arvoreen, this short sword may only be used by halflings. The enchantments that exist within this sword give it the ability to slow any opponent struck by it.

STATISTICS:

Equipped abilities:
– Immunity to slow and stun

Combat abilities:
– Hit target's movement rate is slowed by 2 for 45 seconds (Save vs. Wand negates)

THAC0: +2
Damage: 1d6+2 (piercing)
Speed Factor: 1
Proficiency Type: Short Sword
Type: One-handed
Requires:
 5 Strength

Weight: 3~ */
  IF ~~ THEN DO ~SetGlobal("CyrdemacMoves","GLOBAL",1)
MoveToPoint([675.784])
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #8499 /* ~My thanks, Sir Keldorn. You're a fine example of honor and chivalry, and all in the Order look up to you. I feel that I must apologize for being rude to you before—the brashness of youth, as you have said.~ [ANOMEN57] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 10 // from:
  SAY #8962 /* ~And you let this all happen? I thought you were the child's nanny?~ */
  IF ~~ THEN EXIT
END
