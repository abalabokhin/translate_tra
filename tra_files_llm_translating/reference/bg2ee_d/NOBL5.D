// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBL5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBL5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7781 /* ~Hammer of Thunderbolts +3~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7789 /* ~One would think so, but he is not guilty, of this I am sure. I can tell these things. He says he has been sent to investigate the druids himself. ~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7790 /* ~Heavy Crossbow +2~ */ GOTO 2
  IF ~~ THEN REPLY #7791 /* ~Something like that, though it is more complicated. He is not guilty, of this I am sure. He says he has been sent to investigate his fellow druids. ~ */ GOTO 3
  IF ~~ THEN REPLY #7792 /* ~What I would have you do is escort him to his task, or see to it yourselves, whichever you prefer. I would seem to be collaborating if my men or I were to help him, and alone he may not make it out of town. Will you help?~ [CELOGA07] */ GOTO 4
  IF ~~ THEN REPLY #7793 /* ~Giant Hair Crossbow +3~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7782 /* ~Power Word, Stun
(Conjuration/Summoning)

Level: 7
Range: Visual range of the caster 
Duration: Special
Casting Time: 1 
Area of Effect: 1 creature 
Saving Throw: None

When a Power Word, Stun spell is uttered, any creature of the Mage's choice within visual range is stunned for the duration depending on its current Hit Points: 
 1 to 29 Hit Points: Stunned for 4d4 rounds; 
 30 to 59 Hit Points: Stunned for 2d4 rounds; 
 60 to 89 Hit Points: Stunned for 1d4 rounds; 
 90 or more Hit Points: unaffected.
Note that if a creature is weakened so that its Hit Points are below its usual maximum, the current number of Hit Points is used to determine this spell's effects.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7783 /* ~Power Word, Blind~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7784 /* ~Power Word, Blind
(Conjuration/Summoning)

Level: 8
Range: Visual range of the caster
Duration: 6 rounds
Casting Time: 1
Area of Effect: 4-ft. radius
Saving Throw: None

When a Power Word, Blind spell is cast, one or more creatures within the area of effect become sightless. The spellcaster selects one creature as the target center, and the effect spreads outward from the center, affecting all within a 4-ft. radius. This lasts for 6 rounds or until dispelled. All of the effects of blindness apply to the victims, such as a penalty to hit and to AC. The visibility range of the afflicted character is also decreased.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7785 /* ~I do not stoop to such tactics, even in the darkest of times. Such methods have no place here. Doubly so because I do not believe he is responsible. ~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 5 // from:
  SAY #7786 /* ~That is my dilemma. He claims he is here to investigate the druids, and I believe him. Unfortunately, many of our citizens already believe him guilty.~ */
  IF ~~ THEN DO ~Dialog([PC])
~ EXIT
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #7787 /* ~Phantom Blade~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.4
  SAY #7788 /* ~Phantom Blade
(Evocation)

Level: 5
Range: 0
Duration: 3 rounds + 1 round/level
Casting Time: 5
Area of Effect: Special
Saving Throw: None

This spell creates a translucent, shadow-like, weightless area of magical force extending from the fingers of one of the caster's hands. The silent, blade-shaped construct's cutting edges inflict damage just as those of a real sword do. The caster wields the phantom blade as if proficient with it, at <PRO_HISHER> normal THAC0.

The phantom blade acts as a +3 magical sword in terms of to-hit and damage bonuses as well as the type of creatures it can hit. However, due to its etheric nature, it causes an extra +10 damage against undead creatures. This sword can only be used by the caster and remains in <PRO_HISHER> hand for the duration of the spell or until dispelled.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7794 /* ~Light Crossbow +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9137 /* ~Shackles as heavy as yours cannot be hidden from one who has been a slave. I tire of this dreadful acting. Leave me be, Yoshimo.~ */
  IF ~~ THEN EXIT
END
