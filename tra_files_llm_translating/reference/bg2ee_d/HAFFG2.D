// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAFFG2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAFFG2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7843 /* ~Surely if Saerk killed my sister, I must avenge her murder. Yet killing for the purpose of revenge is murder by the tenets of the Order. I know not what I should do.~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7853 /* ~Black Blade of Disaster~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7854 /* ~Black Blade of Disaster~ */ GOTO 2
  IF ~ReactionLT(LastTalkedToBy(),FRIENDLY_LOWER)
~ THEN REPLY #7855 /* ~Lord Coprith sent me. I am to escort you out of town and help in any way I can.~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy(),NEUTRAL_UPPER)
~ THEN REPLY #7856 /* ~Coprith sent me, but I don't trust you. What exactly are you trying to do here? ~ */ GOTO 4
  IF ~~ THEN REPLY #7857 /* ~I am indifferent about you. Once you are out of town, you are on your own.~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7858 /* ~I am <GABBER>. Lord Coprith has asked that I escort you out of town.~ */ GOTO 6
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7859 /* ~Coprith wants me to take you safely out of town. What is going on?~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7844 /* ~Lord Coprith is a fine man, but I expected he could not hold his people's vengeance. I am Cernd. Will you name yourselves so I know my persecutors?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7845 /* ~Ahh, the blight shall pass, and I will return to cultivate better relations when the time is right.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7846 /* ~Your father is correct... your sister's murder cannot go unpunished. Saerk is clearly evil, and is it not every knight's responsibility to destroy evil?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7847 /* ~Do not let these thoughts of vengeance cloud your judgment. Killing for revenge is murder. Saerk must be brought to justice, and you must be the one to ensure that it is done.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7848 /* ~The answer is obvious. Everything that is wrong with this situation is the product of this man Saerk's scheming... your father's poverty and sister's death both. Saerk's life shall surely be forfeit for that of your sister's, and his wealth will become your father's.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7849 /* ~Mordenkainen's Sword~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7850 /* ~Mordenkainen's Sword~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #7851 /* ~Black Blade of Disaster~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #7852 /* ~Black Blade of Disaster
(Evocation) 

Level: 9
Range: 0
Duration: 18 rounds
Casting Time: 4
Area of Effect: Special
Saving Throw: None 

This spell enables the caster to create a black, blade-shaped planar rift about three feet long. It jumps into the caster's hand and is used as a normal sword, remaining there for the duration of the spell. The caster is considered to be proficient to the point of Grand Mastery in this weapon. The sword acts as a +5 weapon and deals 2-24 damage to its victims. Also, every time it hits a target, the victim must make a Save vs. Death at +4 or be disintegrated. There is also a 10% chance with every hit that the sword drains 4 levels from the target and heals the wielder 20 Hit Points.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 10 // from:
  SAY #7860 /* ~My name is unimportant. I will escort you out of town and then you are on your own.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #9293 /* ~Escaped Clone~ */
  IF ~~ THEN EXIT
END
