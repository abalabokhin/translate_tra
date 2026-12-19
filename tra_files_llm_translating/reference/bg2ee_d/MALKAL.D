// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MALKAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MALKAL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2471 /* ~Salamander~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from: 2.1
  SAY #2472 /* ~Rainmaker, use yer mumbo-jumbo and make sure it don't rain when we're traveling in the outdoors! It makes me armor rust, me clothes damp, and me feet slosh about in me favorite boots.~ [KORGAN51] */
  IF ~~ THEN REPLY #2474 /* ~Bah! Tree-hugging dirt-eater! If yer god lived on Faerûn, I'd break his windows! Good fer nothin'! Go pluck mistletoe and frolic naked in glades!~ */ GOTO 2
  IF ~~ THEN REPLY #2475 /* ~Valygar! Ye're indeed a dervish! If I didn't know better, I'd swear there was a dwarf hidin' in the woodpile nine months before yer mam birthed ye!~ [KORGAN52] */ GOTO 4
  IF ~~ THEN REPLY #2476 /* ~Ye'd be wise to skulk about in the shadows and pick yer dainty locks, else yer time be up. Hear me, scoundrel?~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 2.0 3.0
  SAY #2473 /* ~You have no eyes... how did that occur?~ */
  IF ~~ THEN REPLY #2501 /* ~We want nothing to do with you or your mad schemes.~ */ GOTO 2
  IF ~~ THEN REPLY #2502 /* ~We'll join you on one condition... you pay us.~ */ GOTO 1
  IF ~~ THEN REPLY #2503 /* ~We have no time at present, but may soon.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.2 2.2 3.2
  SAY #2477 /* ~I hear you plain enough, dwarf. I seek no quarrel with your prowess.~ [HAERDA62] */
  IF ~~ THEN REPLY #2504 /* ~Drink hail! Then let us posthaste to the crypt and riches beyond ken!~ */ GOTO 2
  IF ~~ THEN REPLY #2505 /* ~Fine then, bowelhives! I'll be stirring dirt in the lavatory if ye change yer middling minds. Then about the tavern, should ye ponder further.~ */ GOTO 4
  IF ~~ THEN REPLY #2506 /* ~Nay, longlimbs. Ye're forcing me to be a bastard, and while that may be easy, free is the price. Leave it or take it.~ */ GOTO 3
END

IF ~false()~ THEN BEGIN 4 // from: 1.1 3.1
  SAY #2478 /* ~So the snakebelly ain't as dumb as he looks. There's a lad.~ */
  IF ~~ THEN REPLY #2481 /* ~Salamander~ */ GOTO 5
  IF ~~ THEN REPLY #2482 /* ~Nay, not so bold. The rest of these backpedalers 'aven't a clue. Ye and I, we know the longlimb's capacity fer the horrible and severe, eh friend? We know.~ */ GOTO 6
  IF ~~ THEN REPLY #2483 /* ~Ice Salamander~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 4.0 5.0 10.0
  SAY #2479 /* ~Aerie? AERIE! Cease yer whinin'! I'd swear on my father's coal cart ye were one o' them fey elves with all the blasted cryin' coming from ye.~ [KORGAN53] */
  IF ~~ THEN REPLY #2484 /* ~Hahahahahaa! Marvelous tale, gnome. Well told, well told. Only blight on ye is that trimmed beard and that loathsome pointy pickle hanging off yer face.~ [KORGAN55] */ GOTO 5
  IF ~~ THEN REPLY #2485 /* ~Yer combat prowess is a sight to behold, Minsc. Ye certain no dwarven blood runs through ye?~ [KORGAN56] */ GOTO 6
  IF ~~ THEN REPLY #2486 /* ~Boo points, I punch! Is very simple relationship, but it is effective. ~ [MINSC49] */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.1 10.1
  SAY #2480 /* ~Ye know, Bag o' Tricks, ye and I are nae so different. Ye fetch awe with eye of newt and tongue of salamander, I with battleaxe and bloodlust. ~ [KORGAN54] */
  IF ~~ THEN REPLY #2487 /* ~That rodent? Ye're at the beck and call of vermin?~ */ GOTO 8
  IF ~~ THEN REPLY #2488 /* ~Intelligence Increase~ */ GOTO 7
  IF ~~ THEN REPLY #2489 /* ~Warrior, perhaps chasing windmills be best left to ye.~ */ EXIT
  IF ~~ THEN REPLY #2490 /* ~That's a fine wooden staff you've there, woman. Tell me, ye crack acorns with it? Or call some rarebit friends to frolic with ye? ~ [KORGAN57] */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 6.1 7.1 13.1
  SAY #2491 /* ~Nature's servant makes no judgment on the woodlands. Your tone betrays you, Korgan. ~ [JAHEIR65] */
  IF ~~ THEN REPLY #2492 /* ~Perhaps ye could summon a horde of squirrels to take the day, or make a lovely leaf stew? Make sure ye and yer twig be of some use, though that use be lost on me.~ */ GOTO 8
  IF ~~ THEN REPLY #2493 /* ~Well, there be the rarest of sights.~ [KORGAN58] */ GOTO 7
  IF ~~ THEN REPLY #2494 /* ~Carved from the heart of a rotten treant, this spear smells of death. When held in your hands, it groans a little, as if reluctant to allow a living thing to touch it. In battle, the Spear of Withering spits a foul poison into its target upon each successful hit.

STATISTICS:

THAC0: +4
Damage: 1d6+4, + 4 poison damage
Damage type: Piercing
Speed Factor: 2
Proficiency Type: Spear
Type: Two-handed
Requires:
 5 Strength

Weight: 5~ */ EXIT
  IF ~~ THEN REPLY #2495 /* ~One of yer baker-legged ilk out under the sun. Rumor has it ye melt, cook like lamb on the spit, or'll fall apart, all limbs askew.~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 6.0 7.0 13.0
  SAY #2496 /* ~This blade, although only lightly enchanted, has achieved a semblance of awareness, enough so that it allows only the thief known as Yoshimo to wield it. Any other than he cannot use this flawless katana in battle.

STATISTICS:

THAC0: +1
Damage: 1d10+1 (slashing)
Speed Factor: 3
Proficiency Type: Katana
Type: One-handed
Requires:
 6 Strength

Weight: 5~ */
  IF ~~ THEN DO ~SetGlobal("MalWaits","GLOBAL",1)
Wait(10)
~ EXIT
END

IF ~Global("MalWaits","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #2497 /* ~The Underdark I left a lifetime ago. Ye blackskins are all the same: good fer three things... owning, hunting, and killing.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.2 5.2 10.2
  SAY #2498 /* ~I hate Amn. I hate the heat, the squalor, the desperation. Everyone has the silver tongue here. I hate the stagnant, lant-tepid brew... Oh! Friends! Ye'd hear me tale then?~ [KORGAN73] */
  IF ~~ THEN REPLY #2508 /* ~How do you say in Dwarvish "We want money"? ~ */ GOTO 5
  IF ~~ THEN REPLY #2509 /* ~I were sorely mistaken to think I'd find heroes amongst yer sorry lot. No pay, only rewards. I'll be herein should ye change that greedhead mind.~ */ GOTO 6
  IF ~~ THEN REPLY #2510 /* ~Ice Salamander~ */ GOTO 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #2499 /* ~Aye, so ye'd still be interested in my proposal then? Howe'er ye've mustered yer resolve, gird your loins so I've no witness to bear to weakness. We've a job to do.~ [KORGAN72] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #2500 /* ~We'll join you in plundering this crypt of its riches.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 6.3 7.3 13.3
  SAY #2507 /* ~Fine, then. Free it is. So long as we get a portion of the treasure.~ */
  IF ~~ THEN REPLY #2511 /* ~Goblin~ */ GOTO 8
  IF ~~ THEN REPLY #2512 /* ~Yes, we will join your cause and fight the good fight.~ */ GOTO 7
  IF ~~ THEN REPLY #2513 /* ~No, your cause curries no favor with us.~ */ EXIT
  IF ~~ THEN REPLY #2514 /* ~I'll be stewing prunes o'er a few spiced meads while you ponder. Perhaps we'll speak again, and ye will have grown some courage to replace the fear that cancers ye.~ */ GOTO 13
END
