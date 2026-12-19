// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DUNDLT2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DUNDLT2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 2 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #2219 /* ~You are truly a powerful being to have dispatched my forces so readily. I will use caution when I destroy you.~ */
  IF ~~ THEN REPLY #2231 /* ~That won't help you. I'll still win.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2230 /* ~As will I.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2232 /* ~I have nothing more to say to you.~ */ DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN BEGIN 1 // from:
  SAY #2220 /* ~Ah, you have done most excellently, my friend. For your appreciation of the dark arts, I will kill you last.~ */
  IF ~~ THEN REPLY #2233 /* ~Thanks.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2234 /* ~That's a foolish decision. I'll be going for you first.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #40213 /* ~Then face me on your own. Or must you hide behind your minions?~ */ GOTO 3
END

IF WEIGHT #1 ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN BEGIN 2 // from:
  SAY #2221 /* ~You and your vile unholy faith will now come to a terrible end, paladin. Do not beg for mercy when my poison consumes you.~ */
  IF ~~ THEN REPLY #2236 /* ~Your words are meaningless to me, witch. Faith is my armor and performing the will of my god is what pumps blood through my heart.~ */ DO ~Enemy()
~ GOTO 4
  IF ~~ THEN REPLY #2237 /* ~I have nothing more to say to you, necromancer.~ */ DO ~Enemy()
~ GOTO 4
  IF ~~ THEN REPLY #40214 /* ~Come then, witch, and face me in single combat. Let us test my righteous faith against your twisted arts.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #2222 /* ~Hmm. Intriguing. I am quite confident in my abilities. If you truly seek this, I will accept. If you have any allies out there, move them away from the bridge. When I see that they are gone, I will meet you there for our... sport.~ */
  IF ~~ THEN REPLY #2246 /* ~I agree. I'll do it.~ */ DO ~SetGlobal("CDPresioDuel","GLOBAL",1)
SetDialogue("")
~ EXIT
  IF ~~ THEN REPLY #2247 /* ~On second thought, I think I'll take my chances with your minions.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1 3.1 5.1
  SAY #2225 /* ~So be it. You'll regret it... as do all dogs who blindly follow a crippled master into certain death.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #2228 /* ~Yes! I relish the thought of personally burying my mace in your head. If you have allies, move them away from the bridge. I will meet you there.~ */
  IF ~~ THEN REPLY #2248 /* ~I will fight you with honor. You have my word.~ */ DO ~SetGlobal("CDPresioDuel","GLOBAL",2)
SetDialogue("")
~ EXIT
  IF ~~ THEN REPLY #2249 /* ~I do not trust that you will fight me honorably. I will face your minions, then you.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ GOTO 4
END
