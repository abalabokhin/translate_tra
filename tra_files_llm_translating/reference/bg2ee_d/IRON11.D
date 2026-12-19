// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON11~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #4427 /* ~Strangely, the magic rolls off of Jon... causing him some mild discomfort but no lasting effects.~ */
  IF ~~ THEN REPLY #4428 /* ~Right to the point, eh? That's fine with me. You are a very capable person, and I wish to propose a trade of services.~ [ARAN07] */ GOTO 1
  IF ~~ THEN REPLY #4429 /* ~I propose that you give me what I have coming already. I have paid. ~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #4430 /* ~It sounds good, though I must see to Imoen. What do you propose as a deal? ~ */
  IF ~~ THEN REPLY #4431 /* ~Dart +5~ */ GOTO 2
  IF ~~ THEN REPLY #4432 /* ~This is your familiar, a dust mephit currently safe within your backpack. The dust mephit is not strong in combat, but it is slightly resistant to magical attack and has the ability to cast the spell Glass Dust twice per day to assist its master.

STATISTICS:

Hit Points: 24
Armor Class: 6
Magic Resistance: 10%

Combat: 2 attacks per round at 13 THAC0 for 1d2 damage
Special Abilities:
– 100% resistance to fire
– 50% resistance to slashing, piercing, and missile damage
– Can cast Glitterdust once per day and Glass Dust twice per day (all enemies in a 15-ft. radius must save vs. Breath or have their AC penalized by 4 and their THAC0 by 2 for 30 seconds)
– Regenerates 1 HP/round.
– Immune to level drain, sleep, and petrification.

Weight: 1~ */ GOTO 4
  IF ~~ THEN REPLY #4433 /* ~This is your familiar, a fairy dragon, currently curled up and safe within your backpack. The mischievous fairy dragon is fairly resistant to magic... and has the ability to both protect and obscure itself with illusionary magic of its own.

STATISTICS:

Hit Points: 24
Armor Class: 4
Magic Resistance: 32%

Combat: 2 attacks per round at 13 THAC0 for 1d2 damage
Special Abilities:
– Can cast Mirror Image and Invisibility, 10' Radius once per day
– Immune to level drain, sleep, and petrification

Weight: 1~ */ GOTO 4
  IF ~~ THEN REPLY #4434 /* ~This is your familiar, a ferret, currently curled up and safe in your backpack. The ferret is an incredibly quick and agile animal, hard to hit and magically made resistant to both damage and spells. The ferret's uncanny ability to get into almost anything unseen makes it a handy pickpocket.

STATISTICS:

Hit Points: 24
Armor Class: 0
Magic Resistance: 50%

Combat: 2 attacks per round at 13 THAC0 for 1d3 damage
Special Abilities:
– 75% Pick Pockets
– 40% Hide in Shadows/Move Silently
– 20% Detect Traps
– Can cast Blur once per day
– Immune to level drain, sleep, and petrification

Weight: 1~ */ GOTO 3
  IF ~~ THEN REPLY #4435 /* ~This is your familiar, an imp, currently grumpy yet safe within your backpack. The imp is an unusual creature that is fairly quick and quite resistant to magical spells... and has the ability to cast its own spells on behalf of its master.

STATISTICS:

Hit Points: 18
Armor Class: 2
Magic Resistance: 25%

Combat: 1 attack per round at 15 THAC0 for 1d6 damage
Special Abilities:
– 100% resistance to fire, cold, and electricity
– Can cast Polymorph Self once per day
– Regenerates 1 HP/round

Weight: 1~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.4
  SAY #4436 /* ~This is your familiar, a quasit, currently grumpy yet safe within your backpack. The quasit is a small, infernal creature that is fairly quick and quite resistant to magical spells... and has the ability to cast its own spells on behalf of its master.

STATISTICS:

Hit Points: 24
Armor Class: 2
Magic Resistance: 25%

Combat: 3 attacks per round at 13 THAC0 for 1d6 damage
Special Abilities:
– 100% resistance to fire, cold, and electricity
– Can cast Horror and Blur once per day
– Regenerates 1 HP/round

Weight: 1~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #4437 /* ~This is your familiar, a pseudo-dragon, currently curled up and safe within your backpack. The lizard-like creature is quite intelligent and fairly well-armored and quick... It does not do much damage in combat, but its magical claws are able to render some enemies unconscious. It is also quite resistant to magical spells.

STATISTICS:

Hit Points: 24
Armor Class: -2
Magic Resistance: 50%

Combat: 2 attacks per round at 13 THAC0 for 1d3 damage, save vs. Death or be rendered unconscious for 2 turns
Special Abilities:
– Can cast Blur once per day
– Regenerates 1 HP/round
– Immune to level drain, sleep, and petrification

Weight: 1~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2
  SAY #4438 /* ~This is your familiar, a rabbit, currently curled up and safe within your backpack. The rabbit might not be one's first choice for a familiar, but this creature is incredibly quick and difficult to hit in combat. The rabbit also has a keen nose for sniffing out traps on behalf of its master.

STATISTICS:

Hit Points: 24
Armor Class: 1
Magic Resistance: 65%

Combat: 2 attacks per round at 13 THAC0 for 1d2 damage
Special Abilities:
– 50% Detect Traps
– 30% Hide in Shadows/Move Silently
– 75% resistance to fire, cold, and electricity

Weight: 1~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6263 /* ~The past hardly matters. The company you currently keep now limits your use. No matter, I shall make this transaction as quick and bloodless as possible.~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9223 /* ~Not when the priests are there to hear it.~ */
  IF ~~ THEN EXIT
END
