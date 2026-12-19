// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDUGOTH.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDUGOTH~

IF ~  AreaCheck("ar0043")
Global("OHD_postaz","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #75314 /* ~DORN! EXPLAIN YOURSELF!~ [OH75314] */
  IF ~~ THEN REPLY #75315 /* ~Ur-Gothoz, I presume?~ */ DO ~SetGlobal("OHD_postaz","LOCALS",1)
~ EXTERN ~DORNJ~ 431
END

IF ~~ THEN BEGIN 1 // from:
  SAY #75317 /* ~Don't play the fool with me, half-orc! ~ [OH75317] */
  IF ~~ THEN REPLY #75318 /* ~"Play" the fool?~ */ EXTERN ~DORNJ~ 432
  IF ~~ THEN REPLY #75319 /* ~What's he on about?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #75322 /* ~Our contact was severed; do not deny it! I was forced to take this more... public avenue of contacting you.~ [OH75322] */
  IF ~~ THEN REPLY #75323 /* ~I didn't hear him try to deny it.~ */ GOTO 3
  IF ~~ THEN REPLY #75324 /* ~Your patron is rather excitable, isn't he?~ */ EXTERN ~DORNJ~ 434
  IF ~~ THEN REPLY #75325 /* ~Yeah, that was I. Sorry about that.~ */ GOTO 7
  IF ~~ THEN REPLY #75326 /* ~You're going to try and bind that into a sword? Really?~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #75327 /* ~Silence, godling. I am having words with my servant. Dorn! Explain this breach of our agreement!~ [OH75327] */
  IF ~~ THEN EXTERN ~DORNJ~ 433
END

IF ~~ THEN BEGIN 4 // from:
  SAY #75329 /* ~What? Why would I sever our bond?~ [OH75329] */
  IF ~~ THEN REPLY #75330 /* ~How should he know? You don't tell him why you want him to kill people. Why would he think you'd explain something as inconsequential as this?~ */ EXTERN ~DORNJ~ 436
  IF ~~ THEN REPLY #75331 /* ~That's a good question. Why would he sever your bond?~ */ EXTERN ~DORNJ~ 436
  IF ~~ THEN REPLY #75332 /* ~Obviously, that's something he'd never do. NEVER. Why, he'd rather be bound in an abyssal runesword than see you out from beneath his thumb.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from:
  SAY #75333 /* ~Muzzle your pet, Dorn, unless you'd rather see it flayed to the bone.~ [OH75333] */
  IF ~~ THEN EXTERN ~DORNJ~ 435
END

IF ~~ THEN BEGIN 6 // from:
  SAY #75337 /* ~Well, Dorn? How do you explain this disruption?~ [OH75337] */
  IF ~~ THEN EXTERN ~DORNJ~ 433
END

IF ~~ THEN BEGIN 7 // from: 2.2
  SAY #75338 /* ~You? You don't even comprehend your own power, much less how to wield it in such a manner.~ [OH75338] */
  IF ~~ THEN REPLY #75339 /* ~It was an accident. Sorry. Won't happen again.~ */ GOTO 9
  IF ~~ THEN REPLY #75340 /* ~I was testing the strength of your bond.~ */ GOTO 10
  IF ~~ THEN REPLY #75341 /* ~Well, it's not like your bond was particularly strong now, was it?~ */ GOTO 14
END

IF ~~ THEN BEGIN 8 // from: 2.3 4.2
  SAY #75342 /* ~Bind me into a— Curse you, Dorn, what treachery have you planned against me?~ [OH75342] */
  IF ~~ THEN REPLY #75343 /* ~Oh relax, you bloody great demon. It was a joke.~ */ GOTO 15
  IF ~~ THEN REPLY #75344 /* ~Yes, Dorn. Tell him what treachery you have planned against him.~ */ EXTERN ~DORNJ~ 7
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75345 /* ~Forgive me, O great and powerful Ur-Gothoz. My ill-considered jest was simply meant to lighten the mood.~ */ GOTO 16
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75345 /* ~Forgive me, O great and powerful Ur-Gothoz. My ill-considered jest was simply meant to lighten the mood.~ */ EXTERN ~DORNJ~ 436
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #75350 /* ~You expect me to believe you severed our connection? The bond between a patron and his blackguard servant is deeper than you can ever understand, <PRO_RACE>.~ [OH75350] */
  IF ~~ THEN REPLY #75351 /* ~Yup. Do you?~ */ GOTO 18
  IF ~~ THEN REPLY #75352 /* ~What you believe is no concern of mine.~ */ GOTO 11
  IF ~~ THEN REPLY #75353 /* ~Why would anyone in their right mind claim such a thing—to the face of the demon in question, no less—if it weren't the truth?~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 7.1
  SAY #75354 /* ~You dare situate yourself between Ur-Gothoz and his servant?~ [OH75354] */
  IF ~~ THEN REPLY #75355 /* ~I said I was sorry.~ */ GOTO 14
  IF ~~ THEN REPLY #75356 /* ~I didn't think it would work. I guess I underestimated the extent of my own power.~ */ GOTO 11
  IF ~~ THEN REPLY #75357 /* ~I tried, O mighty one. But your loyal servant Dorn Il-Khan bid me halt in my efforts.~ */ GOTO 22
END

IF ~~ THEN BEGIN 11 // from: 9.1 9.2 10.1
  SAY #75358 /* ~If you truly wield the power you claim, I cannot allow you to continue influencing my minion. Dorn, prove your loyalty to me. Dispose of this worm.~ [OH75358] */
  IF ~~ THEN REPLY #75359 /* ~Go ahead, Dorn. Prove your loyalty to your pitscum master.~ */ EXTERN ~DORNJ~ 444
  IF ~~ THEN REPLY #75360 /* ~After all I've done for you, this is how you repay me?~ */ EXTERN ~DORNJ~ 444
  IF ~~ THEN REPLY #75361 /* ~I'm not the influence you should be concerned about, Ur-Gothoz. There are others who seek to take your servant from you.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.2
  SAY #75362 /* ~What? There's another who'd dare cross Ur-Gothoz?~ [OH75362] */
  IF ~~ THEN REPLY #75363 /* ~Oh yes. Tell him, Dorn. Tell him about Azothet's offer.~ */ EXTERN ~DORNJ~ 437
END

IF ~~ THEN BEGIN 13 // from:
  SAY #75365 /* ~Azothet dares to scheme against me again? Is this true, Dorn? Do you plot my downfall with that wretched marilith?~ [OH75365] */
  IF ~~ THEN REPLY #75366 /* ~You misunderstand! He let Azothet believe he's a traitor, to better uncover her plans against you. Isn't that right, Dorn?~ */ EXTERN ~DORNJ~ 7
  IF ~~ THEN REPLY #75367 /* ~Better to work with Azothet than serve the whims of some moldy old demon.~ */ EXTERN ~DORNJ~ 453
END

IF ~~ THEN BEGIN 14 // from: 7.2 10.0
  SAY #75368 /* ~Dorn! This <PRO_RACE>'s insolence is intolerable. Teach it its proper place.~ [OH75368] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #75369 /* ~Forgive me, Ur-Gothoz. I meant no offense.~ */ GOTO 16
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #75369 /* ~Forgive me, Ur-Gothoz. I meant no offense.~ */ EXTERN ~DORNJ~ 441
  IF ~~ THEN REPLY #75370 /* ~Forgive me, Ur-Gothoz. I merely sought to help my friend Dorn after he told me he feared the loss of his bond to you.~ */ GOTO 22
  IF ~~ THEN REPLY #75371 /* ~That's right, Dorn. Do as your master orders, as always.~ */ EXTERN ~DORNJ~ 444
END

IF ~~ THEN BEGIN 15 // from: 8.0
  SAY #75372 /* ~You would mock me? Such impudence cannot go unpunished. Dorn! Exterminate this nuisance!~ [OH75372] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #75373 /* ~Forgive me, Ur-Gothoz. I meant no offense.~ */ GOTO 19
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #75373 /* ~Forgive me, Ur-Gothoz. I meant no offense.~ */ EXTERN ~DORNJ~ 441
  IF ~~ THEN REPLY #75374 /* ~Do as your lord commands, Dorn. Let him have no doubt as to your loyalty.~ */ EXTERN ~DORNJ~ 441
  IF ~~ THEN REPLY #75375 /* ~That's right, Dorn. Obey your master like a good little dog.~ */ EXTERN ~DORNJ~ 444
END

IF ~~ THEN BEGIN 16 // from: 8.2 14.0
  SAY #75376 /* ~I am unamused, <PRO_RACE>. Count yourself lucky I've better things to do with my time than deal with simpering godlings. Now, Dorn, your abrupt absence. Explain yourself.~ [OH75376] */
  IF ~~ THEN EXTERN ~DORNJ~ 438
END

IF ~~ THEN BEGIN 17 // from:
  SAY #75378 /* ~It's true you lack the power to sever our bond, but the truth's just another tool for a liar's tongue. I'm watching you, Dorn. Do not disappoint me.~ [OH75378] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 9.0
  SAY #75381 /* ~No! Dorn, cut this jester down.~ [OH75381] */
  IF ~~ THEN REPLY #75382 /* ~Do as your master bids, Dorn. Cut me down.~ */ EXTERN ~DORNJ~ 444
END

IF ~~ THEN BEGIN 19 // from: 15.0
  SAY #75385 /* ~Then your meaning was well hidden.~ [OH75385] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #75386 /* ~I'll waste no more time dealing with the likes of you. Now, Dorn! Explain the severing of our bond.~ [OH75386] */
  IF ~~ THEN EXTERN ~DORNJ~ 438
END

IF ~~ THEN BEGIN 21 // from:
  SAY #75387 /* ~Then your meaning was well hidden. Dorn, prove your loyalty! Gut this jester.~ [OH75387] */
  IF ~~ THEN EXTERN ~DORNJ~ 450
END

IF ~~ THEN BEGIN 22 // from: 10.2 14.2
  SAY #75388 /* ~Your words drip with lies, mortal.~ [OH75388] */
  IF ~~ THEN REPLY #75389 /* ~Dorn, you didn't tell him?~ */ EXTERN ~DORNJ~ 442
END

IF ~~ THEN BEGIN 23 // from:
  SAY #75409 /* ~Let him prove his loyalty. Dorn, my loyal servant... This chattering jackanapes wearies me. Kill <PRO_HIMHER>, won't you?~ [OH75409] */
  IF ~~ THEN EXTERN ~DORNJ~ 450
END

IF ~~ THEN BEGIN 24 // from:
  SAY #75410 /* ~I am satisfied of your loyalty, Dorn Il-Khan. I know not how the link was broken, but you clearly played no role in it. Go about your business, and await my next command.~ [OH75410] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #75411 /* ~Dorn, is this true?~ [OH75411] */
  IF ~~ THEN EXTERN ~DORNJ~ 448
END

IF ~~ THEN BEGIN 26 // from:
  SAY #75413 /* ~Do you think I'm stupid?~ [OH75413] */
  IF ~~ THEN REPLY #75414 /* ~Perish the thought, maleficent one. ~ */ GOTO 27
  IF ~~ THEN REPLY #75415 /* ~A little.~ */ GOTO 28
  IF ~~ THEN REPLY #75416 /* ~No, but I hoped to be proven wrong.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #75417 /* ~You really expect me to believe this towering heap of lies? Do you think I am a fool? Dorn! Strip the flesh from this jester's bones and pray for a fate that's half as merciful!~ [OH75417] */
  IF ~~ THEN REPLY #75418 /* ~Go ahead, Dorn. Sit, fetch, slay your friends.~ */ EXTERN ~DORNJ~ 453
END

IF ~~ THEN BEGIN 28 // from: 26.1
  SAY #75422 /* ~Dorn! I want this arrogant worm's head on a pike.~ [OH75422] */
  IF ~~ THEN EXTERN ~DORNJ~ 450
END

IF ~~ THEN BEGIN 29 // from: 26.2
  SAY #75424 /* ~Perhaps in death you'll find some comfort in the knowledge that you were right. Dorn, cut the jester's tongue from <PRO_HISHER> mouth. And while you're about it, take <PRO_HISHER> head from <PRO_HISHER> body, as well.~ [OH75424] */
  IF ~~ THEN EXTERN ~DORNJ~ 450
END

IF ~~ THEN BEGIN 30 // from:
  SAY #75439 /* ~I am satisfied of your loyalty, Dorn Il-Khan—for now. I shall deal with Azothet in my own way. Go about your business, and await my next command. But know, I am watching.~ [OH75439] */
  IF ~~ THEN EXTERN ~DORNJ~ 456
END

IF ~  Global("OHD_ritual","OH5120",14)
~ THEN BEGIN 31 // from:
  SAY #77474 /* ~What is this? Who dares summon Ur-Gothoz?~ [OH77474] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual","OH5120",15)
~ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #77475 /* ~Dorn?! Explain yourself, half-orc.~ [OH77475] */
  IF ~~ THEN EXTERN ~DORNJ~ 804
END

IF ~  Global("OHD_ritual","OH5120",10)
~ THEN BEGIN 33 // from:
  SAY #77477 /* ~Dorn! I sense a great change in you. What have you done?~ [OH77477] */
  IF ~~ THEN REPLY #77478 /* ~He's done as you would have wished, great Ur-Gothoz—disposed of your adversary, Azothet.~ */ GOTO 34
  IF ~~ THEN REPLY #77479 /* ~He didn't do anything. I was there.~ */ GOTO 37
  IF ~~ THEN REPLY #77480 /* ~He's done you a favor, though I doubt you'll see it that way.~ */ GOTO 37
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #77481 /* ~Is this true, Dorn? Have you eliminated the accursed Azothet?~ [OH77481] */
  IF ~~ THEN EXTERN ~DORNJ~ 805
END

IF ~~ THEN BEGIN 35 // from: 38.0
  SAY #77483 /* ~You should never have undertaken this without informing me first. But I must admit, I am not displeased with the result.~ [OH77483] */
  IF ~~ THEN EXTERN ~DORNJ~ 806
END

IF ~~ THEN BEGIN 36 // from: 38.1
  SAY #77485 /* ~You should not have gone behind my back, but I'm impressed by this display of initiative. I have, perhaps, underestimated your value. You have potential. I shall make better use of it in future. For now, take this—a gift from an appreciative patron.~ [OH77485] */
  IF ~~ THEN DO ~GiveItemCreate("ohdmask","dorn",1,1,1)
~ EXTERN ~DORNJ~ 807
END

IF ~~ THEN BEGIN 37 // from: 33.1 33.2
  SAY #77487 /* ~Silence, <PRO_RACE>! I am speaking with my servant. Explain yourself, Dorn.~ [OH77487] */
  IF ~~ THEN EXTERN ~DORNJ~ 808
END

IF ~~ THEN BEGIN 38 // from:
  SAY #77489 /* ~And you'd have me believe you did this out of the goodness of your heart?~ [OH77489] */
  IF ~~ THEN REPLY #90360 /* ~You aren't happy to see an enemy like Azothet humiliated so?~ */ GOTO 35
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #90361 /* ~He did it for you, Ur-Gothoz. You should be rewarding, not browbeating him.~ */ GOTO 36
  IF ~  !CheckStatGT(Player1,15,CHR)
~ THEN REPLY #90361 /* ~He did it for you, Ur-Gothoz. You should be rewarding, not browbeating him.~ */ GOTO 39
  IF ~~ THEN REPLY #90362 /* ~He did it that he may be free of your ill-considered whims, glabrezu.~ */ EXTERN ~DORNJ~ 809
END

IF ~~ THEN BEGIN 39 // from: 38.2
  SAY #90364 /* ~I see what you are doing here, half-orc. You would be free of my command. I'll not allow it.~ [OH90364] */
  IF ~~ THEN REPLY #90365 /* ~He seeks only to serve you, Ur-Gothoz. Imagine what he can accomplish for you now that he wields Azothet's power.~ */ GOTO 40
  IF ~~ THEN REPLY #90366 /* ~Try and stop it, glabrezu.~ */ EXTERN ~DORNJ~ 809
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #90367 /* ~I can well imagine what he'll do with that power—which is why he must be destroyed.~ [OH90367] */
  IF ~~ THEN DO ~ActionOverride("ohdugoth",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #75393 /* ~Azothet plots against me? I'll have her head on a stake for this.~ [OH75393] */
  IF ~~ THEN EXTERN ~DORNJ~ 8
END

IF ~~ THEN BEGIN 42 // from:
  SAY #75395 /* ~Perhaps. Perhaps you yourself will be the instrument of her destruction.~ [OH75395] */
  IF ~~ THEN EXTERN ~DORNJ~ 443
END

IF ~~ THEN BEGIN 43 // from:
  SAY #75437 /* ~Why should I believe you?~ [OH75437] */
  IF ~~ THEN EXTERN ~DORNJ~ 10
END

IF ~~ THEN BEGIN 44 // from:
  SAY #75439 /* ~I am satisfied of your loyalty, Dorn Il-Khan—for now. I shall deal with Azothet in my own way. Go about your business, and await my next command. But know, I am watching.~ [OH75439] */
  IF ~~ THEN EXTERN ~DORNJ~ 456
END

IF ~  Global("OHD_ritual","OH5120",7)
~ THEN BEGIN 45 // from:
  SAY #77310 /* ~Who dares? Who dares summon Ur-Gothoz from—~ [OH77310] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual","OH5120",8)
~ EXTERN ~DORNJ~ 11
END

IF ~~ THEN BEGIN 46 // from:
  SAY #77312 /* ~Dorn? What is the meaning of this?~ [OH77312] */
  IF ~~ THEN REPLY #77313 /* ~It's your doom, dark one.~ */ EXTERN ~DORNJ~ 761
  IF ~~ THEN REPLY #77314 /* ~It's a pronoun used to identify a specific person or thing.~ */ EXTERN ~DORNJ~ 760
  IF ~~ THEN REPLY #77315 /* ~Surely you can guess.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.2
  SAY #77316 /* ~Treacherous half-orc! Do you truly think to steal my power?~ [OH77316] */
  IF ~~ THEN EXTERN ~DORNJ~ 12
END

IF ~~ THEN BEGIN 48 // from:
  SAY #77318 /* ~I'll drag you into the Abyss for this, Dorn!~ [OH77318] */
  IF ~~ THEN EXTERN ~DORNJ~ 13
END
