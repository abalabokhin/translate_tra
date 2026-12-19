// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMURDAUG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMURDAUG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 52 53 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #25597 /* ~What's this? Why, look here, Master Kieran. It seems that Lady Tymora has blessed your coffers this season after all. This hardy band of brave-looking souls will surely keep your kegs flowing well into the night!~ */
  IF ~~ THEN REPLY #25644 /* ~We haven't come for the drink. We are on an urgent quest to prevent a war with the barbarians in these parts.~ */ GOTO 30
  IF ~~ THEN REPLY #25645 /* ~Indeed. We have plenty of coin with which to quench our thirsts.~ */ GOTO 1
  IF ~~ THEN REPLY #25650 /* ~Perhaps another time. Right now we are in need of some information.~ */ GOTO 18
  IF ~~ THEN REPLY #25651 /* ~Sorry to disappoint you, but we must be on our way. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #25598 /* ~That's the spirit! Kieran here is the good barkeep of the Whistling Gallows. He will gladly see to your refreshment, just as he so graciously nurtures my own fondness for libation.~ */
  IF ~~ THEN DO ~SetGlobal("Know_Kieran","GLOBAL",1)
~ EXTERN ~DKIERAN2~ 15
END

IF ~~ THEN BEGIN 2 // from:
  SAY #25599 /* ~Come now, Kieran. You know that my heart is a cold and vacant tenement that will never again be occupied by such a fickle emotion as love. I drink because it is the only thing left that I do well.~ */
  IF ~~ THEN REPLY #25652 /* ~You speak rather well for a man who admits to being a drunkard. Who are you?~ */ DO ~SetGlobal("Know_Murdaugh","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #25653 /* ~I see. Could you tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25654 /* ~We'll leave you to your cups, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0 18.2 30.0
  SAY #25600 /* ~My name is Murdaugh of Auckney, wandering bard and failure extraordinaire. Welcome to Lonelywood. It is a pleasure to make your acquaintance.~ */
  IF ~~ THEN REPLY #25655 /* ~Well met, Murdaugh. Perhaps you could tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25656 /* ~"Failure"? You don't seem to have a very high opinion of yourself.~ */ GOTO 4
  IF ~~ THEN REPLY #25658 /* ~I've never heard of Auckney. How far away is it?~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #25660 /* ~Ah... a fellow entertainer. I too follow the path of a wandering bard. Perhaps we could exchange a tale or two?~ */ GOTO 10
  IF ~~ THEN REPLY #25661 /* ~A bard, eh? How about a tune then? A bit of merriment to accompany a few well-deserved mugs of ale.~ */ GOTO 10
  IF ~~ THEN REPLY #25662 /* ~Likewise. Well... we must be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #25607 /* ~Oh, on the contrary. I acknowledge the fact that I've been highly successful at failing at whatever task is set before me. It is the reason why I've wound up here, so far from Auckney.~ */
  IF ~~ THEN REPLY #25663 /* ~Perhaps you might *succeed* in providing us with a bit of information?~ */ GOTO 18
  IF ~~ THEN REPLY #25658 /* ~I've never heard of Auckney. How far away is it?~ */ GOTO 5
  IF ~~ THEN REPLY #25665 /* ~Interesting. Well... we must be off. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2 4.1
  SAY #25608 /* ~I'm not surprised you haven't heard of it. Auckney is a small kingdom that clings to the windy foothills of the Spine of the World mountains.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #25609 /* ~It lies upon the trade route, just beyond the pass, several days' journey to the south. Although, for me, Auckney is much, much further away than you could possibly imagine.~ */
  IF ~~ THEN REPLY #25666 /* ~What do you mean?~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #25667 /* ~The sadness in your voice tells me there is a tale to your sorrow. I would be honored to hear it.~ */ GOTO 10
  IF ~~ THEN REPLY #25668 /* ~Perhaps you could sing us a ballad from your homeland to liven things up around here?~ */ GOTO 10
  IF ~~ THEN REPLY #25653 /* ~I see. Could you tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25670 /* ~Well... we all get a little homesick every once in a while. Farewell, Murdaugh.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #25610 /* ~I mean that I am destined to never again set foot within the borders of my homeland. I am dead to Auckney.~ */
  IF ~~ THEN REPLY #25671 /* ~Why? Were you banished or something?~ */ GOTO 8
  IF ~~ THEN REPLY #25672 /* ~The way you drink, I'd wager it won't be long till you're dead to the rest of the world as well.~ */ GOTO 9
  IF ~~ THEN REPLY #25673 /* ~Interesting. Well then... farewell, Murdaugh of Auckney.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #25611 /* ~Indeed. Though it is a banishment imposed by my own actions—or inactions, rather. Alas. It is a sad tale, one that I do not wish to burden you with.~ */
  IF ~~ THEN REPLY #25674 /* ~We don't mind. Please, tell us your tale.~ */ GOTO 10
  IF ~~ THEN REPLY #25675 /* ~Thank the gods. It's no wonder you're trying to drown yourself in the bottle. You are about as uplifting as a funeral dirge.~ */ GOTO 9
  IF ~~ THEN REPLY #25677 /* ~Perhaps instead you could tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25679 /* ~We'll leave you alone then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.1
  SAY #25612 /* ~I am well-deserving of such a comment, my friend. Now, I fear my mouth has been neglecting this cup for far too long. If you would excuse me... I'd like to reacquaint the two.~ */
  IF ~~ THEN REPLY #25680 /* ~My apologies... I didn't mean to offend you. Please, tell us your tale.~ */ GOTO 10
  IF ~~ THEN REPLY #25681 /* ~Before we go... could you tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25679 /* ~We'll leave you alone then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.3 3.4 6.1 6.2 8.0 9.0
  SAY #25614 /* ~I am flattered by your request, but I'm afraid there is no art left in me. The best I can manage these days are a few uninspired words accompanied by sour notes plucked from broken heartstrings.~ */
  IF ~~ THEN EXTERN ~DKIERAN2~ 16
END

IF ~~ THEN BEGIN 11 // from:
  SAY #25615 /* ~Well said, my friend. Though I would have to say that those few "good" performances were inspired by the excess of drink, rather than the absence of it.~ */
  IF ~~ THEN REPLY #25684 /* ~Can I buy you a drink in exchange for a tale?~ */ GOTO 12
  IF ~~ THEN REPLY #25685 /* ~Great... another washed-up bard who gets his talent from a bottle. The gutters of the realms are full of drunkards who would sing for a cup of wine.~ */ GOTO 13
  IF ~~ THEN REPLY #25686 /* ~Very well. How about some information instead?~ */ GOTO 18
  IF ~~ THEN REPLY #25654 /* ~We'll leave you to your cups, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0 13.0
  SAY #25617 /* ~Very well, you supply the coin, and I shall spin a tale—though I cannot promise you will get your money's worth.~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #25688 /* ~I'll give you this shiny gold piece... a fair price for a tale.~ */ DO ~TakePartyGold(1)
~ GOTO 14
  IF ~  PartyGoldGT(4)
~ THEN REPLY #25689 /* ~Here... 5 gold should be enough for a few drinks.~ */ DO ~TakePartyGold(5)
~ GOTO 17
  IF ~  PartyGoldGT(9)
Gender(LastTalkedToBy,MALE)
~ THEN REPLY #25690 /* ~Here's 10 gold. That should fetch you enough wine for a star performance.~ */ DO ~TakePartyGold(10)
~ GOTO 15
  IF ~  PartyGoldGT(9)
Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #25690 /* ~Here's 10 gold. That should fetch you enough wine for a star performance.~ */ DO ~TakePartyGold(10)
~ GOTO 16
  IF ~~ THEN REPLY #25692 /* ~Never mind the tale. How about some information instead?~ */ GOTO 18
  IF ~  PartyGoldLT(1)
~ THEN REPLY #25693 /* ~I seem to be a bit short of coin right now. Maybe another time. Farewell.~ */ EXIT
  IF ~  PartyGoldGT(0)
~ THEN REPLY #25694 /* ~On second thought... I've better things to spend my money on. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #25618 /* ~Quite right. I have become a rather pathetic excuse for a bard. I suppose if this town *had* any gutters, you would no doubt find me there among the rest of the filth and discarded rubbish.~ */
  IF ~~ THEN REPLY #25695 /* ~Your words have moved me, bard. Can I buy you a drink in exchange for a tale?~ */ GOTO 12
  IF ~~ THEN REPLY #25677 /* ~Perhaps instead you could tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25654 /* ~We'll leave you to your cups, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #25619 /* ~A whole gold piece? Perhaps you'll get your money's worth after all.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #25620 /* ~I do not deserve such generous patronage, good sir. However, since this coin will undoubtedly find its way into the pockets of my good friend Kieran here, I shall accept your offer in the spirit of improved commerce.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 12.3
  SAY #25621 /* ~M'lady, you honor me with this noble gesture. I would not dare to offend you by refusing such generosity.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 12.1 14.0 15.0 16.0 18.3 31.2
  SAY #25622 /* ~Very well. If it is a tale you desire... then a tale you shall have. Now, put yourselves at ease, my friends. For the story I am about to tell is a true account, and, like all truths, should be received with the utmost attention to detail.~ */
  IF ~~ THEN REPLY #25570 /* ~Go on. We're listening.~ */ DO ~SetGlobal("Murdaugh_Quest","GLOBAL",2)
SetGlobal("Know_Rose","GLOBAL",1)
~ GOTO 33
  IF ~~ THEN REPLY #25702 /* ~On second thought... we don't have time for a tale right now. How about some information instead?~ */ DO ~SetGlobal("Murdaugh_Quest","GLOBAL",1)
~ GOTO 18
  IF ~~ THEN REPLY #25703 /* ~Never mind. You haven't even begun the story and already I've grown tired of your prattle. Farewell.~ */ DO ~SetGlobal("Murdaugh_Quest","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 0.2 2.1 3.0 4.0 6.3 8.2 9.1 11.2 12.4 13.1 17.1 19.3 20.2 21.2 22.1 23.5 24.0 25.1 26.0 27.1 28.0 29.0 30.1 31.1 32.0 34.0 52.1
  SAY #25624 /* ~As you wish. What is it you wish to know?~ */
  IF ~  GlobalLT("Hjollder_Quest","GLOBAL",11)
~ THEN REPLY #25704 /* ~What can you tell us about the barbarians rumored to be threatening the Dale?~ */ GOTO 19
  IF ~~ THEN REPLY #25705 /* ~We'd like to know more about the town of Lonelywood.~ */ GOTO 23
  IF ~  Global("Murdaugh_Quest","GLOBAL",0)
~ THEN REPLY #25706 /* ~You seem like an interesting fellow... tell us more of yourself.~ */ DO ~SetGlobal("Know_Murdaugh","GLOBAL",1)
~ GOTO 3
  IF ~  Global("Murdaugh_Quest","GLOBAL",1)
~ THEN REPLY #25707 /* ~Actually, we'd like to hear your tale now, if you don't mind.~ */ GOTO 17
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #25625 /* ~ 'Tis no rumor. There have been numerous reports of a huge army of tribesmen moving southward into the Dale. I assure you, the threat the barbarians pose to Lonelywood and the rest of the towns is *very* real.~ */
  IF ~~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 32
  IF ~~ THEN REPLY #25712 /* ~Why would the barbarians raise an army against the Ten Towns?~ */ GOTO 20
  IF ~~ THEN REPLY #25713 /* ~Things seem pretty quiet around here. Shouldn't the town be preparing for an attack?~ */ GOTO 21
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #25626 /* ~The barbarians have long been at odds with the Ten Towns, since the first settlers arrived in the Dale. The events of late are simply a prelude to another bloody chapter in the history of Icewind Dale.~ */
  IF ~~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 32
  IF ~~ THEN REPLY #25713 /* ~Things seem pretty quiet around here. Shouldn't the town be preparing for an attack?~ */ GOTO 21
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.2 20.1
  SAY #25627 /* ~If the barbarians set their gaze upon this town, I fear there is little we could do to stop them. When and if the attack comes, we'll fight till the end. However, with the mere handful of swords we can muster... it'll be like attempting to halt an avalanche with a whisper.~ */
  IF ~~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 32
  IF ~~ THEN REPLY #25720 /* ~What about the other towns? Surely they would send aid?~ */ GOTO 22
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.1
  SAY #25628 /* ~Lonelywood is far too remote and insignificant a community to warrant the protection of the larger towns. No, if war comes, they'll scurry to the safety of their own walls and watch as the barbarians burn Lonelywood to the ground.~ */
  IF ~~ THEN REPLY #25711 /* ~We've heard the barbarians have a camp nearby. Do you know where it is?~ */ GOTO 32
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 18.1
  SAY #25629 /* ~There isn't much to tell, really. Lonelywood is the northernmost of the Ten Towns. It is also one of the smallest settlements in the Dale. The folk that live here are mostly common tradesmen seeking to earn a living away from the fierce competition between the larger towns.~ */
  IF ~  Global("Body_Count","GLOBAL",1)
~ THEN REPLY #25726 /* ~Anything interesting happening in town?~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ GOTO 24
  IF ~  Global("Body_Count","GLOBAL",2)
~ THEN REPLY #25726 /* ~Anything interesting happening in town?~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Dolan","GLOBAL",1)
~ GOTO 25
  IF ~  Global("Body_Count","GLOBAL",3)
~ THEN REPLY #25726 /* ~Anything interesting happening in town?~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Doogal","GLOBAL",1)
~ GOTO 27
  IF ~~ THEN REPLY #25729 /* ~Is there any place around here to buy weapons and equipment?~ */ DO ~SetGlobal("Know_Emmerich","GLOBAL",1)
~ GOTO 34
  IF ~~ THEN REPLY #25730 /* ~Where can I find a priest in town?~ */ DO ~SetGlobal("Know_Quinn","GLOBAL",1)
~ GOTO 29
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #25630 /* ~Ah, yes. It seems that Digby, one of three brothers that live together here in town, finally got himself killed. Apparently, he was savaged by a wolf while setting traps in the forest. Rather ironic, isn't it?~ */
  IF ~~ THEN REPLY #25736 /* ~Yes, ironic. Let me ask you about something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #25631 /* ~As a matter of fact, there is. A couple of local trappers, brothers actually, both managed to get killed by some rabid wolf lurking on the outskirts of town. Other than that, I'd say 'tis business as usual around here.~ */
  IF ~~ THEN REPLY #25733 /* ~Both brothers were killed by the same wolf?~ */ GOTO 26
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #25632 /* ~Strange, isn't it? What's even more peculiar is that they were killed on separate occasions. First Digby, then Dolan.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 23.2
  SAY #25634 /* ~As a matter of fact, there is. Three local trappers, brothers actually, all managed to get killed by some rabid wolf lurking on the outskirts of town. Other than that, I'd say 'tis business as usual around here.~ */
  IF ~~ THEN REPLY #25747 /* ~All three brothers were killed by the same wolf?~ */ GOTO 28
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #25635 /* ~Strange, isn't it? What's even more peculiar is that they were all killed on separate occasions. First Digby, then Dolan, and finally Doogal.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 23.4
  SAY #25636 /* ~Quinn Silverfinger tends a shrine to Waukeen just across the lane from here. I'm sure the halfling gentleman would be eager to aid you in any way he can.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 0.0
  SAY #25637 /* ~Ah ha! A stalwart troupe of courageous adventurers on a quest for honor and glory! I was once like you... full of fire and spirit. These days, I'm content to simply be full of drink.~ */
  IF ~~ THEN REPLY #25652 /* ~You speak rather well for a man who admits to being a drunkard. Who are you?~ */ DO ~SetGlobal("Know_Murdaugh","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #25653 /* ~I see. Could you tell us of the recent goings-on in this part of the Dale?~ */ GOTO 18
  IF ~~ THEN REPLY #25654 /* ~We'll leave you to your cups, then. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 52 53 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 31 // from:
  SAY #25640 /* ~So, the intrepid heroes return, eh? I trust your quest goes well. What brings you back to the Whistling Gallows?~ */
  IF ~  Global("Murdaugh_Quest","GLOBAL",2)
PartyHasItem("IceRose")
~ THEN REPLY #26613 /* ~We found this ice rose out on the glacier...~ */ GOTO 49
  IF ~~ THEN REPLY #25760 /* ~We're in need of some information.~ */ GOTO 18
  IF ~  Global("Murdaugh_Quest","GLOBAL",1)
~ THEN REPLY #25707 /* ~Actually, we'd like to hear your tale now, if you don't mind.~ */ GOTO 17
  IF ~  Global("Know_Murdaugh","GLOBAL",1)
Global("CDMurduaghDaen","MYAREA",0)
PartyHasItem("cddaen")
~ THEN REPLY #40415 /* ~Murdaugh, we found this old journal from a bard. Could you try playing it for us?~ */ GOTO 57
  IF ~  Global("Know_Murdaugh","GLOBAL",1)
Global("CDMurduaghDaen","MYAREA",3)
PartyHasItem("cddaen")
PartyHasItem("myrloch")
~ THEN REPLY #40423 /* ~We have found Daen's blade, the Sword of Myrloch Vale.~ */ GOTO 55
  IF ~~ THEN REPLY #19149 /* ~Nothing in particular. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 19.0 20.0 21.0 22.0
  SAY #25641 /* ~I can't say that I do. However... you see that rugged dwarven gentleman at that table over there? I believe he might be able to point you in the right direction.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 17.0
  SAY #25642 /* ~There once was a time, many years ago,
When my heart, like a smith's forge, was aglow
With the brightly burning flames of passion.
I was a bard, and, as was the fashion,
I traveled the land, stopping each night
To perform for kind hosts who would invite
A wandering minstrel in for a meal.
Each ballad I sang did always appeal
To both nobility and commoner;
For I did sing of virtue and honor,~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 34 // from: 23.3
  SAY #25643 /* ~There are no blacksmiths in town, but Emmerich may be able to furnish you with weapons and equipment. He's a bowyer by trade. His cabin is in the southeastern corner of town.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 18
  IF ~~ THEN REPLY #4743 /* ~Thank you for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #26368 /* ~Quite right. In fact, his tiny brain was so pickled with spirits that it is all together possible that he tripped over a log on his way home and was devoured by ravenous squirrels as he lay unconscious.~ */
  IF ~~ THEN EXTERN ~DKIERAN2~ 11
END

IF ~~ THEN BEGIN 36 // from:
  SAY #26369 /* ~Man? Skeld was no man! He was a brutal savage... a half-ogre. He took pleasure in beating unruly patrons within an inch of their lives. Those who had the misfortune of *truly* upsetting the brute found themselves dancing at the end of a rope.~ */
  IF ~~ THEN EXTERN ~DKIERAN2~ 18
END

IF ~~ THEN BEGIN 37 // from:
  SAY #26370 /* ~Indeed. Many a traveler that lodged here at the inn spent a sleepless night lying in bed, listening to the eerie sound of the cold winter wind as it whistled through the frozen corpses dangling from the tree outside.~ */
  IF ~~ THEN EXTERN ~DKIERAN2~ 19
END

IF ~~ THEN BEGIN 38 // from: 33.0
  SAY #26568 /* ~Of fortune, glory, and other such things
That strike the fancies of peasants and kings.
Far and wide, throughout the realms I did roam;
Song was my life, and the road was my home.
Until one day, as I happened by chance,
To be entertaining, with song and dance,
A crowd of children from a nearby town,
When along came a servant of the crown.
A loyal steward of Auckney was he;
In his hands he bore a royal decree~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #26569 /* ~From which he read with a baritone voice:
Hear ye, hear ye, let the kingdom rejoice!
The princess of Auckney shall soon be wed
To the king's magistrate, Lord Hugh the Red.
His Majesty does graciously extend
An invitation for all to attend
Tonight's festivities at the castle,
To honor his most worthy vassal.
For the rest of his words, I did not wait.
Like an arrow, I shot straight for the gate~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #26590 /* ~Of the king's castle, where I did present
My skills as a bard for the night's event.
The king was kind, I'm pleased to report,
For he welcomed me into his court,
And treated me as an honored guest;
In return, I did promise him my best,
And even offered to compose a tune
So lovely it would make his subjects swoon.
Indeed, that night, I did keep to my word
And sang such a ballad that none had heard;~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #26591 /* ~It was a rousing tale of blood and gold,
Of heroes, villains, and kingdoms of old.
But as I performed, my eyes did meet
The gaze of an angel, lovely and sweet.
'Twas the young princess that captured my heart,
And for her I sang with all of my art,
Pouring my soul out with each ringing note
Until no more sound would come from my throat.
And when at last my performance did end,
The king himself was the first to commend~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #26592 /* ~Such a fine display of lyrical skill.
He offered gold as a sign of goodwill,
And he further insisted that I stay
As an honored guest until the day
His beloved daughter was to be wed,
To his chief magistrate, Lord Hugh the Red.
I humbly agreed, though I did not know
How strong my love for the princess would grow.
For each passing day was spent at her side,
And often, upon horseback, we did ride~ */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #26593 /* ~Out into the forests, near Castle Auck,
Where I would play music and she would talk
Of her betrothal to Lord Hugh the Red,
And how she wished she were free instead
To follow her heart and marry for love.
Oh, how I prayed to the heavens above
For the chance to make the princess my own,
But Tymora's dice had already been thrown.
As I pined in vain, the nights quickly passed,
And the day of the wedding came at last,~ */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #26594 /* ~But before the groom could offer his ring,
The princess bride declared to the king
That she loved another and could not bear
To marry the magistrate and forswear
Her one true love; at which point she did turn,
And spoke the words for which my heart did yearn:
I love thee, Murdaugh, and were it my say,
I would gladly marry you on this day.
Upon hearing her words, the groom went pale.
He turned to the king and started to rail;~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #26595 /* ~On about law and tradition he went,
Begging His Majesty not to consent,
For the princess was of the noble line
And could not be wed to some lowborn swine.
The king was torn, for his daughter was dear,
But the laws of the kingdom were quite clear;
So in silence he stood, shaking his head,
Until at last it was Lord Hugh the Red
Who proposed a solution—nay, a scheme,
Which, at that moment in time it did seem~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #26596 /* ~To be a fair and noble compromise,
For which I thought him to be very wise.
He pointed out that it was the king's right
By law to bestow the title of knight
Upon any man who succeeds in a quest.
In addition, he did further suggest,
That because I was not of noble birth,
There was but one way to prove my worth:
Journey to the north, where the icewind blows;
There you must find the fabled Glacier Rose.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #26597 /* ~The king did heed his magistrate's advice
And bade me quest for this rose made of ice,
And decreed to all that, should I succeed,
The hand of the princess he would concede.
So, with hope in my heart, I sallied forth
And began my journey through the frozen north;
For three years I did search, both high and low,
Across seas of ice and mountains of snow;
I visited all ten towns of Icewind Dale,
But alas, it seems, I was destined to fail.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #26598 /* ~After four long years, I gave up my search
And traded my quest for this lonely perch,
For it was here upon this very stool
That I realized I'd been played for a fool.
For as surely as the icewind blows,
There is no such thing as a Glacier Rose.~ */
  IF ~  PartyHasItem("IceRose")
~ THEN REPLY #26603 /* ~Ah, but there is. I just happened to have one right here.~ */ DO ~AddJournalEntry(26325,QUEST)
~ GOTO 49
  IF ~  !PartyHasItem("IceRose")
~ THEN REPLY #26604 /* ~*snore* Huh? Sorry, I must have dozed off.~ */ DO ~AddJournalEntry(26325,QUEST)
~ GOTO 51
  IF ~  !PartyHasItem("IceRose")
~ THEN REPLY #26605 /* ~That is the most depressing thing I've ever heard. You *are* pathetic.~ */ DO ~AddJournalEntry(26325,QUEST)
~ GOTO 51
  IF ~  !PartyHasItem("IceRose")
~ THEN REPLY #26606 /* ~A most excellent tale. Farewell, Murdaugh.~ */ DO ~AddJournalEntry(26325,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 49 // from: 31.0 48.0
  SAY #26599 /* ~What? How can this be? Surely this is some kind of trick... an illusion, perhaps?~ */
  IF ~~ THEN REPLY #26607 /* ~It is no trick. It is real, and I want you to have it.~ */ DO ~TakePartyItem("IceRose")
AddXP2DA("Level_12_Very_Hard")
DisplayStringNoNameDlg(Myself,26575)
~ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #26600 /* ~It *is* real! After all these years... at last I have found a Glacier Rose! Now I can return to Auckney and marry my true love, the Princess. Thank you, my friends. I am, and forever shall be, in your debt.~ */
  IF ~~ THEN REPLY #26608 /* ~You're welcome, Murdaugh. Farewell.~ */ DO ~SetGlobal("Murdaugh_Quest","GLOBAL",3)
AddJournalEntry(26326,QUEST_DONE)
EraseJournalEntry(26325)
EraseJournalEntry(23534)
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 48.1 48.2
  SAY #26601 /* ~Yes, go ahead and mock my pain. I do not blame you. True love, quests, roses of ice... I was a fool to believe in such fairy tale nonsense.~ */
  IF ~~ THEN REPLY #26609 /* ~Perhaps. Farewell, Murdaugh.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 53 even though they appear after this state */
~  Global("Murdaugh_Quest","GLOBAL",3)
~ THEN BEGIN 52 // from:
  SAY #26602 /* ~Ah, my friends. It is good to see you again. I am all packed for my return to Auckney. Once the road is safe to travel, I'll be on my way back to my beautiful princess. What say we have a drink to celebrate?~ */
  IF ~~ THEN REPLY #26610 /* ~An excellent idea. Kieran, a round of drinks, please.~ */ DO ~StartStore("Kieran1",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #25650 /* ~Perhaps another time. Right now we are in need of some information.~ */ GOTO 18
  IF ~~ THEN REPLY #25651 /* ~Sorry to disappoint you, but we must be on our way. Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("CDMurduaghDaen","MYAREA",2)
Global("CDDaen","GLOBAL",0)
~ THEN BEGIN 53 // from:
  SAY #40419 /* ~A rousing tale to be sure, but the spirit is restless. It's looking for its old weapon.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #40420 /* ~Perhaps if you could find it, he would be at rest once again.~ */
  IF ~~ THEN DO ~DestroyItem("cddaen")
GiveItemCreate("cddaen",LastTalkedToBy,1000,0,0)
SetGlobal("CDMurduaghDaen","MYAREA",3)
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 31.4
  SAY #40424 /* ~Well done, travelers. Let us try the ballad once more.~ */
  IF ~~ THEN DO ~SetGlobal("CDDaen","GLOBAL",5)
TakePartyItem("cddaen")
UseItem("cddaen",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from:
  SAY #40422 /* ~You flatter me, spirit.~ */
  IF ~~ THEN DO ~DestroyItem("cddaen")
~ EXTERN ~CDDAEN~ 7
END

IF ~~ THEN BEGIN 57 // from: 31.3
  SAY #40416 /* ~Let's see, let's see... this is a difficult piece, but I think I'm up to it.~ */
  IF ~~ THEN DO ~SetGlobal("CDDaen","GLOBAL",5)
TakePartyItem("cddaen")
UseItem("cddaen",Myself)
~ EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #40417 /* ~Your blade? Speak plainly, spirit.~ */
  IF ~~ THEN EXTERN ~CDDAEN~ 11
END
