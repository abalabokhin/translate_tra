// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORLUM.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORLUM~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #63100 /* ~The Machine of Lum the Mad appears securely fastened to the floor. The bizarre contraption has a number of levers and dials protruding from all sides. ~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #63102 /* ~There are three long levers, two large dials, and a single bright red button that appear to be the primary controls. It would be wise to limit your experiments to these main switches.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 6.0 31.0
  SAY #63103 /* ~The Machine of Lum the Mad hums with power, almost daring you to use it.

What do you wish to do next?~ */
  IF ~~ THEN REPLY #63104 /* ~Pull the first lever.~ */ DO ~IncrementGlobal("LumCounta","GLOBAL",1)~ GOTO 4
  IF ~~ THEN REPLY #63106 /* ~Pull the second lever.~ */ DO ~IncrementGlobal("LumCountb","GLOBAL",1)~ GOTO 10
  IF ~~ THEN REPLY #63107 /* ~Pull the third lever.~ */ DO ~IncrementGlobal("LumCountc","GLOBAL",1)~ GOTO 15
  IF ~~ THEN REPLY #63108 /* ~Turn the first dial.~ */ DO ~IncrementGlobal("LumCountd","GLOBAL",1)~ GOTO 20
  IF ~~ THEN REPLY #63109 /* ~Turn the second dial.~ */ DO ~IncrementGlobal("LumCounte","GLOBAL",1)~ GOTO 25
  IF ~~ THEN REPLY #63110 /* ~Push the red button.~ */ GOTO 30
  IF ~~ THEN REPLY #63111 /* ~Walk away from the machine.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.6
  SAY #63105 /* ~You decide discretion is the better part of valor, and leave the machine for the time being.~ */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #63114 /* ~Taking a deep breath to steel yourself, you give the first lever a firm pull.~ */
  IF ~Global("MajNega","GLOBAL",1)
Global("LumCounta","GLOBAL",0)~ THEN GOTO 5
  IF ~Global("MajNega","GLOBAL",2)
Global("LumCounta","GLOBAL",0)~ THEN GOTO 6
  IF ~Global("LumCounta","GLOBAL",1)~ THEN GOTO 7
  IF ~Global("MajPosa","GLOBAL",0)
Global("LumCounta","GLOBAL",2)~ THEN GOTO 8
  IF ~Global("MajPosa","GLOBAL",1)
Global("LumCounta","GLOBAL",2)~ THEN GOTO 6
  IF ~Global("LumCounta","GLOBAL",3)
~ THEN DO ~SetGlobal("LumCounta","GLOBAL",0)~ GOTO 9
  IF ~Global("MajNega","GLOBAL",0)
Global("LumCounta","GLOBAL",0)~ THEN GOTO 34
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #63121 /* ~A dark beam shoots out from the machine.~ */
  IF ~~ THEN DO ~SetGlobal("MajNega","GLOBAL",2)
SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,IMPRISONMENT_NO_SAVE)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 4.4 10.2 10.5 15.2 15.6 20.2 20.4 25.3 25.5
  SAY #63123 /* ~Nothing seems to happen... this time.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)~ GOTO 2
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #63126 /* ~You are engulfed by a soft light from the machine. Your wounds begin to close instantly.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,CLERIC_HEAL)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #63129 /* ~You feel a surge of energy through your body, causing your muscles to bulge with power.

<GABBER> gained 1 point of STRENGTH.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajPosa","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_STR_PERMANENT)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.5
  SAY #63134 /* ~Flames shoot out of the machine and engulf you.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
ApplyDamage(LastTalkedToBy,50,FIRE)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.1
  SAY #63136 /* ~The second lever moves grudgingly beneath your hand, and you can hear the sound of gears turning from inside the machine.~ */
  IF ~Global("LumCountb","GLOBAL",0)~ THEN GOTO 11
  IF ~Global("MajNegb","GLOBAL",0)
Global("LumCountb","GLOBAL",1)~ THEN GOTO 12
  IF ~Global("MajNegb","GLOBAL",1)
Global("LumCountb","GLOBAL",1)~ THEN GOTO 6
  IF ~Global("LumCountb","GLOBAL",2)~ THEN GOTO 13
  IF ~Global("MajPosb","GLOBAL",0)
Global("LumCountb","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountb","GLOBAL",0)~ GOTO 14
  IF ~Global("MajPosb","GLOBAL",1)
Global("LumCountb","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountb","GLOBAL",0)~ GOTO 6
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #63139 /* ~You feel the chill of the grave, as if your very life force were being sucked from your body.

<GABBER> loses 5 levels.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,LOSE_FIVE_LEVELS)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #63142 /* ~You feel your limbs begin to harden, and the world dissolves beneath a veil of stone.~ */
  IF ~~ THEN DO ~SetGlobal("MajNegb","GLOBAL",1)
SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,WIZARD_FLESH_TO_STONE_IGNORE_RESISTANCE)
DestroySelf()

~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.3
  SAY #63148 /* ~Your spirit is bolstered by an influx of life energy. You feel whole again, your spirit restored.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,RESTORATION_IGNORE_RESIST)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 10.4
  SAY #63151 /* ~A feeling of health and vitality washes over you.

<GABBER> gained 1 point of CONSTITUTION.~ */
  IF ~~ THEN DO ~SetGlobal("MajPosb","GLOBAL",1)
SetGlobal("Negative","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_CON_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 2.2
  SAY #63154 /* ~The third lever moves easily, sliding into place with an audible click.~ */
  IF ~Global("LumCountc","GLOBAL",0)~ THEN GOTO 16
  IF ~Global("MajNegc","GLOBAL",0)
Global("LumCountc","GLOBAL",1)~ THEN GOTO 17
  IF ~Global("MajNegc","GLOBAL",1)
Global("LumCountc","GLOBAL",1)~ THEN GOTO 6
  IF ~Global("LumCountc","GLOBAL",2)~ THEN GOTO 18
  IF ~Global("MajPosc","GLOBAL",0)
Global("LumCountc","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountc","GLOBAL",0)~ GOTO 19
  IF ~Global("MajPosc","GLOBAL",1)
Global("LumCountc","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountc","GLOBAL",0)~ GOTO 33
  IF ~Global("MajPosc","GLOBAL",2)
Global("LumCountc","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountc","GLOBAL",0)~ GOTO 6
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #63155 /* ~To your surprise, a potion appears in your pack.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
GiveItemCreate("POTN55",LastTalkedToBy,1,1,1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #63156 /* ~A blinding headache blurs your vision, causing your temples to feel as if they have collapsed into your brain. Suddenly, even the simplest thoughts seem difficult.

<GABBER> loses 1 point of INTELLIGENCE.~ */
  IF ~~ THEN DO ~SetGlobal("MajNegc","GLOBAL",1)
SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,LOSE_ONE_INT_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.3
  SAY #63160 /* ~A bolt of lightning arcs through the air and strikes you flush in the chest.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
ApplyDamage(LastTalkedToBy,75,ELECTRICITY)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 15.4
  SAY #63164 /* ~The wisdom of experience fills your mind, giving you a deeper understanding of your own abilities.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajPosc","GLOBAL",1)
AddXPObject(LastTalkedToBy,100000)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 2.3
  SAY #63191 /* ~You take hold of the first dial and give it a full turn. The Machine of Lum the Mad rumbles in response.~ */
  IF ~Global("LumCountd","GLOBAL",0)~ THEN GOTO 21
  IF ~Global("MajNegd","GLOBAL",0)
Global("LumCountd","GLOBAL",1)~ THEN GOTO 22
  IF ~Global("MajNegd","GLOBAL",1)
Global("LumCountd","GLOBAL",1)~ THEN GOTO 6
  IF ~Global("MajPosd","GLOBAL",0)
Global("LumCountd","GLOBAL",2)~ THEN GOTO 23
  IF ~Global("MajPosd","GLOBAL",2)
Global("LumCountd","GLOBAL",2)~ THEN GOTO 6
  IF ~Global("LumCountd","GLOBAL",3)~ THEN DO ~SetGlobal("LumCountd","GLOBAL",0)~ GOTO 24
  IF ~Global("MajPosd","GLOBAL",1)
Global("LumCountd","GLOBAL",2)~ THEN GOTO 35
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #63201 /* ~You feel a welcome weight in your money pouch.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
GiveGoldForce(500)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #63202 /* ~You feel a numbness in your joints and a loss of equilibrium and hand-eye coordination.

<GABBER> loses 1 point of DEXTERITY.~ */
  IF ~~ THEN DO ~SetGlobal("MajNegd","GLOBAL",1)
SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,LOSE_ONE_DEX_PERMANENT)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.3
  SAY #63203 /* ~An item appears in your pack.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajPosd","GLOBAL",1)
GiveItemCreate("BLUN28",LastTalkedToBy,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 20.5
  SAY #63204 /* ~Your mind reels and the world becomes a chaotic blur.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,CONFUSION_NO_SAVE)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 2.4
  SAY #63207 /* ~The second dial is stiff and stubborn—it takes all your strength to twist it even a quarter of a turn.~ */
  IF ~Global("LumCounte","GLOBAL",0)~ THEN GOTO 26
  IF ~Global("LumCounte","GLOBAL",1)~ THEN GOTO 27
  IF ~Global("MajNege","GLOBAL",0)
Global("LumCounte","GLOBAL",2)~ THEN GOTO 28
  IF ~Global("MajNege","GLOBAL",2)
Global("LumCounte","GLOBAL",2)~ THEN GOTO 6
  IF ~Global("MajPose","GLOBAL",0)
Global("LumCounte","GLOBAL",3)~ THEN DO ~SetGlobal("LumCounte","GLOBAL",0)~ GOTO 29
  IF ~Global("MajPose","GLOBAL",1)
Global("LumCounte","GLOBAL",3)~ THEN DO ~SetGlobal("LumCounte","GLOBAL",0)~ GOTO 6
  IF ~Global("MajNege","GLOBAL",1)
Global("LumCounte","GLOBAL",2)~ THEN GOTO 36
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #63208 /* ~A cloud of noxious gas spews forth.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,POISON_NO_SAVE)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #63209 /* ~A barrage of beneficial spells strikes you.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
ReallyForceSpell(Player1,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player2,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player3,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player4,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player5,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player6,WIZARD_IMPROVED_HASTE)
ReallyForceSpell(Player1,CLERIC_MAGIC_RESISTANCE)
ReallyForceSpell(Player2,CLERIC_MAGIC_RESISTANCE)
ReallyForceSpell(Player3,CLERIC_MAGIC_RESISTANCE)
ReallyForceSpell(Player4,CLERIC_MAGIC_RESISTANCE)
ReallyForceSpell(Player5,CLERIC_MAGIC_RESISTANCE)
ReallyForceSpell(Player6,CLERIC_MAGIC_RESISTANCE)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 25.2
  SAY #63210 /* ~A rift to the Negative Material Plane opens momentarily, and your very soul is ripped from your body.

<GABBER> loses 15 levels.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",1)
SetGlobal("MajNege","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,LOSE_FIFTEEN_LEVELS)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 25.4
  SAY #63212 /* ~A swirling globe of glowing light materializes around you, then vanishes. You feel an aura of magical protection that seems to seep down into your very bones.

<GABBER> gained permanent MAGIC RESISTANCE.~ */
  IF ~~ THEN DO ~SetGlobal("MajPose","GLOBAL",1)
SetGlobal("Negative","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,GAIN_MAGIC_RESIST_PERMANENT)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 2.5
  SAY #63214 /* ~You press the red button and wait expectantly.~ */
  IF ~OR(2)
Global("StairButton","GLOBAL",1)
Global("Negative","GLOBAL",0)
~ THEN GOTO 31
  IF ~Global("StairButton","GLOBAL",0)
Global("Negative","GLOBAL",1)
~ THEN GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #63215 /* ~Nothing seems to happen. Perhaps moving one of the levers or dials will activate the red button.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 32 // from: 30.1
  SAY #63216 /* ~You hear the crackle of energy and the pop of power from the formerly inactive magical gate in the northeast corner of the room. The way down to the next level is now open.~ */
  IF ~~ THEN DO ~EraseJournalEntry(63824)
SetGlobal("StairButton","GLOBAL",1)
AddXP2DA("PLOT6D")
DestroySelf()
~ SOLVED_JOURNAL #63825 /* ~Escaping Carston's level

Although the cost was great, I have managed to use the diabolical Machine of Lum the Mad to open the gate to the next level of the dungeon.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 15.5
  SAY #72516 /* ~You gain a sudden, deeper understanding of the mysteries of the world, as if a door had been opened within your mind.

<GABBER> gained 1 point of WISDOM.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajPosc","GLOBAL",2)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_WIS_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 4.6
  SAY #72521 /* ~You suddenly feel sure of yourself, and you radiate a powerful confidence... a confidence others can see in you.

<GABBER> gained 1 point of CHARISMA.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajNega","GLOBAL",1)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_CHA_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 20.6
  SAY #72540 /* ~Your limbs feel quick and agile, and there is a new spring in your step.

<GABBER> gained 1 point of DEXTERITY.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajPosd","GLOBAL",2)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_DEX_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 25.6
  SAY #72544 /* ~You feel a tingling at the base of your brain, which quickly spreads throughout your entire skull.

<GABBER> gained 1 point of INTELLIGENCE.~ */
  IF ~~ THEN DO ~SetGlobal("Negative","GLOBAL",0)
SetGlobal("MajNege","GLOBAL",2)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_INT_PERMANENT)
DestroySelf()~ EXIT
END
