// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORLUM2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORLUM2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #73744 /* ~The Machine of Lum the Mad appears securely fastened to the floor. The bizarre contraption has a number of levers, dials, switches, and buttons protruding from all sides.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #73745 /* ~The Machine hums with power, almost daring you to use it. You feel it would be wise to restrict your experiments to the controls on the main operating panel—and even then, randomly flipping switches will likely result in disaster.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0
  SAY #73746 /* ~There are three buttons—circular, square, and triangular. There are also three dials—red, blue, and green. And there are three levers—a long one, a medium one, and a short one.

What do you wish to do next?~ */
  IF ~~ THEN REPLY #73751 /* ~Push the circular button.~ */ DO ~IncrementGlobal("circle","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73752 /* ~Push the square button.~ */ DO ~IncrementGlobal("square","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73753 /* ~Push the triangular button.~ */ DO ~IncrementGlobal("triangle","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73754 /* ~Turn the red dial.~ */ DO ~IncrementGlobal("red","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73755 /* ~Turn the blue dial.~ */ DO ~IncrementGlobal("blue","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73756 /* ~Turn the green dial.~ */ DO ~IncrementGlobal("green","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73759 /* ~Pull the short lever.~ */ DO ~IncrementGlobal("short","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73758 /* ~Pull the medium lever.~ */ DO ~IncrementGlobal("medium","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73757 /* ~Pull the long lever.~ */ DO ~IncrementGlobal("long","GLOBAL",1)
IncrementGlobal("counter","GLOBAL",1)~ GOTO 3
  IF ~~ THEN REPLY #73760 /* ~Leave the machine alone for now.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 2.3 2.4 2.5 2.6 2.7 2.8
  SAY #73747 /* ~Hesitantly, you reach out and try a control. The Machine clicks and whirs and trembles with building power.~ */
  IF ~~ THEN GOTO 4
  IF ~Global("counter","GLOBAL",2)~ THEN DO ~SetGlobal("counter","GLOBAL",0)~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #73748 /* ~Despite the surging energy of the strange machine, nothing happens... yet. Perhaps you need to push another control to get a reaction.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #73749 /* ~The machine screeches and belches forth a cloud of steam, and you brace yourself for the effect which is to come.~ */
  IF ~~ THEN DO ~SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)~ GOTO 6
  IF ~Global("STR","GLOBAL",0)
Global("square","GLOBAL",1)
Global("short","GLOBAL",1)
Global("medium","GLOBAL",1)~ THEN GOTO 8
  IF ~Global("CON","GLOBAL",0)
Global("circle","GLOBAL",1)
Global("red","GLOBAL",1)
Global("long","GLOBAL",1)~ THEN GOTO 9
  IF ~Global("WIS","GLOBAL",0)
Global("circle","GLOBAL",1)
Global("square","GLOBAL",1)
Global("triangle","GLOBAL",1)~ THEN GOTO 10
  IF ~Global("CHA","GLOBAL",0)
Global("red","GLOBAL",1)
Global("green","GLOBAL",1)
Global("short","GLOBAL",1)~ THEN GOTO 11
  IF ~Global("DEX","GLOBAL",0)
Global("square","GLOBAL",1)
Global("blue","GLOBAL",1)
Global("short","GLOBAL",1)~ THEN GOTO 12
  IF ~Global("INT","GLOBAL",0)
Global("circle","GLOBAL",1)
Global("blue","GLOBAL",1)
Global("long","GLOBAL",1)~ THEN GOTO 13
  IF ~Global("PermMR","GLOBAL",0)
Global("blue","GLOBAL",1)
Global("green","GLOBAL",1)
Global("long","GLOBAL",1)~ THEN GOTO 14
  IF ~Global("stairbutton","GLOBAL",0)
Global("triangle","GLOBAL",1)
Global("red","GLOBAL",1)
Global("medium","GLOBAL",1)~ THEN GOTO 15
  IF ~Global("ITEM","GLOBAL",0)
Global("triangle","GLOBAL",1)
Global("green","GLOBAL",1)
Global("medium","GLOBAL",1)~ THEN GOTO 16
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #73750 /* ~You realize Lum the Mad was aptly named, as his unpredictable machine unleashes an effect you were not expecting.~ */
  IF ~RandomNum(10,1)~ THEN GOTO 17
  IF ~RandomNum(10,2)~ THEN GOTO 18
  IF ~RandomNum(10,3)~ THEN GOTO 19
  IF ~RandomNum(10,4)~ THEN GOTO 20
  IF ~RandomNum(10,5)~ THEN GOTO 21
  IF ~RandomNum(10,6)~ THEN GOTO 22
  IF ~RandomNum(10,7)~ THEN GOTO 23
  IF ~RandomNum(10,8)~ THEN GOTO 25
  IF ~RandomNum(10,9)~ THEN GOTO 26
  IF ~RandomNum(10,10)~ THEN GOTO 24
END

IF ~~ THEN BEGIN 7 // from: 2.9
  SAY #73761 /* ~You decide discretion is the better part of valor and leave the Machine alone for now. After a few seconds, the strange device seems to reset itself, and it becomes still and silent once again.~ */
  IF ~~ THEN DO ~DestroySelf()
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #73792 /* ~You feel a surge of energy through your body, causing your muscles to bulge with power.

<GABBER> gained 1 point of STRENGTH.~ */
  IF ~~ THEN DO ~SetGlobal("STR","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_STR_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #73793 /* ~A feeling of health and vitality washes over you.

<GABBER> gained 1 point of CONSTITUTION.~ */
  IF ~~ THEN DO ~SetGlobal("CON","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_CON_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3
  SAY #73794 /* ~You gain a sudden, deeper understanding of the mysteries of the world, as if a door had been opened within your mind.

<GABBER> gained 1 point of WISDOM.~ */
  IF ~~ THEN DO ~SetGlobal("WIS","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_WIS_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 5.4
  SAY #73795 /* ~You suddenly feel sure of yourself, and you radiate a powerful confidence... a confidence others can see in you.

<GABBER> gained 1 point of CHARISMA.~ */
  IF ~~ THEN DO ~SetGlobal("CHA","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_CHA_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.5
  SAY #73796 /* ~Your limbs feel quick and agile, and there is a new spring in your step.

<GABBER> gained 1 point of DEXTERITY.~ */
  IF ~~ THEN DO ~SetGlobal("DEX","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_DEX_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 5.6
  SAY #73797 /* ~You feel a tingling at the base of your brain, which quickly spreads throughout your entire skull.

<GABBER> gained 1 point of INTELLIGENCE.~ */
  IF ~~ THEN DO ~SetGlobal("INT","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_ONE_INT_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 5.7
  SAY #73798 /* ~A swirling globe of glowing light materializes around you, then vanishes. You feel an aura of magical protection that seems to seep down into your very bones.

<GABBER> gained permanent MAGIC RESISTANCE.~ */
  IF ~~ THEN DO ~SetGlobal("PermMR","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
ReallyForceSpell(LastTalkedToBy,GAIN_MAGIC_RESIST_PERMANENT)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 5.8
  SAY #73799 /* ~You hear the crackle of energy and the pop of power from the formerly inactive magical gate in the northeast corner of the room. The way down to the next level is now open.~ */
  IF ~~ THEN DO ~EraseJournalEntry(63824)
SetGlobal("StairButton","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
AddXP2DA("PLOT6D")
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 5.9
  SAY #73800 /* ~An item appears in your pack.~ */
  IF ~~ THEN DO ~SetGlobal("ITEM","GLOBAL",1)
SetGlobal("circle","GLOBAL",0)
SetGlobal("square","GLOBAL",0)
SetGlobal("triangle","GLOBAL",0)
SetGlobal("red","GLOBAL",0)
SetGlobal("blue","GLOBAL",0)
SetGlobal("green","GLOBAL",0)
SetGlobal("short","GLOBAL",0)
SetGlobal("medium","GLOBAL",0)
SetGlobal("long","GLOBAL",0)
SetGlobal("counter","GLOBAL",0)
GiveItemCreate("BLUN28",Player1,0,0,0)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 6.0
  SAY #73801 /* ~A dark beam shoots out from the machine.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,IMPRISONMENT_NO_SAVE)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 6.1
  SAY #73802 /* ~Flames shoot out of the machine and engulf you.~ */
  IF ~~ THEN DO ~ApplyDamage(LastTalkedToBy,50,FIRE)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 6.2
  SAY #73803 /* ~You feel your limbs begin to harden, and the world dissolves beneath a veil of stone.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,WIZARD_FLESH_TO_STONE_IGNORE_RESISTANCE)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 6.3
  SAY #73804 /* ~You are pleasantly surprised to see a potion appear in your pack.~ */
  IF ~~ THEN DO ~GiveItemCreate("POTN55",Player1,1,1,1)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 6.4
  SAY #73805 /* ~A blinding headache blurs your vision, causing your temples to feel as if they have collapsed into your brain. Suddenly, even the simplest of thoughts seem difficult.

<GABBER> loses 1 point of INTELLIGENCE.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,LOSE_ONE_INT_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 6.5
  SAY #73806 /* ~A bolt of lightning arcs through the air and strikes you flush in the chest.~ */
  IF ~~ THEN DO ~ApplyDamage(LastTalkedToBy,75,ELECTRICITY)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 6.6
  SAY #73807 /* ~Fortune has smiled on you, and instead of disaster, you feel the wisdom of experience fill your mind, giving you a deeper understanding of your own abilities.~ */
  IF ~~ THEN DO ~AddXPObject(LastTalkedToBy,100000)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 6.9
  SAY #73808 /* ~You feel a numbness in your joints and a loss of equilibrium and hand-eye coordination.

<GABBER> loses 1 point of DEXTERITY.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,LOSE_ONE_DEX_PERMANENT)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 6.7
  SAY #73809 /* ~A cloud of noxious gas spews forth.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,POISON_NO_SAVE)
DestroySelf()~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 6.8
  SAY #73810 /* ~A rift to the Negative Material Plane opens momentarily, and your very soul is ripped from your body.

<GABBER> loses 15 levels.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,LOSE_FIFTEEN_LEVELS)
DestroySelf()~ EXIT
END
