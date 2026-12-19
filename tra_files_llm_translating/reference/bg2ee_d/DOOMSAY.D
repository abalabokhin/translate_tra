// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOOMSAY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOOMSAY~

IF ~PartyHasItem("MISC48")
~ THEN BEGIN 0 // from:
  SAY #10983 /* ~Ulitharid~ */
  IF ~~ THEN REPLY #10984 /* ~Aye, Keldorn... They say the best teachers are those with the patience to instruct the foolish... I know I have not always been the easiest of students.~ */ GOTO 2
  IF ~~ THEN REPLY #10985 /* ~Confusion
(Enchantment/Charm)

Level: 7
Sphere: Chaos
Range: Visual range of the caster
Duration: 1 round/2 levels
Casting Time: 7
Area of Effect: 15-ft. radius
Saving Throw: Neg. 

This spell causes confusion in one or more enemy creatures within the area, creating indecision and the inability to take effective action. All enemy creatures within the area of effect are allowed Saving Throws vs. Spell with a -2 penalty. Those successfully saving are unaffected by the spell. Those who fail their Saving Throws will either go berserk, stand confused, or wander about for the duration of the spell.

The spell lasts for 1 round for every two levels of the caster. Wandering creatures move as far from the caster as possible according to their most typical mode of movement (characters walk, fish swim, bats fly, etc.). Any confused creature that is attacked perceives the attacker as an enemy and acts according to its basic nature.~ */ GOTO 1
  IF ~~ THEN REPLY #10988 /* ~Nor I the wisest of instructors, but we've each done our best and found our peace in our own way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #10989 /* ~That sounds like more trouble than it's worth. I don't think that I'm interested.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #10990 /* ~I suppose that is true. Thank you... for everything.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10991 /* ~Ah, fair Talltrees. Look at this city, Keldorn, and learn. No bricks or mortar, no temples of cut and polished marble. If only Athkatla could be like this, I would not despise it so.~ [CERND54] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~True()
~ THEN BEGIN 4 // from:
  SAY #11885 /* ~You cannot hear me, I see, and I have heard enough.~ */
  IF ~~ THEN DO ~SetGlobal("doomsayer","GLOBAL",0)
EscapeArea()
~ EXIT
END
