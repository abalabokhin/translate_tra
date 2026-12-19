// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HALFG4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HALFG4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 9 8 7 6 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7913 /* ~He can keep his hatred and drown his sorrows as he has always done. Yet the question of my sister's murder remains.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7921 /* ~The killer of your sister must not escape justice. Kill Saerk and honor your family and the memory of your sister.~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7922 /* ~I'm sure that many of the Order have faced difficult choices and yet have chosen to keep their vows. Do not take a mission of revenge. ~ */ GOTO 2
  IF ~~ THEN REPLY #7923 /* ~Come, let us return to my father. He may yet be convinced to follow the lawful path. It is not my place to take revenge. Such an act would lead to chaos.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7924 /* ~Enfeebled~ */ GOTO 4
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7925 /* ~Yes, I would be glad to have you in my party and help as best I can. ~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7914 /* ~This is a matter that is best handled by the local authorities. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7915 /* ~To be honest, I'm not sure that I trust your father's version of events. All that he speaks of seems to be colored by his hatred of Saerk. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7916 /* ~Sir William Reirrac~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7917 /* ~Death Spell~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7918 /* ~Death Spell
(Necromancy)

Level: 6
Range: Visual range of the caster
Duration: Instant
Casting Time: 6
Area of Effect: 15-ft. radius
Saving Throw: None

When a Death Spell is cast, it snuffs out the life force of creatures within the area of effect, instantly and irrevocably. Creatures with more than 8 Hit Dice are immune to this spell with the exception of summoned creatures, which are automatically slain. Only enemies are affected by this spell.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~~ THEN BEGIN 6 // from:
  SAY #7919 /* ~What path shall I choose? If I choose vengeance, I shall avenge my sister's murder but be damned by the act. If I choose to keep my vows, I will dishonor my family. What shall I do?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 7 // from:
  SAY #7920 /* ~I'm sure that many of the Order have faced difficult choices and yet have chosen to keep their vows. Do not take a mission of revenge. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7926 /* ~I will allow you in my group, but this task is not truly mine and I won't treat it as such.~ */
  IF ~~ THEN DO ~GiveItem("POTN40",LastTalkedToBy)
~ EXIT
END

IF WEIGHT #3 ~~ THEN BEGIN 9 // from:
  SAY #9296 /* ~Jon Irenicus~ */
  IF ~~ THEN EXIT
END
