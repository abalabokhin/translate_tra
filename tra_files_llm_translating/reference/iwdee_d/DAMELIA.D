// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DAMELIA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAMELIA~

IF ~  GlobalGT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
GlobalLT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",3)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #25 /* ~You're one of those adventurers who went up into Dragon's Eye, aren't you?! Well, who told you to stir up the Hells and drive all those beasts into town?!~ */
  IF ~  Global("Arundel_Belhifet","GLOBAL",0)
~ THEN REPLY #1705 /* ~I had nothing to do with these attackers—but I *will* get to the bottom of it. In the meantime, I'm in need of a meal, if the kitchen's open.~ */ GOTO 10
  IF ~  GlobalGT("Arundel_Belhifet","GLOBAL",0)
~ THEN REPLY #1706 /* ~Those attackers in the town were *not* from Dragon's Eye. They're part of another problem—which I fear I will have to deal with presently. In the meantime, I'm in need of a meal, if the kitchen's open.~ */ GOTO 10
  IF ~~ THEN REPLY #1763 /* ~Have a care where your words fall, woman, or your tongue will follow. Now leave me to my work.~ */ DO ~IncrementGlobal("Evil_Amelia_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #1761 /* ~Keep your damn horses stabled, I'll get to you in a momen...! Eh? What's this—some sort of magery?~ */
  IF ~~ THEN REPLY #1764 /* ~Uh... excuse me?~ */ GOTO 2
  IF ~~ THEN REPLY #1765 /* ~What the Hells are you blathering about, woman?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #1768 /* ~Ha! I'm just surprised to see a new face in Kuldahar is all—thought I'd never see another customer, the pass buried in snow as it is. You must be looking for something fierce to brave the winter's chill like that.~ */
  IF ~~ THEN REPLY #1769 /* ~I'm looking for a meal, if the kitchen's still open.~ */ GOTO 10
  IF ~  Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN REPLY #1770 /* ~I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar.~ */ GOTO 11
  IF ~~ THEN REPLY #1771 /* ~I'm looking for a room for the night.~ */ GOTO 4
  IF ~~ THEN REPLY #1772 /* ~Just wanted to warm myself by the fire, thanks. If I need anything, I'll let you know.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Kuldahar_Murder","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #1773 /* ~Back again? What'll it be this time?~ */
  IF ~~ THEN REPLY #1769 /* ~I'm looking for a meal, if the kitchen's still open.~ */ GOTO 10
  IF ~  Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN REPLY #1770 /* ~I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar.~ */ GOTO 11
  IF ~~ THEN REPLY #1707 /* ~I'm looking for a room for the night.~ */ GOTO 4
  IF ~~ THEN REPLY #1772 /* ~Just wanted to warm myself by the fire, thanks. If I need anything, I'll let you know.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2 3.2 10.1 12.2 13.1
  SAY #1779 /* ~Well, you're in and out of luck. We don't have any rooms, but that pug-nosed knee-high at the Evening Shade, Aldwin, has some rooms for let, if you're interested. Better hope you have enough coin, though... I doubt a pile of gold would be enough for that copper-clenching mole.~ */
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #1780 /* ~I... take it you don't like halflings.~ */ GOTO 5
  IF ~  Race(LastTalkedToBy,HALFLING)
Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #1781 /* ~I don't care much for your tone... or your choice of words. Do you have some sort of problem with halflings?~ */ GOTO 5
  IF ~  Global("Aldwin_Eidan","GLOBAL",0)
~ THEN REPLY #1782 /* ~Hardly a recommendation. I take it you don't care for this halfling much.~ */ GOTO 5
  IF ~  Global("Aldwin_Eidan","GLOBAL",1)
~ THEN REPLY #1783 /* ~Oh, Aldwin and I came to an... arrangement. I think gold is the least of his worries.~ */ GOTO 9
  IF ~  GlobalGT("Aldwin_Eidan","GLOBAL",1)
~ THEN REPLY #18562 /* ~I had a talk with Aldwin, and I expect he'll be a little more fair to his customers... and this town... from now on.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #1784 /* ~It's nothing to do with him being half a man—if so, then most of Kuldahar would be guilty. It's his manner; that ill-mannered excuse for a gunny sack came into ownership of that inn recently, and it's a queer thing *how* he did, too.~ */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
Global("Aldwin_Story","GLOBAL",0)
~ THEN REPLY #1785 /* ~How so?~ */ DO ~SetGlobal("Aldwin_Story","GLOBAL",1)
~ GOTO 6
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Global("Aldwin_Story","GLOBAL",0)
~ THEN REPLY #1785 /* ~How so?~ */ DO ~SetGlobal("Aldwin_Story","GLOBAL",1)
~ GOTO 6
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
Global("Aldwin_Story","GLOBAL",1)
~ THEN REPLY #1785 /* ~How so?~ */ GOTO 6
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Global("Aldwin_Story","GLOBAL",1)
~ THEN REPLY #1785 /* ~How so?~ */ GOTO 6
  IF ~  Global("Aldwin_Eidan","GLOBAL",2)
~ THEN REPLY #1789 /* ~Aldwin and I have discussed this—the truth of the matter is that he came across the previous innkeeper dead in the inn, and then forged the claim. He has admitted his crime, and since Eidan has no relatives, I see no reason to punish Aldwin further.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2 5.3
  SAY #1790 /* ~Well, the previous innkeeper, Eidan, is one of the folks who've gone missing of late—thing is, he's one of the only ones that seems to *know* he was going missing, 'cause he left a claim on who to pass the inn onto in case he needed to be put to sleep with a shovel.~ */
  IF ~~ THEN REPLY #1791 /* ~Go on...~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #1792 /* ~Then, barely a day after he's gone, Aldwin shows up like a winter wolf out of the fresh-fallen snow, with the claim in his paws and sets up shop, pretty as you please.~ */
  IF ~~ THEN REPLY #1793 /* ~Well, Eidan could have just been looking ahead. People leave legacies and wills all the time.~ */ GOTO 8
  IF ~  Class(LastTalkedToBy,THIEF_ALL)
~ THEN REPLY #1794 /* ~Hmmmm. Sounds like he's pulling a swindle... er, not that I would know anything about swindles. Maybe I should poke around the Evening Shade a little, see what I can find. Can you tell me anything else?~ */ GOTO 8
  IF ~~ THEN REPLY #1795 /* ~Sounds like one man's misfortune is another's good fortune. What else do you know about it?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1 7.2
  SAY #1796 /* ~Well, I knew Eidan, and the fool was a right enough fellow, but he had the palsy so bad he couldn't even write his own name, much less a claim—and that's even if he *was* in the know about his letters, which he *wasn't*.~ */
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1797 /* ~I see. Interesting. Maybe I'll ask Aldwin about the claim he has. In the meantime, where would I find a meal around here?~ */ DO ~AddJournalEntry(2057,QUEST)
~ GOTO 10
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1797 /* ~I see. Interesting. Maybe I'll ask Aldwin about the claim he has. In the meantime, where would I find a meal around here?~ */ DO ~AddJournalEntry(2073,QUEST)
~ GOTO 10
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1798 /* ~That is strange. By the way, I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar. I was wondering if you could help me.~ */ DO ~AddJournalEntry(2057,QUEST)
~ GOTO 11
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1798 /* ~That is strange. By the way, I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar. I was wondering if you could help me.~ */ DO ~AddJournalEntry(2073,QUEST)
~ GOTO 10
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1799 /* ~Thanks, Amelia. You've been very helpful.~ */ DO ~AddJournalEntry(2057,QUEST)
~ EXIT
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #1799 /* ~Thanks, Amelia. You've been very helpful.~ */ DO ~AddJournalEntry(2073,QUEST)
~ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 4.3 4.4 5.4
  SAY #1800 /* ~Hmmmph. Well, we'll see. I don't trust him, I don't. He could have killed Eidan himself, he could've. That little runt better watch himself around here, or I'll use him as a welcome mat.~ */
  IF ~~ THEN REPLY #1801 /* ~I'm hungry, and a meal would suit me, if the kitchen's still open.~ */ GOTO 10
  IF ~  Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN REPLY #1802 /* ~I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar. I was wondering if you could help me.~ */ GOTO 11
  IF ~~ THEN REPLY #1803 /* ~Very... well, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.0 0.1 2.0 3.0 8.0 8.1 8.3 8.5 9.0 12.1 13.0
  SAY #1804 /* ~If it's a meal you're after, tell that filthy goateed wine-spider squatting behind the bar to stop drinking the stock and fire up the oven. But you'd best shout—he's too deep in his cups to hear you if you talk civilized-like.~ */
  IF ~  Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
~ THEN REPLY #1805 /* ~I may do that—say, I'm part of an expedition—from Easthaven, looking for troubles in Kuldahar. I was wondering if you could help me.~ */ DO ~SetGlobal("Amelia_Whitcomb","GLOBAL",1)
~ GOTO 11
  IF ~~ THEN REPLY #1806 /* ~I... see. Do you know where I could find a room for the night?~ */ DO ~SetGlobal("Amelia_Whitcomb","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #1807 /* ~Very well, then. I will go speak to the barkeep.~ */ DO ~SetGlobal("Amelia_Whitcomb","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 2.1 3.1 8.2 9.1 10.0
  SAY #1808 /* ~Oh, that so? Well, we should all be blessed, then, our bone-carving neighbors trudging through the drifts to make sure we're all right. What's Easthaven worried about us for?~ */
  IF ~~ THEN REPLY #1809 /* ~We heard of strange events in the region—goblins, orcs, and other humanoids seem to be gathering in Easthaven... and Kuldahar. Do you have any idea why?~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #1810 /* ~No, no, I don't—I mean, we've had our share of raiders before, but this year's been worse than any other I can recall.~ */
  IF ~~ THEN REPLY #1785 /* ~How so?~ */ GOTO 13
  IF ~~ THEN REPLY #1812 /* ~Never mind. I'm more in the mood for a meal than talking at the moment.~ */ GOTO 10
  IF ~~ THEN REPLY #1813 /* ~Do you know where I can find a room for the night?~ */ GOTO 4
  IF ~~ THEN REPLY #1814 /* ~I see. Thanks for the information. I'll let you know if I need anything more.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #1815 /* ~Well, I've heard tell of raiders—goblins and the like—*never* seen in the Pass before. Folks, travelers, have gone missing, and no one knows where. Lots of strange goings-on, got a lot of folks worried. You might want to speak to Arundel—if his beard's any sign, he's got a lot of knowing to his years. You can find him at the base of the great tree—his is the two-storied house to the south and west.~ */
  IF ~~ THEN REPLY #1816 /* ~I see. Is there any place I could get a meal?~ */ GOTO 10
  IF ~~ THEN REPLY #1817 /* ~Do you know where I can find a room for the night?~ */ GOTO 4
  IF ~~ THEN REPLY #1818 /* ~I'll go look for him, then. Thanks.~ */ EXIT
END

IF ~  Global("Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #2952 /* ~You! You filthy butcher! You're no better than the raiders in the pass! Get out of this inn, or else I'll...~ */
  IF ~~ THEN REPLY #2953 /* ~You'll do *nothing* except mind your tongue, shrew. Fetch me a drink, or else it'll be your blood on my hands.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #2954 /* ~Very well. I'll leave... for now.~ */ EXIT
END
