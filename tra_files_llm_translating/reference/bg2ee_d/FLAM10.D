// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAM10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAM10~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 9 8 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7533 /* ~Overflowing with agendas and cloaked in conspiracy. The Harper corridors clot with the blood of those who dared raise opposition to their oppressive regime.~ */
  IF ~~ THEN REPLY #7541 /* ~Hush, dear, nonsense. The reputation of my kindred is from untrustworthy sources. Like the dark elves, a victim of cruel machinations and falsehoods.~ */ GOTO 1
  IF ~~ THEN REPLY #7542 /* ~Your brethren's loss is our gain... and a beautiful gain at that.~ */ GOTO 2
  IF ~PartyHasItem("MISC78")
~ THEN REPLY #7543 /* ~I'm certain there is a condition to your appraisal, Edwin. A Thayvian only has one person in their world: themselves.~ [VICONI65] */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7534 /* ~Edwin, an oak staff can cave a skull from only inches away. And none would mourn your passing. ~ [JAHEIR67] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7535 /* ~Protection From Fire
(Abjuration)

Level: 3
Range: Touch
Duration: 1 turn/level
Casting Time: 3
Area of Effect: 1 creature
Saving Throw: None

This spell lasts 1 turn per caster level. When the spell is cast, it confers complete invulnerability to normal fires (torches, bonfires, oil fires, and the like) and to exposure to magical fires (fiery dragon breath, hell hound or pyrohydra breath, spells such as Burning Hands, Fireball, Fire Seeds, Fire Storm, Flame Strike, Meteor Swarm, and so on), absorbing 50% of all the damage dealt by such magical sources.~ */
  IF ~~ THEN REPLY #7544 /* ~Perhaps, wizard. Perhaps. Unlike yourself, however, I am an outcast from my people. ~ */ GOTO 3
  IF ~~ THEN REPLY #7545 /* ~Flattery will serve you no purpose, male. I will tell *you* when you may speak to me thus. ~ */ GOTO 4
  IF ~~ THEN REPLY #7546 /* ~Familiars cannot pick up items.~ */ GOTO 5
  IF ~~ THEN REPLY #7547 /* ~The price of flesh is obsession, Minsc. I've been obsessed, smitten, bewitched, and taken by many things, but the only rodent in my pants doesn't squeak when I touch it.~ [EDWIN67] */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #7536 /* ~Dire news, say you? What reason would I have to return to my father?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #7537 /* ~Your sister is dead. Most foully murdered, by all accounts. ~ */
  IF ~~ THEN DO ~Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #7538 /* ~I've been spying you from afar, Viconia, and your frankness, bearing, and grace have beguiled me quite profoundly.~ [EDWIN66] */
  IF ~~ THEN DO ~Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.3
  SAY #7539 /* ~Protection From Cold~ */
  IF ~~ THEN DO ~Wait(5)
Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.2
  SAY #7540 /* ~Protection From Cold
(Abjuration)

Level: 3
Range: Touch
Duration: 1 turn/level
Casting Time: 3
Area of Effect: 1 creature
Saving Throw: None

This spell lasts 1 turn per caster level. When the spell is cast, it confers complete invulnerability to normal cold attacks and partial protection from exposure to magical cold such as an icy dragon's breath, spells such as Cone of Cold, etc., absorbing 50% of all the damage dealt by such magical sources.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7548 /* ~The rodent speaks to you? Verily, I've a rat in my trousers that speaks a peculiar dialect as well, usually involving transactions of coin and copious volumes of wine. You are truly a gift of the ages, Minsc.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 9 // from:
  SAY #9007 /* ~Then I will fight him myself! I release you from any bond you feel you have with me! This I must do!~ */
  IF ~~ THEN EXIT
END
