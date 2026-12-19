// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DESSLO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DESSLO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 12 11 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #17335 /* ~The hallway from our cells leads to the arena, and directly across from the door lies the entryway for the creatures. You may find the beastmaster there.~ */
  IF ~~ THEN REPLY #17336 /* ~Red! The color of blood! I should have guessed!~ */ GOTO 8
  IF ~~ THEN REPLY #17338 /* ~I shall try to find him once more, then.~ */ GOTO 9
  IF ~~ THEN REPLY #17339 /* ~Yellow! The color of ichor, the blood of gods! Also that of a wound not cleaned!~ */ GOTO 2
  IF ~~ THEN REPLY #17340 /* ~Bah! This is too much trouble. I have decided not to help you, Hendak.~ */ GOTO 1
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #17341 /* ~And also of the sun above, or the daisy! You are so intent on seeing what you wish the answer does not matter!~ */ GOTO 5
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17342 /* ~Green! Jealousy, or the gangrenous limb!~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.3 5.0 6.0
  SAY #17343 /* ~And also of the grass, or the leaves in the trees! You are so intent on seeing what you wish the answer does not matter!~ */
  IF ~~ THEN REPLY #17344 /* ~Black like the void! Or shadows! Or death!~ */ GOTO 4
  IF ~~ THEN REPLY #17345 /* ~And also of the night sky, or the coat of a fine steed! You are so intent on seeing what you wish the answer does not matter!~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.1 5.1 6.1 8.0 9.1 10.1
  SAY #17346 /* ~You have the key! You have it! Thank the gods! And thank you truly, my friend, for what you have done.~ [HENDAK07] */
  IF ~~ THEN REPLY #17347 /* ~Grey! As despair or the ennui and entropy that will claim the world!~ */ GOTO 4
  IF ~~ THEN REPLY #17348 /* ~Cacofiend
(Conjuration/Summoning)

Level: 7
Range: 35 ft.
Duration: 15 rounds
Casting Time: 9
Area of Effect: Special
Saving Throw: None

When this spell is cast, it teleports in a powerful fiend that will go on a rampage and attack everything in sight. Anyone under the effects of a Protection From Evil spell or scroll will not be targeted by the fiend. This is a dangerous spell to invoke, best saved for desperate times.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #17349 /* ~I'm sorry, Hendak, but I just cannot help you right now.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0 9.0
  SAY #17350 /* ~Now you are really stretching! What of clouds that bring life to the soil, or the purity of undyed wool?! You see what you wish; the answer does not matter!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #17351 /* ~It is a terrible thing to remain a captive and a slave. I hope you think on this, my friend.~ */
  IF ~~ THEN REPLY #17353 /* ~I suppose in part it does not matter. Obviously, this person causes much disturbance where'er <PRO_HESHE> goes. My interview is just to clarify the matter.~ */ GOTO 1
  IF ~~ THEN REPLY #17354 /* ~We are free, my brothers! Go now and free the women! Hendak will strike his blade into the heart of our so-called owner, so that he shall never trouble you again! Go and savor your freedom!~ [HENDAK21] */ GOTO 2
  IF ~~ THEN REPLY #17355 /* ~This... unit that contains me is powered by cells, by crystals. Take them and I can sleep... die... again die at last.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #17352 /* ~Gate
(Conjuration/Summoning) 

Level: 9
Range: 30 ft.
Duration: 33 rounds
Casting Time: 9
Area of Effect: Special 
Saving Throw: None 

By means of this spell, the caster calls an outer-planar creature—the pit fiend—to attack <PRO_HISHER> foes as well as <PRO_HIMHER>self, if <PRO_HESHE>'s not careful. The caster must use a Protection From Evil spell on <PRO_HIMHER>self (and comrades) to keep the devil from noticing <PRO_HIMHER>. If the caster fails to protect <PRO_HIMHER>self in this manner, the pit fiend will tear the caster and <PRO_HISHER> companions apart piece by piece, then feast on the remains.~ */
  IF ~~ THEN REPLY #17357 /* ~Well, that's gratitude for you. You aren't going to abandon me here, are you? We have to stay together! I... I feel it!~ [IMOENP60] */ GOTO 1
  IF ~~ THEN REPLY #17358 /* ~Praise be! We are free! Free at last!~ [GLAD201] */ GOTO 2
  IF ~~ THEN REPLY #17359 /* ~Thank you again, my friends. Now to the task of killing that fiend Lehtinan. Assist me if you wish. Otherwise, stand and watch the vengeance of Hendak be fulfilled!~ [HENDAK22] */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.2 6.2 8.1 9.2 10.0
  SAY #17356 /* ~I know you are prisoners. Some things do not change. You must escape this place and the master's experiments. There are others... like me, but of more recent experiments...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.0
  SAY #17360 /* ~Summon Fiend~ */
  IF ~~ THEN REPLY #17337 /* ~And also of apples, or the rose! You are so intent on seeing what you wish the answer does not matter!~ */ GOTO 2
  IF ~~ THEN REPLY #17361 /* ~Summon Fiend
(Conjuration/Summoning) 

Level: 8
Range: Visual range of the caster 
Duration: 15 rounds
Casting Time: 9
Area of Effect: Special
Saving Throw: None 

More powerful than the 7th-level variant, casting this Cacofiend spell summons a frenzied demon or devil. This fiend will attack everyone in the area who is not protected by a Protection From Evil spell. Only desperate or suicidal wizards use this spell.~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #17362 /* ~Symbol, Fear
(Conjuration/Summoning)

Level: 8
Range: 90 ft.
Duration: Special
Casting Time: 9
Area of Effect: 12-ft. radius
Saving Throw: Neg.

Symbol, Fear is a powerful enchantment that allows the wizard to inscribe a symbol on the ground or any other surface. The symbol will remain there until someone comes too close, at which point it will explode, causing all those within the area to make a Save vs. Spell at a -4 penalty or be affected by fear for 2 rounds + 1 round for every 3 levels of the caster.~ */
  IF ~~ THEN REPLY #17363 /* ~Run! Run! The slaves have escaped!~ [NOBLE101] */ GOTO 4
  IF ~~ THEN REPLY #17364 /* ~Ahhh! Run for your lives! They'll kill us for certain!~ [NOBLE201] */ GOTO 2
  IF ~~ THEN REPLY #17365 /* ~What?! Hendak? You ignorant, barbaric slave! You're behind all of this chaos, aren't you? I'll take it out of your hide!~ [LEHTIN07] */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #17366 /* ~Enough, fiend! You no longer own me, and I'll ensure that you no longer claim ownership over any other as well! I have survived your hellish fighting pit for years... you are no match for me!~ [HENDAK24] */
  IF ~~ THEN REPLY #17370 /* ~We shall see!~ [LEHTIN21] */ GOTO 7
  IF ~~ THEN REPLY #17371 /* ~There. It's finally over, Lehtinan... all the years of cruel and evil acts that you have committed for nothing more than coins in your pocket. Burn in the Abyss, fiend!~ [HENDAK08] */ GOTO 2
END

IF WEIGHT #0 ~InParty("Xzar")
~ THEN BEGIN 11 // from:
  SAY #20645 /* ~Spider~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~InParty("Montaron")
~ THEN BEGIN 12 // from:
  SAY #20646 /* ~Hmm... as the lady wishes.~ [VALYGA59] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
