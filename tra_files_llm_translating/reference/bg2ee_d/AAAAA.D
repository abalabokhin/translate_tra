// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AAAAA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AAAAA~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #20105 /* ~Karajah's Life and Death +3~ */
  IF ~~ THEN REPLY #26433 /* ~Protector of the Second +2~ */ GOTO 1
  IF ~~ THEN REPLY #26434 /* ~Telbar's Studded Leather +2~ */ GOTO 2
  IF ~~ THEN REPLY #29840 /* ~Mail of the Dead +2~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30846 /* ~Splint mail is a variant of banded mail in which the metal strips are applied vertically to the backing of chain, leather, or cloth rather than horizontally as in banded mail. Since the body does not swivel in mid-torso as much as it flexes back to front, splint mail is more restrictive in battle. This suit of armor is enchanted, granting the wearer an additional bonus of +1 to their Armor Class.

STATISTICS:

Armor Class: 3 (2 vs. piercing and missile, 1 vs. crushing)
Requires:
 8 Strength

Weight: 10~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #30847 /* ~This class of decorative helmet, made of reinforced leather or metal, covers the face and head. Eye slits and breathing holes come highly recommended. This is the standard helm used by Amnian soldiers.

STATISTICS:

Equipped abilities:
– Protects against critical hits

Weight: 2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #30848 /* ~This class of decorative helmet, made of reinforced leather or metal, covers the face and head. Eye slits and breathing holes come highly recommended. Colored brushes adorn both sides of this helm.

STATISTICS:

Equipped abilities:
– Protects against critical hits

Weight: 2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49961 /* ~Cloak of Bravery~ */
  IF ~~ THEN EXIT
END
