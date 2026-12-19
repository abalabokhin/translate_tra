// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : MONKTU 8.DLG
// source   : data/MISC2.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MONKTU 8~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #17624 /* ~This deadly wand was crafted by the wizard Hegthen to protect him from his rival's fire-using minions. Hegthen made frequent use of the wand during his protracted war with his enemy. After ten years of hounding, Hegthen decided to take the battle to his rival, defeating him in one of the most spectacular magical duels ever seen in Suzail's history. As his terms of victory, Hethgen demanded that his enemy's name be magically snuffed out of the memory of all who knew him. His enemy accepted and later went on to become the Cloaked Flame, a dangerous terrorist killed by Cormyrean Purple Dragons and War Wizards in 1212 DR.

STATISTICS:

Charge abilities:
– Icelance
  Damage: 5d6 cold
  Stuns target for 3 rounds (Save vs. Spell negates)
  Range: 100 ft.
  Area of Effect: 1 creature

– Snilloc's Snowball Swarm
  Damage: 4d3 cold (Save vs. Spell for half)
  Range: 40 ft.
  Area of Effect: 15-ft. radius

– Ice Storm
  Damage: 3d10 cold
  Range: 40 ft.
  Area of Effect: 15-ft. radius

Requires:
 9 Intelligence

Weight: 1~ */
  IF ~~ THEN EXIT
END
