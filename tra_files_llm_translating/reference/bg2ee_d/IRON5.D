// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3899 /* ~Summon Shambling Mound~ */
  IF ~~ THEN REPLY #3915 /* ~Aim~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #3925 /* ~Holy Smite~ */ GOTO 1
  IF ~~ THEN REPLY #3927 /* ~The final battle with Bodhi

Bodhi has turned Anomen into a vampire! Or... or very nearly. The process may not have been completed in the short time Bodhi has had him. Hopefully, something can be done or I will have lost him. Perhaps the elven war sage might know some way of restoration... or Elhan...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3963 /* ~Holy Smite
(Necromancy)

Level: 3
Sphere: Healing 
Range: Visual range of the caster
Duration: Instant
Casting Time: 3 
Area of Effect: 15-ft. radius
Saving Throw: Special 

This spell calls upon energy from the Positive Energy Plane in order to open a channel between it and the targets. The result is that any evil creatures within the spell's area of effect take 1d4 points of damage per level of the caster, or half damage upon a successful Saving Throw vs. Spell. If the victims fail their Saving Throw, they are also blinded for 1 round.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3964 /* ~Elven War Sage~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6267 /* ~When you find Rayic Gethras, kill him. Question him beforehand if you like. Any insight into the Cowled Wizards is useful. A little torture would soften him.~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9216 /* ~Mmm... perhaps I shall wait to perform such a feat. This... bomb... looks most unstable. I am surprised they do not explode in your pack, good gnome...~ */
  IF ~~ THEN EXIT
END
