// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRGELD.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRGELD~

IF ~  Global("ohr_geld_plot","oh4000",0)
~ THEN BEGIN 0 // from:
  SAY #81610 /* ~Hold, traveler. These woods are not safe; has no one warned you of the peril surrounding you?~ */
  IF ~~ THEN REPLY #81614 /* ~I haven't been told much about these woods. Who might you be, stranger, and what dangers lie ahead?~ */ GOTO 1
  IF ~~ THEN REPLY #81617 /* ~Let me guess—you're the thing that makes them unsafe?~ */ GOTO 2
  IF ~~ THEN REPLY #81619 /* ~If it is indeed peril that surrounds us, then I am in my element. ~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #81620 /* ~I am Geld, and the dangers ahead are many indeed—rabid bears, old and forgotten hunting traps, and there have even been sightings of a ravenous wolf pack in the area. These are hostile woods indeed for ones such as yourself, er... what was your name, friend?~ */
  IF ~~ THEN REPLY #81622 /* ~I am <CHARNAME>. Tell me, Geld, what brings you to these hostile woods?~ */ GOTO 5
  IF ~~ THEN REPLY #81623 /* ~My name will come later. First, tell me why you are so conveniently here to warn me of these supposed dangers.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #81624 /* ~Kind friend, do I look to be in a position to challenge one such as yourself? Why, you are brimming with weaponry—and I, Geld, am but a simple peddler of useful things.~ */
  IF ~~ THEN REPLY #81625 /* ~Useful things?~ */ GOTO 4
  IF ~~ THEN REPLY #81626 /* ~You're too modest.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #81627 /* ~You do indeed look to be capable. But even one such as yourself cannot ignore dangers such as old and forgotten hunting traps, rabid bears, and even a pack of ravenous wolves. These woods are dangerous, er... what was your name again, friend? Perhaps I was rude earlier; I neglected to introduce myself—I am Geld.~ */
  IF ~~ THEN REPLY #81622 /* ~I am <CHARNAME>. Tell me, Geld, what brings you to these hostile woods?~ */ GOTO 5
  IF ~~ THEN REPLY #81623 /* ~My name will come later. First, tell me why you are so conveniently here to warn me of these supposed dangers.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 2.0 2.1
  SAY #81628 /* ~I make my living in this world peddling whatever trinkets or useful pieces of information I can acquire. A disgrace to some, perhaps, but I am kept fed. Perhaps better fed than others.~ */
  IF ~~ THEN REPLY #81629 /* ~And what's for sale right now?~ */ GOTO 6
  IF ~~ THEN REPLY #81630 /* ~I have a feeling you're about to sell me something intangible.~ */ GOTO 8
  IF ~~ THEN REPLY #81631 /* ~I see how it is. Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 1.0 3.0
  SAY #81632 /* ~Ah, hello, <CHARNAME>. My presence here is purely coincidental, I assure you. I am passing through this area on my way to Crimmor, and I thought that you would be interested in something I have for sale.~ */
  IF ~~ THEN REPLY #81633 /* ~Something for sale?~ */ GOTO 6
  IF ~~ THEN REPLY #81630 /* ~I have a feeling you're about to sell me something intangible.~ */ GOTO 8
  IF ~~ THEN REPLY #81634 /* ~I see how it is. Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0 7.0
  SAY #81635 /* ~Despite great personal danger, I've scouted a path through the woods ahead that will allow you to travel unharmed. I feel, and you must forgive me for being crass, that I deserve payment in exchange for knowledge of this path. The sum I ask for is a mere 5,000 gold pieces.~ */
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #81636 /* ~A steep price, but can safety truly have a price tag? Take your gold, Geld. ~ */ GOTO 14
  IF ~~ THEN REPLY #81637 /* ~I cannot afford such a price.~ */ GOTO 9
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81638 /* ~5,000 gold pieces? Are you mad, stupid, or both?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81638 /* ~5,000 gold pieces? Are you mad, stupid, or both?~ */ GOTO 11
  IF ~~ THEN REPLY #81639 /* ~Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 1.1 3.1
  SAY #81640 /* ~Be at ease, my friend! I am simply passing through this area on my way to Crimmor, and I thought you would be interested in something I have for sale.~ */
  IF ~~ THEN REPLY #81633 /* ~Something for sale?~ */ GOTO 6
  IF ~~ THEN REPLY #81630 /* ~I have a feeling you're about to sell me something intangible.~ */ GOTO 8
  IF ~~ THEN REPLY #81634 /* ~I see how it is. Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 4.1 5.1 7.1
  SAY #81641 /* ~Intangibles can be of great utility, friend. Despite great personal danger, I've scouted a path through the woods ahead that will allow you to travel unharmed. I feel, and you must forgive me for being crass, that I deserve payment in exchange for knowledge of this path. The sum I ask for is a mere 5,000 gold pieces.~ */
  IF ~  PartyGoldGT(4999)
~ THEN REPLY #81636 /* ~A steep price, but can safety truly have a price tag? Take your gold, Geld. ~ */ GOTO 14
  IF ~~ THEN REPLY #81637 /* ~I cannot afford such a price.~ */ GOTO 9
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #81638 /* ~5,000 gold pieces? Are you mad, stupid, or both?~ */ GOTO 10
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #81638 /* ~5,000 gold pieces? Are you mad, stupid, or both?~ */ GOTO 11
  IF ~~ THEN REPLY #81639 /* ~Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 4.2 5.2 6.1 6.4 7.2 8.1 8.4 10.1 10.2 11.1 11.2
  SAY #81642 /* ~I see. Well, take time to heed my warning on the path ahead—it may be even worse than I had described.~ */
  IF ~~ THEN DO ~AddJournalEntry(81750,INFO)
SetGlobal("ohr_geld_plot","oh4000",2)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.2 8.2
  SAY #81643 /* ~Perhaps I was... too aggressive in my pricing. I realize now that, were I to lower my price, we would both still benefit enormously. What about 2,500 gold pieces?~ */
  IF ~  PartyGoldGT(2499)
~ THEN REPLY #81644 /* ~A sizable discount, I suppose. Very well, take your gold.~ */ GOTO 12
  IF ~~ THEN REPLY #81637 /* ~I cannot afford such a price.~ */ GOTO 9
  IF ~~ THEN REPLY #81639 /* ~Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 6.3 8.3
  SAY #81645 /* ~Ah, well, because I do not wish to hear your cries of agony and pain from miles away, I will reduce my price so that we can both prosper. 4,500 gold pieces is my final offer.~ */
  IF ~  PartyGoldGT(4499)
~ THEN REPLY #81646 /* ~That is still a daunting price, but very well.~ */ GOTO 13
  IF ~~ THEN REPLY #81647 /* ~An offer I cannot afford, I'm afraid. ~ */ GOTO 9
  IF ~~ THEN REPLY #81639 /* ~Begone, merchant! You will not see a single coin from me!~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #81648 /* ~Marvelous, simply marvelous. You've made the right decision today, friend. Beyond me the path continues to the left, but I have cleared a path through the brush to the right. Keep your eyes open and you won't miss it. Do not stray from the path I have described, or your safety cannot be assured.~ */
  IF ~~ THEN REPLY #81649 /* ~Very well. Goodbye, Geld.~ */ DO ~AddJournalEntry(81751,INFO)
TakePartyGold(2500)
DestroyGold(2500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ EXIT
  IF ~~ THEN REPLY #86669 /* ~So I've just paid 2,500 gold pieces for "turn right up ahead"?~ */ DO ~TakePartyGold(2500)
DestroyGold(2500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 15
  IF ~~ THEN REPLY #81651 /* ~I think I've just been cheated. How about you give me my gold back, and I don't split your head like a log?~ */ DO ~TakePartyGold(2500)
DestroyGold(2500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 16
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #81648 /* ~Marvelous, simply marvelous. You've made the right decision today, friend. Beyond me the path continues to the left, but I have cleared a path through the brush to the right. Keep your eyes open and you won't miss it. Do not stray from the path I have described, or your safety cannot be assured.~ */
  IF ~~ THEN REPLY #81649 /* ~Very well. Goodbye, Geld.~ */ DO ~AddJournalEntry(81751,INFO)
TakePartyGold(4500)
DestroyGold(4500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ EXIT
  IF ~~ THEN REPLY #86668 /* ~So I've just paid 4,500 gold pieces for "turn right up ahead"?~ */ DO ~TakePartyGold(4500)
DestroyGold(4500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 15
  IF ~~ THEN REPLY #81651 /* ~I think I've just been cheated. How about you give me my gold back, and I don't split your head like a log?~ */ DO ~TakePartyGold(4500)
DestroyGold(4500)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 6.0 8.0
  SAY #81648 /* ~Marvelous, simply marvelous. You've made the right decision today, friend. Beyond me the path continues to the left, but I have cleared a path through the brush to the right. Keep your eyes open and you won't miss it. Do not stray from the path I have described, or your safety cannot be assured.~ */
  IF ~~ THEN REPLY #81649 /* ~Very well. Goodbye, Geld.~ */ DO ~AddJournalEntry(81751,INFO)
TakePartyGold(5000)
DestroyGold(5000)
SetGlobal("ohr_geld_plot","oh4000",1)
~ EXIT
  IF ~~ THEN REPLY #81650 /* ~So I've just paid 5,000 gold pieces for "turn right up ahead"?~ */ DO ~TakePartyGold(5000)
DestroyGold(5000)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 15
  IF ~~ THEN REPLY #81651 /* ~I think I've just been cheated. How about you give me my gold back, and I don't split your head like a log?~ */ DO ~TakePartyGold(5000)
DestroyGold(5000)
SetGlobal("ohr_geld_plot","oh4000",1)
~ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 12.1 13.1 14.1
  SAY #81652 /* ~Oh, be kind, surely you know that anyone CAN navigate through a forest... but it takes honed skill to know HOW to navigate through. Goodbye, my friend. Perhaps we shall see each other in the future.~ */
  IF ~~ THEN DO ~AddJournalEntry(81751,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 12.2 13.2 14.2
  SAY #81653 /* ~I'm sorry, but obviously I can't offer refunds when selling information. Before things get out of hand, I'll take my leave of you.~ */
  IF ~~ THEN DO ~AddJournalEntry(81751,INFO)
~ EXIT
END

IF ~  Global("ohr_geld_plot","oh4000",3)
~ THEN BEGIN 17 // from:
  SAY #81654 /* ~What did I tell you, friend? Dangerous woods. Quite dangerous indeed.~ */
  IF ~~ THEN REPLY #81655 /* ~If people don't pay you, you attack them with your pack of mangy dogs? Is that the racket?~ */ GOTO 18
  IF ~~ THEN REPLY #81656 /* ~Step aside. Your dogs don't scare me.~ */ GOTO 19
  IF ~~ THEN REPLY #81657 /* ~What is it you want, exactly?~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #81658 /* ~Keeps us fed.~ */
  IF ~~ THEN DO ~AddJournalEntry(81752,INFO)
SetGlobal("ohr_geld_plot","oh4000",4)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #81659 /* ~That's fine. They're not here to scare you to death; they've got teeth for that.~ */
  IF ~~ THEN DO ~AddJournalEntry(81752,INFO)
SetGlobal("ohr_geld_plot","oh4000",4)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #81660 /* ~Isn't it obvious?~ */
  IF ~~ THEN DO ~AddJournalEntry(81752,INFO)
SetGlobal("ohr_geld_plot","oh4000",4)
Enemy()
~ EXIT
END
