// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GRAEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GRAEL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23360 /* ~Recognized? You mean the amulets you seem to all be wearing? ~ */
  IF ~~ THEN REPLY #23361 /* ~I thought you a secret organization of sorts. You need to be recognized?~ */ GOTO 1
  IF ~~ THEN REPLY #23362 /* ~Why is it not safe?~ */ GOTO 2
  IF ~~ THEN REPLY #23363 /* ~What...? Yes... yes, these are the symbols that show we are Harpers. Ehh, one second.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23364 /* ~Well, under certain circumstances we... uh... oh, look, Berinvar wants to speak with you. I'd better let you get going.~ */
  IF ~~ THEN REPLY #23365 /* ~And death will come on wings of song,
a song of long and winding guile,
and in the end your end I wend,
and in the end, a harp will smile!~ */ GOTO 5
  IF ~~ THEN REPLY #23366 /* ~My blade in his hide should answer you well enough. Here I did strike at his defenseless heart with a poison magical!~ */ GOTO 6
  IF ~~ THEN REPLY #23367 /* ~What in blazes is going on here?! Are you not his spy?~ */ GOTO 7
  IF ~~ THEN REPLY #23368 /* ~Stand down your weapon, or I will be forced to harm you!~ */ GOTO 8
  IF ~~ THEN REPLY #23383 /* ~A necromancer in the service of the Zhentarim, creating abominations for sale to the highest bidder. Far from their normal range, but not an unexpected enemy. ~ */ JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #23369 /* ~What? I demand to know what has happened here!~ */
  IF ~~ THEN REPLY #23372 /* ~I knew it! The whole thing was a setup!~ */ GOTO 5
  IF ~~ THEN REPLY #23373 /* ~And you were the pawn herein! You delivered the conjured poison to his very heart; that it was on my blade is but a point of semantics.~ */ GOTO 6
  IF ~~ THEN REPLY #23374 /* ~Nay, keep yours at your sides lest you anger those who Harp. The curtain has fallen and the actors should peaceably wander home!~ */ GOTO 7
  IF ~~ THEN REPLY #23375 /* ~I have no quarrel with you. We made the path difficult, but not unknowable, and in the end this fool did perish, as well he should. ~ */ GOTO 8
  IF ~~ THEN REPLY #23384 /* ~He could not lay low with such a flamboyant manner, and we knew of him quickly. You merely helped in the inevitable, and so you are free. ~ */ JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #23376 /* ~What was his crime? What is the reasoning for this murder?~ */
  IF ~~ THEN REPLY #23379 /* ~Murderer! You will pay for this!~ */ GOTO 5
  IF ~~ THEN REPLY #23380 /* ~So I was duped by both sides in this. Could neither side trust me?~ */ GOTO 6
  IF ~~ THEN REPLY #23381 /* ~Could you not have trusted me in this? I have a Harper in my party, for crying out loud!~ */ GOTO 7
  IF ~~ THEN REPLY #23382 /* ~Did you not think him strange? He was spying on the Harpers, an act that should make you question his alliances. You may not have known what he was, but we did.~ */ GOTO 8
  IF ~~ THEN REPLY #23385 /* ~Measure your words carefully. We seek the true mind behind your actions. Did he not seem suspicious? Did you not know what he was?~ */ JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.4 2.4 3.4
  SAY #23386 /* ~No, they could not. He would not tell you the true extent of his plans, and we were better served allowing him to think he had won. Do you know what he was?~ */
  IF ~~ THEN REPLY #23387 /* ~Only her presence kept you alive to question me. No doubt Jaheira would have tried the killing strike herself when you first met Xzar, but duty forbade it. ~ */ GOTO 5
  IF ~~ THEN REPLY #23388 /* ~Begone, and hopefully your next dealings with the Harpers will be more pleasant.~ */ GOTO 6
  IF ~~ THEN REPLY #23389 /* ~Hsss! Why do you come amongst usss? I begsss you to leave! The sssmell... the sssmell of food makesss usss wild!~ */ GOTO 7
  IF ~~ THEN REPLY #23390 /* ~Tell us where the passage to the beholder lair is, and I'll be out of your hair quickly enough.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0 4.0
  SAY #23391 /* ~Tell me who you are and what this place is first.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1 2.1 3.1 4.1
  SAY #23392 /* ~I've never seen ghouls act like you do... what is going on here?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2 2.2 3.2 4.2
  SAY #23393 /* ~I'm not your food... and I'll not leave until after I've destroyed all you undead monstrosities!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.3 2.3 3.3 4.3
  SAY #23394 /* ~You... wantsss to sssee the Great Feeder?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
