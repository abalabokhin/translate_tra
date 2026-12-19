// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBL6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBL6~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7795 /* ~I will speak with him and see if I can help. If there is anything I can do, I will do it.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7803 /* ~Phantom Blade~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7804 /* ~I thank you. I will allow you to pass so you might speak with him. He may leave under promise of your care. Keep me apprised of the situation.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7805 /* ~Spear +2~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7806 /* ~Those that attack will have taken their lives into their own hands. Do what you must, but I will not tolerate the killing of innocents. Keep that in mind. ~ */ GOTO 4
  IF ~~ THEN REPLY #7807 /* ~Spear +3~ */ GOTO 5
  IF ~~ THEN REPLY #7808 /* ~Tenser's Transformation
(Alteration)

Level: 6
Range: 0
Duration: 1 round/level
Casting Time: 6
Area of Effect: The caster
Saving Throw: None

Tenser's Transformation is a sight guaranteed to astound any creature not aware of its power, for when the wizard casts the spell, <PRO_HESHE> undergoes a startling transformation. The size and strength of the wizard increase to heroic proportions, and <PRO_HESHE> becomes a formidable fighting machine. 

The spell causes the caster to become a berserk Fighter: <PRO_HISHER> Hit Points double, and all damage <PRO_HESHE> sustains is first detracted from this magically-gained life; <PRO_HISHER> Armor Class gains a +4 bonus up to a maximum Armor Class of -10; and all <PRO_HISHER> attacks are made as though <PRO_HESHE> were a Fighter of the same level (i.e. the wizard uses the combat values normally reserved to Fighters, although no extra attacks per round are gained). Each attack also receives a +2 bonus to hit and damage rolls. The effect lasts for the duration of the spell or until dispelled. ~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7796 /* ~Very well, though if we are challenged by any townsfolk, it will be their deaths. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7797 /* ~I will decide only when I have spoken with this man. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7798 /* ~I will help, but I must ask what I stand to gain. Ample payment should be given.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7799 /* ~I need to gather a large amount of coin to rescue a friend being held by the Cowled Wizards... so I would like a reward.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7800 /* ~Necaradan's Crossbow +3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7801 /* ~I have no interest in this. I must refuse for now.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 7 // from:
  SAY #7802 /* ~Phantom Blade~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7809 /* ~Fair enough. You may pass and speak with him. He may also leave under promise of your care. Good luck.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9136 /* ~No master have I, save my own conscience. I merely wish to know why life is such a burden to you.~ */
  IF ~~ THEN EXIT
END
