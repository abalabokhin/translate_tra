// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAERDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAERDA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from: 24.0 110.0
  SAY #24193 /* ~"In a blaze of trumpets, with wicked blades held high, thus came ye fates of chaos to let this sparrow fly!"~ */
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #24194 /* ~Slice your tongue on your own sharp words, poet. We're doing someone a favor, nothing more.~ */ GOTO 1
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #24196 /* ~And fly you shall, my friend. Raelis Shai has seen to it.~ */ GOTO 8
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #24195 /* ~I risk my neck for a favor, save you from some kind of enchanted slavery... and the first thing you think of is bad poetry?!~ */ GOTO 107
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #34502 /* ~The wizard is dead, and you are free... whoever you are.~ */ GOTO 26
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #34503 /* ~Pretty words, and you're free to fly, if you wish. I would rather that you were my friend, all things considered.~ */ GOTO 34
  IF ~OR(3)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)
!Global("RaelisJob","GLOBAL",1)~ THEN REPLY #24197 /* ~A little eager to escape, aren't you? I had actually been thinking that I might just leave you here to rot...~ */ GOTO 24
  IF ~IsValidForPartyDialog("Aerie")
Global("QuayleJob","GLOBAL",1)
Global("RaelisJob","GLOBAL",1)~ THEN EXTERN ~AERIEJ~ 218
END

IF ~~ THEN BEGIN 1 // from: 0.0 25.5 25.6 107.0
  SAY #24198 /* ~Haha! I like you, whoever you are. Now what is this favor you speak of, and for whom do you perform it?~ */
  IF ~~ THEN REPLY #24199 /* ~I don't believe that's any of your business... Now get out of here; our job is done.~ */ GOTO 111
  IF ~~ THEN REPLY #24200 /* ~Let's just say that your friend, Raelis Shai, is very convincing.~ */ GOTO 112
  IF ~~ THEN REPLY #24201 /* ~Your friend, Raelis Shai, was worried about you and asked for our assistance.~ */ GOTO 8
  IF ~~ THEN REPLY #24202 /* ~Some secrets are for keeping, Haer'Dalis.~ */ GOTO 13
END

IF ~~ THEN BEGIN 2 // from: 111.0
  SAY #24203 /* ~It should be on Mekrath's altar... Should you retrieve it, I will be with my mistress at the playhouse under the Five Flagons, waiting anxiously for its return. May we meet again...~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 112.0
  SAY #24209 /* ~But enough of this repartee. If you be with Raelis, then we have work to do. Will you let me join with you that we might each travel in good company?~ */
  IF ~~ THEN REPLY #24204 /* ~A bard to sing my praises? My dear Haer'Dalis, how could I refuse?~ */ GOTO 113
  IF ~~ THEN REPLY #24212 /* ~There is always room for the talents of a fine companion.~ */ GOTO 115
  IF ~~ THEN REPLY #24213 /* ~And tear you from your troupe, Haer'Dalis? The critics would drag me through the coals for stealing such a fine talent.~ */ GOTO 116
  IF ~~ THEN REPLY #24214 /* ~Don't push it. As I said, I'm here to do a job, nothing more.~ */ GOTO 117
END

IF ~~ THEN BEGIN 4 // from: 114.0
  SAY #24215 /* ~Come now, there is a very special gem hidden in the altar of this wizard's lair. Mekrath took it from me, and I must have it back.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 115.0
  SAY #24225 /* ~Now... in the altar of this wizard's lair is a very important gem. Our dear friend Mekrath took it from me, and I must have it back. Come, let us look for it and return to Raelis as soon as possible.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 116.0
  SAY #24226 /* ~I ask of you one favor, though. Mekrath took a gem from me and hid it in the altar in this lair. Please, I would offer the world if you only return it to me at the theater... Much depends on it.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 117.0
  SAY #24234 /* ~I must return to Raelis, but please... find that gem and bring it to me there. Both she and I shall be greatly in your debt. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.1 1.2 25.4
  SAY #24238 /* ~You are with Raelis? Well, well, well... my hide might yet be saved. Come, let me join with you and we shall be done with the foul humors of this place. ~ */
  IF ~~ THEN REPLY #24239 /* ~You may join me if you wish, but you'll need more than poetry to survive. I'll not be responsible for an actor's foolish death.~ */ GOTO 118
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #24241 /* ~If you care to join, then join, but I'm not here to babysit Raelis's whelps.~ */ GOTO 120
  IF ~~ THEN REPLY #24242 /* ~I was hired to rescue you, and I doubt Raelis would be pleased to find I'd stolen you into my own fold.~ */ GOTO 121
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #24391 /* ~If you care to join, then join, but I'm not here to babysit Raelis's whelps.~ */ GOTO 122
END

IF ~~ THEN BEGIN 9 // from: 119.0
  SAY #24390 /* ~Now, there be a vital gem nestled within the stench of this place... in an altar, I believe. Mekrath took it from me, and I must have it back. Come, let us retrieve it before we venture further.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 120.0
  SAY #24392 /* ~Mekrath has stolen an important gem from my keeping and locked it away within an altar in this lair. Find it and I shall stand guard over ye mewling babes 'til we return to Raelis. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 121.0
  SAY #24404 /* ~But within this wizard's lair is an altar containing a most necessary gem that dear Mekrath stole from me. Find it and bring it to me at Raelis's side, where we may discuss your foolish contract further.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 123.0
  SAY #24428 /* ~But know this: Before he jailed me here, Mekrath stole a most important gem from me and placed it in an altar here. Against my instincts, I must entrust its care to you. Find it and deliver it to me at Raelis's side. She will reward you greatly... Now take care, dark hound, for we will meet again.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 1.3
  SAY #24432 /* ~So they are, yet you know my name... Forgive me, but you have piqued my interest. As payment for my freedom, would you allow me to serve your mysterious cabal?~ */
  IF ~~ THEN REPLY #24435 /* ~We need comrades, not servants, Haer'Dalis. What skills do you bring with you?~ */ GOTO 124
  IF ~~ THEN REPLY #24437 /* ~You may join with us if it is your wish.~ */ GOTO 159
  IF ~~ THEN REPLY #24438 /* ~Serve from a distance, then, for you are not one of us.~ */ GOTO 160
  IF ~~ THEN REPLY #24439 /* ~Forgive me. My orders were to rescue you, nothing more. Perhaps if we meet again under different circumstances...~ */ GOTO 161
END

IF ~~ THEN BEGIN 14 // from: 125.0
  SAY #24440 /* ~Above all, I am a tiefling: I am a half-elf, and while my father was of the fair folk, my mother was no human. Will that be enough?~ */
  IF ~~ THEN REPLY #24447 /* ~It'll do... Welcome to the group, Haer'Dalis.~ */ GOTO 126
  IF ~~ THEN REPLY #24448 /* ~If your mother was no human, what was she?~ */ GOTO 16
  IF ~~ THEN REPLY #24449 /* ~The Doomguard... What's that?~ */ GOTO 128
  IF ~~ THEN REPLY #24450 /* ~More than enough, Haer'Dalis, more than enough. My apologies for doubting you.~ */ GOTO 134
  IF ~~ THEN REPLY #24451 /* ~No, it won't. I have just rescued you from bondage, and I am not so quick to trust... Go, my job here is done.~ */ GOTO 135
END

IF ~~ THEN BEGIN 15 // from: 126.0
  SAY #24452 /* ~It is mine, and I was on my way to deliver it to Raelis Shai of the Sigil theater troupe when he captured me. Come, let us find it that Ms. Shai may reward us both for its safe delivery.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #24453 /* ~I don't believe that that's any of your business, hound. Now may I join you, or is this meeting over?~ */
  IF ~~ THEN REPLY #24454 /* ~All right, all right. You can travel with us... but watch your back.~ */ GOTO 17
  IF ~~ THEN REPLY #24455 /* ~You're right: This meeting's over. ~ */ GOTO 127
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #24456 /* ~Of that, you have my word... Come, my late but unmourned captor has hidden a gem in an altar here. It is imperative that I return it to Raelis Shai of the Sigil theater troupe and soon. You have my assurance that her reward shall be generous.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4662 /* ~Free Haer'Dalis from imprisonment by Mekrath

Raelis's actor, Haer'Dalis, has joined my group and bade me to find his gem within Mekrath's house. I must return it, and him, to the playhouse under the Five Flagons.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 127.0
  SAY #24458 /* ~A word to the wise, however: It is best you come to her with gifts. I had a gem that would have served the purpose nicely, but the late Mekrath saw fit to steal it from my hands. It is in an altar in this place... I strongly recommend you take it with you. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4661 /* ~Free Haer'Dalis from imprisonment by Mekrath

I freed Raelis's actor, Haer'Dalis, from his entrancement, and he has returned to the playhouse on his own. I must now find his gem and bring it to Raelis, and she will reward me for it.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 129.0
  SAY #24461 /* ~Now I like you, berk, and I have extended my hand in friendship. Will you extend yours in turn?~ */
  IF ~~ THEN REPLY #24468 /* ~Very well, Haer'Dalis. Friendship... Welcome aboard.~ */ GOTO 130
  IF ~~ THEN REPLY #24471 /* ~No, I don't believe I will. Something about you scares me, and I suspect it always shall...~ */ GOTO 132
END

IF ~~ THEN BEGIN 20 // from: 131.0
  SAY #24473 /* ~I believe the jewel lies within an altar here... If we can find the jewel and complete the delivery, then I shall place myself at your every command.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 133.0
  SAY #24476 /* ~If you find it, I ask that you deliver it to the playhouse of the Sigil theater troupe where I will be waiting. I will see to it that my mistress rewards you greatly. Now fare thee well, my hounds of rescue, for time is short.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 134.0
  SAY #24487 /* ~If we can find it, a certain Raelis Shai of the Sigil theater troupe shall reward us greatly for its return. Come, let us search for it and be done with these wretched airs.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 136.0
  SAY #24491 /* ~Should you find it, I ask that you deliver it to me at the playhouse of the Sigil theater troupe. I will see to it that my mistress rewards you greatly.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 0.5
  SAY #24505 /* ~Oh... Blast it, you people have no sense of proper dramatics! Come on, let's try that one more time.~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 25 // from: 108.0
  SAY #24510 /* ~So I'm to be your prize, am I? A mockingbird to sing your petty praises?~ */
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #24512 /* ~If you want to go, go. I'll not hold you to this deal.~ */ GOTO 26
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #24513 /* ~Don't flatter yourself. You're a slave, a whipping boy. Nothing more.~ */ GOTO 30
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #24514 /* ~My prize? I don't own anyone. I would rather you were my friend.~ */ GOTO 34
  IF ~Global("RaelisJob","GLOBAL",0)
~ THEN REPLY #24515 /* ~Mekrath has given you to me fairly... your only other choice would have been to remain a mindless slave.~ */ GOTO 67
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #6185 /* ~Actually, I was hired to win you back from the wizard by Raelis Shai.~ */ GOTO 8
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #6186 /* ~I've released you as a favor only, actor... I don't need my praises sung, I can assure you.~ */ GOTO 1
  IF ~Global("RaelisJob","GLOBAL",1)
OR(2)
!IsValidForPartyDialog("Aerie")
!Global("QuayleJob","GLOBAL",1)~ THEN REPLY #30842 /* ~Keep up the sarcasm, actor, and I'll be sorely tempted to forget my favor and return you to the wizard as faulty goods.~ */ GOTO 1
  IF ~IsValidForPartyDialog("Aerie")
Global("QuayleJob","GLOBAL",1)
Global("RaelisJob","GLOBAL",1)~ THEN EXTERN ~AERIEJ~ 218
END

IF ~~ THEN BEGIN 26 // from: 0.3 25.0
  SAY #24517 /* ~What are my choices?~ */
  IF ~~ THEN REPLY #24518 /* ~That's for you to figure out. You've got your freedom; now go.~ */ GOTO 137
  IF ~~ THEN REPLY #24519 /* ~If you wish to join with me, you may do so, but only as a free man. If you wish to go, then go. If you need help, I'll gladly assist you.~ */ GOTO 138
  IF ~~ THEN REPLY #24520 /* ~Things are rarely a question of choice in this world. More often they are questions of destiny.~ */ GOTO 140
END

IF ~~ THEN BEGIN 27 // from: 137.0
  SAY #24530 /* ~I have a hazy recollection of it being in an altar here... but should you ever find it, I know an actress of the Sigil theater troupe, Raelis Shai, who would pay a fine reward to any who might bring it to her. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 28 // from: 139.0
  SAY #24534 /* ~I must find it again so it may be returned to its rightful owner, Miss Raelis Shai of the Sigil theater troupe... Your help in this would mean a million worlds to me.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 141.0
  SAY #24535 /* ~Your friend Mekrath stole from me a certain gem that I must have back. If you can find it in this place... in an altar, if I remember right... please bring it to me at the playhouse. You will not go unrewarded. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 25.1
  SAY #24536 /* ~But I am a bird, a nightingale, a wren! I am a dark, scorched hound of chaos come to see this world again.~ */
  IF ~~ THEN REPLY #24537 /* ~You're bloody nuts is what you are.~ */ GOTO 142
  IF ~~ THEN REPLY #24538 /* ~Quit your noise unless it brings with it something of value. You are my slave, and as such shall you travel with me.~ */ GOTO 144
  IF ~~ THEN REPLY #24539 /* ~All right, all right! You're a little birdie or a puppy dog or whatever it is you want, just don't talk incessantly about it.~ */ GOTO 145
END

IF ~~ THEN BEGIN 31 // from: 143.0
  SAY #24540 /* ~The gem is in an altar here... so let's return it and reap a good reward. So put aside your illusions of grandeur for a while and help me find the blasted thing before Mekrath comes back. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 32 // from: 144.0
  SAY #24548 /* ~...until yon mage cast me into bondage, of course. Miss Shai will reward you greatly for the jewel, of that I have no doubt. So come, I believe it lies in an altar here... let us find it 'ere the wizard returns.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 33 // from: 145.0
  SAY #24550 /* ~ 'Twas mine before my capture, and I was delivering it to Raelis Shai, the mistress of the Sigil theater troupe. I do not doubt that she would still reward us greatly for its delivery. Come, let us find it and be gone from here before the wizard fool returns.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 0.4 25.2
  SAY #24555 /* ~Oh, a rose by any other name... My dear and rescuing raven, you don't even know me. What if I turned out to be quite unfriendly and not at all a nice person to be spending time with?~ */
  IF ~~ THEN REPLY #24556 /* ~Then I'd put you at the front of the group and let the trolls have at you.~ */ GOTO 35
  IF ~~ THEN REPLY #24558 /* ~You seem harmless enough.~ */ GOTO 41
  IF ~~ THEN REPLY #24559 /* ~Oh, it's quite simple, really. I'd kill you or abandon you in the depths of some dungeon somewhere.~ */ GOTO 62
  IF ~~ THEN REPLY #24560 /* ~Point taken. Tell me about yourself, then.~ */ GOTO 124
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #24557 /* ~And if I skewered them all upon my blades?~ */
  IF ~~ THEN REPLY #24561 /* ~All right, then... just join with me and we'll figure it out as we go along.~ */ GOTO 146
  IF ~~ THEN REPLY #24562 /* ~Blades?~ */ GOTO 147
  IF ~~ THEN REPLY #24563 /* ~I don't have time for this... if you really want to go, then go. I don't need a companion who babbles so much.~ */ GOTO 151
END

IF ~~ THEN BEGIN 36 // from: 146.0
  SAY #24567 /* ~It is in an altar here, and we must bring it to Raelis Shai, mistress of the Sigil theater troupe. I assure you, she shall be more than pleased to see it. Come, let us find it before more unpleasantness occurs.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 37 // from: 147.0
  SAY #24569 /* ~I wield two blades, Decay and Destiny, and in my hands, the two are as one. Care ye for a poet and a warrior-bard?~ */
  IF ~~ THEN REPLY #24573 /* ~Haer'Dalis, there is always room for one such as you within my company.~ */ GOTO 148
  IF ~~ THEN REPLY #24574 /* ~I have no need of one with such a dark disposition. Go, then, and if we meet again, let it be by chance.~ */ GOTO 149
END

IF ~~ THEN BEGIN 38 // from: 148.0
  SAY #24577 /* ~In an altar here, if I remember right. Once this gem was mine, you see, and it must be mine once more that I might deliver it to Raelis Shai of the Sigil theater troupe, for she has need of it. Come, let us search this place and then make this long-delayed delivery.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 150.0
  SAY #24595 /* ~If you could only find it and bring it to my quarters at the playhouse beneath the Five Flagons Inn, I promise you Miss Shai would be most grateful. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 152.0
  SAY #24603 /* ~You may not like my words, but you shall no doubt appreciate the gifts my mistress has prepared for its return. Take care and good speed, for I hope we meet again.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 41 // from: 34.1
  SAY #24609 /* ~Funny, that: I'm an actor.~ */
  IF ~~ THEN REPLY #24614 /* ~Then why are you here? Did Mekrath not like the show?~ */ GOTO 153
  IF ~~ THEN REPLY #24617 /* ~Well, maybe you're not very good...~ */ GOTO 46
  IF ~~ THEN REPLY #24618 /* ~An actor? Would I have seen any of your work?~ */ GOTO 163
END

IF ~~ THEN BEGIN 42 // from: 154.0
  SAY #24619 /* ~Would you mind if we recovered it from an altar here? She would be pleased to meet you, I am sure, and would take even more kindly to you if we could only find that jewel.~ */
  IF ~~ THEN REPLY #24621 /* ~I would like that, Haer'Dalis.~ */ GOTO 43
  IF ~~ THEN REPLY #24624 /* ~Return to your playhouse, Haer'Dalis. I shall look for this jewel you speak of and bring it to you there.~ */ GOTO 45
  IF ~~ THEN REPLY #34504 /* ~I have no intention of searching through this place, Haer'Dalis. Begone, if that is your wish.~ */ GOTO 44
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #24622 /* ~Come then, let us tear this wretched place asunder in our search.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.2
  SAY #24625 /* ~Then I shall wipe you clean from the slate that is my memory. I was not freed from this foul place: I escaped. If you change your mind, however, you know where I can be found.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 45 // from: 42.1
  SAY #24626 /* ~I can naught but trust you, my dark hound of rescue... Return to the playhouse soon that we might speak under less urgent circumstances.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 46 // from: 41.1
  SAY #24627 /* ~Yes, and maybe the trees turn gold in spring. Look, I shall join you if you wish, but if not, I have more pressing engagements to attend to. What have you to say?~ */
  IF ~~ THEN REPLY #24628 /* ~I meant nothing by it. Join me, if you like.~ */ GOTO 155
  IF ~~ THEN REPLY #24629 /* ~Well, if you have more pressing engagements, then leave me here by all means. I'll be just fine here, I assure you.~ */ GOTO 156
  IF ~~ THEN REPLY #24630 /* ~I like your wit. Go, take care of whatever engagements you may have. There shall always be room for you at my side.~ */ GOTO 158
END

IF ~~ THEN BEGIN 47 // from: 155.0
  SAY #24631 /* ~Raelis Shai, mistress of the Sigil theater troupe beneath the Five Flagons Inn, would be more than pleased to have it in her possession. Come, let us retrieve it and make haste unto the playhouse.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 48 // from: 157.0
  SAY #24632 /* ~I believe the gem to be in an altar here... if you could retrieve it and return it to me at the playhouse, Mistress Shai would be most pleased. It would be advisable that you hurry too, as Mekrath will no doubt be returning shortly. Now I must go.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 49 // from: 158.0
  SAY #24634 /* ~Before my capture at Mekrath's hands, I carried with me a certain gem. I believe it to be in an altar here... Deliver it to me at the playhouse below the Five Flagons, and Miss Shai will be more than grateful.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 50 // from: 159.0
  SAY #24722 /* ~Mekrath stole it from me and has hidden it in an altar within this place. Come, let us rescue it from its unjust confinement and reap our reward at the playhouse. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 51 // from: 160.0
  SAY #24723 /* ~I believe it to be in an altar here... return it to me at the playhouse of the Sigil theater troupe. I assure you that my mistress, Raelis Shai, would be more than grateful. With your leave, my hounds of chaos, I must make my exit. I pray we meet again.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 52 // from: 162.0
  SAY #24736 /* ~But now it lies in an altar in this wretched place, if my memory serves, and I have neither the time nor strength to retrieve it. If you could do so in my stead and bring it to me at the playhouse, perhaps our winding paths will finally converge.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #0 /* ~<NO TEXT>~ */
  IF ~~ THEN REPLY #1 /* ~No, I'm sorry, none of them sound familiar.~ */ GOTO 164
  IF ~~ THEN REPLY #2 /* ~You played Elminster?~ */ GOTO 166
  IF ~~ THEN REPLY #3 /* ~Uh, the yugoloth, was it? Yeah, you stole the show with that one, if I recall.~ */ GOTO 172
END

IF ~~ THEN BEGIN 54 // from: 165.0
  SAY #4 /* ~And, who knows, we were rehearsing for Picoccio's "Three Days in the Ether." Perhaps we can give you a dress matinee.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 55 // from: 166.0
  SAY #5 /* ~Oh, my dark ravens, let us stop our squawking. I shall remove this foul demeanor like a mask because, if you will still have me, I think I would quite enjoy the company of your troupe. ~ */
  IF ~~ THEN REPLY #6 /* ~Then join us by all means. You are welcome here.~ */ GOTO 167
  IF ~~ THEN REPLY #7 /* ~Perhaps another time, Haer'Dalis. Your world seems rather strange to me... I'll have to think it over.~ */ GOTO 168
  IF ~~ THEN REPLY #8 /* ~Forget it. It's time I left here, and I suspect you should as well.~ */ GOTO 170
END

IF ~~ THEN BEGIN 56 // from: 167.0
  SAY #9 /* ~If we can find it and return it to the playhouse, the reward offered by our Stagemistress, Raelis Shai, shall be yours. Come, then, let us search for it: Free money does not come often in the arts.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 57 // from: 169.0
  SAY #10 /* ~So hopeful we shall meet again before too many days have passed. But enough talk—it is time this raven flies. ~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 58 // from: 171.0
  SAY #11 /* ~Your reward will be great and the fates, my blackbird of chaos, shall smile. But enough of artful prophecy: I must fly to my troupe, for no doubt they have missed my presence.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 59 // from: 172.0
  SAY #12 /* ~Come, let me join you. Like all actors, I am an extrovert and even more so since my late confinement. There be little sense in rotting alone.~ */
  IF ~~ THEN REPLY #13 /* ~Well, I have no intention of rotting together either, so you can take your one-man show elsewhere, I'm afraid.~ */ GOTO 173
  IF ~~ THEN REPLY #14 /* ~There be little sense in anything, these days. Come, then, let us leave this place of madness behind.~ */ GOTO 175
END

IF ~~ THEN BEGIN 60 // from: 174.0
  SAY #15 /* ~If so, I will see to it that my mistress, Raelis Shai, rewards you generously. Then, at least, we might pick up our acquaintance under kinder circumstances.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 61 // from: 175.0
  SAY #16 /* ~If we can retrieve it, Raelis Shai, my mistress at the Sigil playhouse, shall offer a fine reward for its safe delivery into her keeping. Let us hurry then, my raven.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 62 // from: 34.2
  SAY #17 /* ~What you lack in poetry, you admittedly compensate for in logic... However, I do believe such terms of service shall suit me nicely. I am good with the sword, if you have a couple of spare ones handy...~ */
  IF ~~ THEN REPLY #18 /* ~I've told you that I don't care a whit for your safety and you still want to join me?~ */ GOTO 176
  IF ~~ THEN REPLY #19 /* ~You're good with a blade? How good?~ */ GOTO 124
  IF ~~ THEN REPLY #20 /* ~It's a shame your sword arm is attached to your tongue... I'd take one but not the other. ~ */ GOTO 180
  IF ~~ THEN REPLY #21 /* ~Very well, we'll find you some swords. Welcome to the team, poet.~ */ GOTO 167
END

IF ~~ THEN BEGIN 63 // from: 177.0
  SAY #22 /* ~You have your logic and I have mine, my hounds of rescue... and they are not so different. So... may I join you, then?~ */
  IF ~~ THEN REPLY #23 /* ~Join, join, by all means join, for if we talk any longer, I fear my brain shall cramp.~ */ GOTO 178
  IF ~~ THEN REPLY #24 /* ~I want no part of your word games. Leave me here to sort out my senses. ~ */ GOTO 179
END

IF ~~ THEN BEGIN 64 // from: 178.0
  SAY #25 /* ~I believe it to be in an altar here... if we retrieve it, she will reward us greatly for its return. Come, let us search this place before Mekrath's return.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 65 // from: 179.0
  SAY #26 /* ~If you could only deliver it to me at the playhouse of the Sigil theater troupe, my mistress will reward you greatly for your efforts. So with apologies, my ravens of rhetoric, I must make my exit.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 66 // from: 181.0
  SAY #27 /* ~If you can bring it to me at the playhouse of the Sigil theater troupe, perhaps all can be forgotten... The reward is yours to ponder.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 67 // from: 25.3
  SAY #28 /* ~You can put your petty slave-and-master game away then, for I have played it against far better opponents than yourself.~ */
  IF ~~ THEN REPLY #29 /* ~You should be a little more careful when addressing your master.~ */ GOTO 182
  IF ~~ THEN REPLY #31 /* ~If there's an opponent better than myself, I'd like to know his name.~ */ GOTO 187
  IF ~~ THEN REPLY #32 /* ~All right, all right, the game is up, but I'll still have you join me.~ */ GOTO 175
  IF ~~ THEN REPLY #33 /* ~Forget it, then. Begone from here and take your bravado with you.~ */ GOTO 137
END

IF ~~ THEN BEGIN 68 // from: 182.0
  SAY #34 /* ~If you want to work together, aye, I'll work with you, but otherwise, begone...~ */
  IF ~~ THEN REPLY #35 /* ~What "greater beings" are you talking about?~ */ GOTO 183
  IF ~~ THEN REPLY #36 /* ~Then work with me, but watch your back... I'll not have your sense of petty bravado bring about my ruin.~ */ GOTO 145
  IF ~~ THEN REPLY #37 /* ~Fine then, go. You have no sense of what you're missing, though.~ */ GOTO 185
  IF ~~ THEN REPLY #38 /* ~Come, then. This "ant" has little desire to make an argument of this.~ */ GOTO 144
END

IF ~~ THEN BEGIN 69 // from: 183.0
  SAY #39 /* ~Aye, for you, I do not doubt that life is easy... but it is easy by your ignorance, not your power... So, ant: Take me now or leave me here. It's all the same to me.~ */
  IF ~~ THEN REPLY #40 /* ~Come with me, then. I have little time for all this chatter.~ */ GOTO 144
  IF ~~ THEN REPLY #41 /* ~All right, Haer'Dalis. Join me in whichever fashion you see fit, but, slave or free, we travel together nonetheless.~ */ GOTO 145
  IF ~~ THEN REPLY #42 /* ~Then rot here and have your freedom. I can see now why Mekrath was so willing to part with your company.~ */ GOTO 184
END

IF ~~ THEN BEGIN 70 // from: 184.0
  SAY #43 /* ~I will see to it that my mistress provides you with a greater reward than you deserve. Until then, dear ant, I pray beware the elephant...~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 71 // from: 186.0
  SAY #44 /* ~The fool Mekrath stole from me a most important gem... and if memory serves, it is in an altar here. My mistress and I shall be far more pleasant if you bore it to us in your hands.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 72 // from: 188.0
  SAY #45 /* ~Wherever you may take me, friend, and whoever you may be, you will never be his equal or play the game as well as he.~ */
  IF ~~ THEN REPLY #48 /* ~Perhaps I have been harsh in my treatment of you, then. Join with me, if you will, but as a comrade.~ */ GOTO 134
  IF ~~ THEN REPLY #49 /* ~A well-rehearsed lie sung by an actor. Come, slave... I've no patience for all this foolishness.~ */ GOTO 144
  IF ~~ THEN REPLY #50 /* ~Fine, fine. I suppose it's best just to have nothing to do with you at all. Begone from my sight.~ */ GOTO 173
END

IF ~~ THEN BEGIN 73 // from:
  SAY #51 /* ~Aye, but when the guards be gone, we birds and bards have certain means at our disposal. So, unless you care to stay here for the rest of all eternity, I'm afraid you cannot hold me to this place.~ */
  IF ~~ THEN REPLY #52 /* ~If escaping is so easy, why did you not escape from Mekrath?~ */ GOTO 74
  IF ~~ THEN REPLY #53 /* ~Very well then, go. I'll have nothing more to do with you.~ */ GOTO 194
  IF ~~ THEN REPLY #54 /* ~I might not be able to keep you here, but I can certainly take you with me.~ */ GOTO 79
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #55 /* ~Ha, I remained his captive at my own discretion. He has a gem of mine hidden about this place, and I was observing him to see if he might give some clue to its existence. Would you care to search for it with me?~ */
  IF ~~ THEN REPLY #56 /* ~A gem? Why, certainly, let us join together and hunt its riches down.~ */ GOTO 189
  IF ~~ THEN REPLY #57 /* ~You mean to tell me you were mentally enslaved by choice? You can't possibly think I'm that stupid.~ */ GOTO 190
  IF ~~ THEN REPLY #58 /* ~I don't need your help to find a gem, but I do thank you for alerting me to its presence.~ */ GOTO 192
END

IF ~~ THEN BEGIN 75 // from: 189.0
  SAY #59 /* ~Come, my hounds of rescue, let us find it before the wizard-fool returns.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",1)
JoinParty()
~ UNSOLVED_JOURNAL #4680 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis... an actor magically enslaved to the wizard Mekrath... who has joined my group and bade me to find a gem of his still in Mekrath's house. Once it is located, I should seek out Raelis Shai at his playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 76 // from: 191.0
  SAY #61 /* ~The rest, I fear, is in your hands and out of mine. So farewell, good luck, and godspeed, my friend. Mekrath will no doubt be returning shortly.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 77 // from: 193.0
  SAY #62 /* ~Now, please, I must go meet with her and let her know that I am safe. I trust, my greedy ravens, that destiny shall bring us together in good time.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 78 // from: 195.0
  SAY #63 /* ~You have my promise that she will reward you accordingly. Until then, my hounds of chaos, do take care.~ */
  IF ~~ THEN DO ~SetGlobal("HaerDalisMove","GLOBAL",1)
EscapeAreaMove("AR0510",1430,311,10)
~ UNSOLVED_JOURNAL #4679 /* ~Retrieve Haer'Dalis's gem.

I have freed a man named Haer'Dalis, who was bound magically as a slave to the wizard Mekrath. He bade me before he left to find a gem of his still in Mekrath's house. Once I have it, I am to bring it to one named Raelis at the playhouse beneath the Five Flagons Inn in the Bridge District for a reward.~ */ EXIT
END

IF ~~ THEN BEGIN 79 // from: 73.2
  SAY #64 /* ~Aye, that you could, but let us put this petty slave-and-master game away. I have played it against far better opponents than you.~ */
  IF ~~ THEN REPLY #65 /* ~You should be more careful when addressing your master...~ */ GOTO 182
  IF ~~ THEN REPLY #66 /* ~If there's an opponent better than me, I would like to know his name.~ */ GOTO 187
  IF ~~ THEN REPLY #67 /* ~All right, all right, the game is up, but I'll still have you join me.~ */ GOTO 175
  IF ~~ THEN REPLY #68 /* ~Fine, fine. I suppose it's better to have nothing to do with you at all. Begone, then.~ */ GOTO 137
END

IF WEIGHT #4 /* Triggers after states #: 103 109 108 106 even though they appear after this state */
~Global("HaerDalisMove","GLOBAL",1)
Global("RaelisHasGem","GLOBAL",0)
Global("PlanarPrison","GLOBAL",0)~ THEN BEGIN 80 // from:
  SAY #69 /* ~So! We meet in brighter times and better places, I see. Have you brought the gem?~ [HAERDA96] */
  IF ~~ THEN REPLY #70 /* ~No, I couldn't find it.~ */ GOTO 81
  IF ~~ THEN REPLY #71 /* ~I sold it and shan't get it back except at three times the price.~ */ GOTO 82
  IF ~~ THEN REPLY #72 /* ~What gem?~ */ GOTO 83
  IF ~~ THEN REPLY #73 /* ~Forget about the gem; I have come here to ask you to join me.~ */ GOTO 84
  IF ~PartyHasItem("MISC6X")~ THEN REPLY #74 /* ~Yeah, I brought it. How much is it worth to you?~ */ GOTO 85
  IF ~PartyHasItem("MISC6X")
~ THEN REPLY #75 /* ~Here it is, my friend. Safely delivered from my keeping to yours.~ */ GOTO 86
END

IF ~~ THEN BEGIN 81 // from: 80.0
  SAY #76 /* ~I was sure it was in that altar! It must be somewhere in his lair! Damn him, it must be there, it must! Please, get out and do not interrupt us here until you have it in your hands. Things are tense for us right now. More than you realize.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from: 80.1
  SAY #77 /* ~Fool! You are lucky the price for your foolishness is only monetary... Some of us are not so lucky. Please, spend whatever you must. It will be more than covered in your reward. Now go, our time is growing ever shorter.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from: 80.2
  SAY #78 /* ~The gem that Mekrath took from me and hid within his altar! Please, it is imperative that the jewel makes it safely into our hands. Go, and don't return until you hold it in your hands.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 84 // from: 80.3
  SAY #79 /* ~That gem is my destiny, the destiny of my troupe, the destiny of this very stage on which we stand. Do not ask me to forget it, my ravens, for I shall not. Come back to me when you have it in your hands, and perhaps I'll be free to join you then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 85 // from: 80.4
  SAY #80 /* ~You have it? Good. I would give you my very soul in gratitude for its return, but the negotiations are between you and Miss Raelis. I suggest you speak with her.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 86 // from: 80.5
  SAY #81 /* ~No, no, I'll not touch it. It is better that you deliver it to Miss Raelis as she is better suited to its nature.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 199.0
  SAY #130 /* ~Few of you primes would sense its presence, but Mekrath did, and so it was that I fell into his keeping. Luckily, he had not rid himself of it before your timely rescue.~ */
  IF ~~ THEN REPLY #131 /* ~Primes and planar jewels and—and... What do you speak of, Haer'Dalis, for you have lost me?~ */ GOTO 200
  IF ~~ THEN REPLY #132 /* ~Why did you lie to me, Haer'Dalis?~ */ GOTO 209
  IF ~~ THEN REPLY #133 /* ~What is Raelis summoning?~ */ GOTO 94
END

IF ~~ THEN BEGIN 88 // from: 201.0
  SAY #134 /* ~As our name denotes, we come from the city of Sigil, which lies upon another plane of the multiverse or, more appropriately, upon a hub or node where many of the planes collide... Are you with me?~ */
  IF ~~ THEN REPLY #135 /* ~Positively entranced. Do continue.~ */ GOTO 202
  IF ~~ THEN REPLY #136 /* ~Not at all, but I don't expect that to change any time soon, so you might as well continue.~ */ GOTO 202
  IF ~~ THEN REPLY #137 /* ~If time is short, perhaps it would be best if you just cut to the quick of things and tell me how I can help.~ */ EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 89 // from: 202.0
  SAY #138 /* ~Well, all of this really goes back to a most unfortunate satirical play which we produced while in Sigil.~ */
  IF ~~ THEN REPLY #139 /* ~Ah, the unfathomable connection between theater and interplanar travel... I'm sorry, but you have lost me entirely.~ */ GOTO 203
  IF ~~ THEN REPLY #140 /* ~What was so unfortunate about it?~ */ GOTO 203
  IF ~~ THEN REPLY #141 /* ~All this explanation is getting nowhere with me. Perhaps it would be better if you just told me how I can help.~ */ EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 90 // from: 204.0
  SAY #142 /* ~ 'Twas only the Lady of Pain herself, mistress of all Sigil, who through her unplumbed whimsy sent us careening through a portal to emerge where we are now, in this place you know as Amn.~ */
  IF ~~ THEN REPLY #143 /* ~But the price upon your heads, is it not still there?~ */ GOTO 205
  IF ~~ THEN REPLY #144 /* ~I never realized acting was so dangerous.~ */ GOTO 205
  IF ~~ THEN REPLY #145 /* ~What a harrowing experience it must have been for all of you. Please, what can I do that might be helpful?~ */ EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 91 // from: 206.0
  SAY #146 /* ~Which brings us back to where this whole tale began, that is, to the planar stone you rescued from damned Mekrath's rubble.~ */
  IF ~~ THEN REPLY #147 /* ~How? I don't understand.~ */ GOTO 207
  IF ~~ THEN REPLY #148 /* ~Of course, the planar stone and whatever it is that Raelis is summoning.~ */ GOTO 207
  IF ~~ THEN REPLY #149 /* ~I helped you then and shall help you again if I am able. Just tell me how.~ */ EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 92 // from: 208.0
  SAY #150 /* ~Miss Raelis is playing the stone as we speak so that our company might slip through our hunter's grasp and find another stage. The play must go on, you know.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 93 // from: 210.0
  SAY #151 /* ~I'm just an actor on the run, nothing more. A single play has left me a wretched man, my ravens. A single, wrongheaded satire I didn't even write...~ */
  IF ~~ THEN REPLY #152 /* ~What play, Haer'Dalis, and how?~ */ GOTO 203
  IF ~~ THEN REPLY #153 /* ~Okay, okay, I need to know what's going on here. Who are you, where are you from, and what's going on here? Start at the beginning.~ */ GOTO 200
  IF ~~ THEN REPLY #154 /* ~I wash my hands of this... Miss Raelis, I'm leaving.~ */ EXTERN ~RAELIS~ 64
  IF ~~ THEN REPLY #155 /* ~All right, you lied to me, but you had your reasons. What can I do to help?~ */ EXTERN ~RAELIS~ 64
END

IF ~~ THEN BEGIN 94 // from: 87.2
  SAY #156 /* ~A young conduit.~ */
  IF ~~ THEN REPLY #157 /* ~A what?~ */ GOTO 207
END

IF ~~ THEN BEGIN 95 // from:
  SAY #162 /* ~Yes, Miss Raelis.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut62a")
~ EXIT
END

IF ~~ THEN BEGIN 96 // from:
  SAY #164 /* ~Yes, Miss Raelis.~ */
  IF ~~ THEN DO ~JoinParty()
StartCutSceneMode()
StartCutScene("Cut17a")
~ EXIT
END

IF ~~ THEN BEGIN 97 // from:
  SAY #178 /* ~Miss Raelis... I... I cannot come with you. Not this time.~ [HAERDA89] */
  IF ~~ THEN DO ~AddXPObject(Myself,44000)~ EXTERN ~RAELIS~ 18
END

IF ~~ THEN BEGIN 98 // from:
  SAY #180 /* ~I wish I could, Raelis, but I am just another moth come too close to your flame. To love you is to smother that flame in my own death. I shall not do it.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 19
END

IF ~~ THEN BEGIN 99 // from:
  SAY #191 /* ~I know, Miss Raelis. You'll have my heart forever, but I must do as I must. Perhaps <CHARNAME> will let me travel with <PRO_HIMHER> for a time, but the Prime beckons this sparrow regardless.~ */
  IF ~Class(Player1,BARD_ALL)~ THEN EXTERN ~RAELIS~ 59
  IF ~!Class(Player1,BARD_ALL)~ THEN EXTERN ~RAELIS~ 21
END

IF WEIGHT #5 /* Triggers after states #: 103 109 108 106 even though they appear after this state */
~Global("PlanarPrison","GLOBAL",1)
AreaCheck("AR0516")
~ THEN BEGIN 100 // from:
  SAY #200 /* ~My dear raven, valiant as always! You are poetry—you are song!~ [HAERDA97] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 196.0
  SAY #201 /* ~So go, the both of you: You in one direction, <CHARNAME>, and you, my Raelis, in the other. I think I will simply perch here in this cage and savor the tragedy awhile.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 60
END

IF ~~ THEN BEGIN 102 // from: 197.0
  SAY #202 /* ~So go, the both of you: You in one direction, <CHARNAME>, and you, my Raelis, in the other. I think I will simply perch here in this cage and savor the tragedy awhile.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 62
END

IF WEIGHT #3 /* Triggers after states #: 109 108 106 even though they appear after this state */
~Global("PlanarPrison","GLOBAL",2)
~ THEN BEGIN 103 // from:
  SAY #205 /* ~So, my raven... the Prime is a playground for us both. Shall we journey together to marvel at its glories?~ */
  IF ~~ THEN REPLY #206 /* ~I would be pleased to have you join me, Haer'Dalis.~ */ GOTO 104
  IF ~!Global("Playhouse","GLOBAL",1)~ THEN REPLY #207 /* ~I think we should go our own ways for now. Perhaps we shall meet again later.~ */ GOTO 105
  IF ~Global("Playhouse","GLOBAL",1)~ THEN REPLY #61296 /* ~I think we should go our own ways for now. Perhaps we shall meet again later.~ */ GOTO 221
  IF ~~ THEN REPLY #208 /* ~I've no need of you, bard. Begone and good riddance.~ */ GOTO 222
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #209 /* ~Wonderful! I have heard a little of your quest... you hold a power in your soul, my raven, that would fascinate any Doomguard.~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #61292 /* ~Haer'Dalis, I must tell you that my ultimate goal is to rescue an old friend who is hostage to the Cowled Wizards. It will be quite dangerous.~ */ GOTO 211
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #61293 /* ~Haer'Dalis, you should know that I intend to track down a very powerful mage by the name of Irenicus. There is considerable danger involved.~ */ GOTO 219
  IF ~~ THEN REPLY #61294 /* ~All right... let's go, Haer'Dalis.~ */ DO ~SetGlobalTimer("HaerDalisRomance","GLOBAL",1800)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 105 // from: 103.1
  SAY #210 /* ~So be it. I will linger with the primes here for a short while yet... Should you change your mind soon, my raven, you can find me in the tavern above.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
SetLeavePartyDialogFile()
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0509",405,330,14)~ EXIT
END

IF WEIGHT #0 ~  Dead("Mekrath")
Global("HaerDalisMove","GLOBAL",0)
Global("PlanarPrison","GLOBAL",0)
~ THEN BEGIN 106 // from:
  SAY #30444 /* ~Ahhh... my head spins with sullen fire and strange lurid notions instead of memories. But... what is this?~ [HAERDA02] */
  IF ~~ THEN DO ~SetGlobal("bd_rescued_haer","global",1)
SetGlobal("HaerDalisFree","GLOBAL",1)~ GOTO 110
END

IF ~~ THEN BEGIN 107 // from: 0.2
  SAY #24494 /* ~You wound me... 'twas a simple verse. You think, mayhap, that my brain has been addled too long by arcane spells? Oh, what tragedy!~ */
  IF ~~ THEN GOTO 1
END

IF WEIGHT #1 ~!Dead("Mekrath")
Global("HaerDalisFree","GLOBAL",1)
Global("HaerDalisMove","GLOBAL",0)
Global("PlanarPrison","GLOBAL",0)
~ THEN BEGIN 108 // from:
  SAY #30445 /* ~My... ah, my head clears, filled with stars and liquid fire... and I see before me the... new holders of my shackles? The wizard has released me, I see, only to pass my reins to another.~ [HAERDA01] */
  IF ~~ THEN DO ~SetGlobal("bd_rescued_haer","global",1)
~ GOTO 25
END

IF WEIGHT #2 ~Global("HaerDalisFree","GLOBAL",0)
Global("PlanarPrison","GLOBAL",0)
~ THEN BEGIN 109 // from:
  SAY #35168 /* ~(The man looks at you blankly for a moment and then speaks.)

I serve only Master Mekrath.~ [HAERDA95] */
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Aerie")~ THEN EXIT
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWINJ~ 133
  IF ~!IsValidForPartyDialog("Edwin")
IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 292
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Nalia")
IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 172
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Nalia")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 172
  IF ~Global("OHH_haer","GLOBAL",0)
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_haer","GLOBAL",1)~ EXTERN ~HEXXATJ~ 299
END

IF ~~ THEN BEGIN 110 // from: 106.0
  SAY #36543 /* ~My captor lies dead... I can feel it! ...and the sparrow spies his glorious saviors! Oh, what grand joy! Poetry o'erwhelms this sparrow's heart!~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 111 // from: 1.0
  SAY #36545 /* ~So be it, my dark hound of rescue. Your job is done but mine is not. I was here to recover a certain gem of my own, but yon corpse stole it from my keeping. ~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 112 // from: 1.1
  SAY #36549 /* ~Ha, so you know her well, then... Forgive the harsher tones with which she paints her present canvas, friend. As the old witch's tale goes, desperate times call for desperate measures...~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 113 // from: 3.0
  SAY #36551 /* ~"The proud ones fade from the world like leaves fallen from the tree of life; the blossoms of their eyes close and vanish like a dream of winds."~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #36553 /* ~So wrote Darius Noh, the greatest dramatist of the Quasi-Elemental Plane of Dust, and you would do well not to forget it...~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 115 // from: 3.1
  SAY #36555 /* ~I am a Planeswalker, berk, and a member of the Doomguard. I can hold my own...~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 116 // from: 3.2
  SAY #36556 /* ~Ha, the critics drag us through those coals daily, as it is. What doesn't kill you wears you down... Raelis must be worried about me, however, so I had best return.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 117 // from: 3.3
  SAY #36558 /* ~Very well. There be only one job left undone, then. Mekrath stole a certain gem from me and has hidden it in an altar here, I believe. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 118 // from: 8.0
  SAY #36563 /* ~All things rot and all things die, my dark birds. Entropy, chaos, decay... these are the gifts we are left with when we finally slip between the fingers of this world as surely as the sands of time.~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0
  SAY #36564 /* ~If it comes for this poet, rest easy, for I have brought it upon myself...~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 120 // from: 8.1
  SAY #36566 /* ~That's funny. Because I am... Now get me my swords from that chest over there, and let's get down to business:~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 121 // from: 8.2
  SAY #36568 /* ~Honor-bound and honor-branded, then, is it? Very well, lawyer, you have set me free, and for that I thank you.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 122 // from: 8.3
  SAY #36569 /* ~If they be anything like her, fool, you would not last a second!~ */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #36573 /* ~...sorry... You have drawn my ire. For whatever reasons, Raelis has chosen you above others, and I shall respect her judgment above my own...~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 124 // from: 13.0 34.3 62.1
  SAY #36575 /* ~Beneath this petty poet's skin, I am a planeswalker and a Doomguard, berk. I am the best swordsman of the Prime Material, second only to Drizzt himself.~ */
  IF ~~ THEN GOTO 125
END

IF ~~ THEN BEGIN 125 // from: 124.0
  SAY #36576 /* ~In Sigil, only one can best me, and she is my half-sister. I have survived the Outer Planes and a year of service in the retinue of a balor.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 126 // from: 14.0
  SAY #36581 /* ~And grateful I am to join it. Now let this be the first service I render to you: Before his timely demise, Mekrath sequestered a certain gem within an altar in this place...~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 127 // from: 16.1
  SAY #36582 /* ~It is, is it? Very well, then. I must return to my mistress, a certain Raelis Shai of the Sigil theater troupe. Should you wish to speak with me again, my chaos birds, you may find me at her side.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 128 // from: 14.2
  SAY #36585 /* ~Ah, you are not a denizen of the planes, then, are you...?~ */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 128.0
  SAY #36586 /* ~We are the guardians of decay, the saboteurs of meaning, the agents of destiny. And that destiny is that all things falter, all things fail. The multiverse is a snake that has caught its tail in its mouth... and begun to swallow. ~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 130 // from: 19.0
  SAY #36591 /* ~Friendship, then. You have freed me from one set of chains, but there is another task I must perform before that freedom is complete...~ */
  IF ~~ THEN GOTO 131
END

IF ~~ THEN BEGIN 131 // from: 130.0
  SAY #36592 /* ~I was to deliver an important gem to my mistress, Raelis Shai of the Sigil theater troupe, but the late Mekrath chose to "relieve" me of its possession. ~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 132 // from: 19.1
  SAY #36593 /* ~Very well. Truly spoken and truly heard... I must depart, then, for my mistress is no doubt anxious for my return.~ */
  IF ~~ THEN GOTO 133
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #36594 /* ~I was to bring her a certain gem, but Mekrath has stolen it from me and I do not have the time to search for it among his belongings... although I seem to remember it being in an altar here.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 134 // from: 14.3 72.0
  SAY #36595 /* ~Between comrades, no apologies are needed. Instead, let me offer you a gift: Upon my capture, Mekrath took from me a certain gem and hid it in this place... in an altar, if I remember right...~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 135 // from: 14.4
  SAY #36596 /* ~Chains shall rust and ropes will fray. It is merely a question of which decays first, they or I. Nevertheless, my night ravens, it shall be as you wish.~ */
  IF ~~ THEN GOTO 136
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #36597 /* ~I ask only one favor of you: Here in this place... in an altar, I believe... rests a gem that was stolen from me by yon mage. While the buzzards and the grave robbers shall have his body, I must have that gem.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 137 // from: 26.0 67.3 79.3
  SAY #36598 /* ~Then go I shall, my rescuing raven, but not without passing on to you a token of my gratitude: When Mekrath captured me, I had upon my person a certain gem of great importance.~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 138 // from: 26.1
  SAY #36600 /* ~You are gracious beyond belief and well beyond the vagaries of my circumstance. One such as you I shall gladly join, and I shall sing your praises without mockery.~ */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #36604 /* ~As for how you can help me, I can ask but one favor: Upon my capture, Mekrath stole from me a most important gem... I only have a hazy recollection of it being in an altar here.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 140 // from: 26.2
  SAY #36605 /* ~Aye, the flower chooses not its wilting, nor metal rusting, nor us the inevitable rot of aging. You have hit upon the truth of things, my friend...~ */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #36606 /* ~I will go then, as my mistress no doubt waits for me at the playhouse of the Sigil theater troupe. But please, before I go, let me beg of you one last seed of destiny...~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 142 // from: 30.0
  SAY #36623 /* ~Good, I'm glad you think so, but let's get something straight: I'm not your slave, I'm not your whipping boy... I'm someone whom you're going to need.~ */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 142.0
  SAY #36624 /* ~Before your dear friend Mekrath threw me into chains, he took from me a certain gem that I was delivering to a close acquaintance of mine, Miss Raelis Shai of the Sigil theater troupe.~ */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 144 // from: 30.1 68.3 69.0 72.1
  SAY #36625 /* ~Aye then, your slave I am, and let the slave enrich the master: Mekrath has squirreled away a gem of great value within this place. It was once mine, and I was to deliver it to Miss Raelis Shai of the Sigil theater troupe...~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 145 // from: 30.2 68.1 69.1
  SAY #36626 /* ~Yes, master, aye, master, your will ever be done... Ha, your spine is weak, friend, but do not worry: I shall make it strong. There be a gem hidden within these chambers, squirreled away in an altar.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 146 // from: 35.0
  SAY #36627 /* ~All right, my rescuing ravens, I shall ally myself to your cause, whatever it may be. But in return, I ask that you ally yourself to mine: When he imprisoned me, Mekrath took from me a most important gem.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 147 // from: 35.1
  SAY #36628 /* ~Aye, I was a Doomguard once and perhaps I am one still. Though I have left the planes behind me, 'tis true they have not left me.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 148 // from: 37.0
  SAY #36629 /* ~May our lives be epic, then... But first, let us start small, let us shrink our world down to a petty jewel: If I were a jewel, where would I hide, where would foolish Mekrath have put me for safekeeping?~ */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 149 // from: 37.1
  SAY #36630 /* ~Then make it neither fate nor luck. Come visit me by choice and by the force of will triumphant. I am an actor under Raelis Shai of the Sigil theater troupe and was to deliver to her a certain costume gem.~ */
  IF ~~ THEN GOTO 150
END

IF ~~ THEN BEGIN 150 // from: 149.0
  SAY #36631 /* ~Alas, upon my undue confinement in this place, yon wretched mage stole that most important gem from where I had hidden it 'neath my cap and secreted it within an altar here, if I remember right.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 151 // from: 35.2
  SAY #36632 /* ~Aye, rhetoric has its many sorrows. I will go then, but not without a final favor asked: 'Midst Mekrath's petty detritus, in an altar, there lies a gem... his theft of which I was a victim.~ */
  IF ~~ THEN GOTO 152
END

IF ~~ THEN BEGIN 152 // from: 151.0
  SAY #36633 /* ~If you can find it, I pray that you return it to me at the playhouse of the Sigil theater troupe, beneath the Five Flagons Inn, for it is there that I abide.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 153 // from: 41.0
  SAY #36634 /* ~You give yon mage too much credit. He is too busy reading Volo's Guides! He has no more sense of culture than your average ooze or jelly!~ */
  IF ~~ THEN GOTO 154
END

IF ~~ THEN BEGIN 154 // from: 153.0
  SAY #36635 /* ~Nay, he merely captured me because I held a gem that he was coveting. I was to deliver it to Miss Raelis Shai of the Sigil theater troupe, beneath the Five Flagons Inn.~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 155 // from: 46.0
  SAY #36636 /* ~Very well. In fact, perhaps you could help me with my engagements. Upon my capture, Mekrath stole a certain costume gem from me, and I must have it back. It rests in an altar here, if I remember.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 156 // from: 46.1
  SAY #36637 /* ~You are bloody passive-aggressive, has anyone ever told you that? Honestly, you'd think I was the one who rescued you...~ */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 156.0
  SAY #36638 /* ~Tell you what: I must return to Mistress Raelis Shai of the Sigil theater troupe, with whom I have been associated now for many years. I was delivering a gem to her when yon mage abducted me into his keeping.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 158 // from: 46.2
  SAY #36639 /* ~Well spoken, my dark and rescuing raven. I have an appointment to keep with Miss Raelis Shai of the Sigil theater troupe, but perhaps you could assist me yet.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 159 // from: 13.1
  SAY #36640 /* ~It is, my raven, it is... Now allow me to add a mystery of my own to your cabal. Prior to my capture by yon corpse, I was delivering an important gem to Miss Raelis Shai of the Sigil theater troupe beneath the Five Flagons.~ */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 160 // from: 13.2
  SAY #36641 /* ~Ah, then allow me to arrange for another meeting that might be in your interest: Prior to my capture by yon corpse, I had in my possession a certain gem of great personal value.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 161 // from: 13.3
  SAY #36642 /* ~I would like that, and perhaps I have the excuse for just such an encounter: Prior to my capture at the hands of yon corpse, I carried with me a gem of great personal value.~ */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0
  SAY #36643 /* ~Just as you have your orders, I had mine: I was to deliver that gem to Raelis Shai, the mistress of the Sigil theater troupe beneath the Five Flagons Inn.~ */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 163 // from: 41.2
  SAY #36644 /* ~I was Laudanus in Shertzwin's "Necropoli," Monsignor D'Artuzzi in "The Saving of New Crecia," Elminster himself in Master Geddarm's "To Flay a Mage," and a yugoloth butler in "A Comedy of Terrors."~ */
  IF ~~ THEN GOTO 220
END

IF ~~ THEN BEGIN 164 // from: 53.0 220.0
  SAY #36645 /* ~Pity... Please, if you'll excuse me, I must return to our playhouse under the Five Flagons Inn as Raelis Shai, our Stagemistress, is no doubt vexed by my absence.~ */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 165 // from: 164.0
  SAY #36646 /* ~I was to bring her a certain piece of costume jewelry, but yon mage has taken it from me and hidden it in an altar here, I think. If you happen to come across it, I have no doubt that Miss Raelis will reward you for the effort.~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 166 // from: 53.1 220.1
  SAY #36647 /* ~Alas, the part was not as grand as it might seem. The venerable old fart is killed not three minutes into the first scene...~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 167 // from: 55.0 62.3
  SAY #36648 /* ~In return for your kindness, then, allow me to make you an offer: I seem to remember that in an altar here in the wizard's lair, there lies a gem of great importance. He took it from me upon my capture.~ */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 168 // from: 55.1
  SAY #36649 /* ~Aye, we are all ravens of despair one moment and howling, joyous hounds the next. Let me depart, then, but not without some token of thanks for your kind rescue:~ */
  IF ~~ THEN GOTO 169
END

IF ~~ THEN BEGIN 169 // from: 168.0
  SAY #36650 /* ~Prior to my capture by yon mage, I carried with me a gem of great personal significance. I seem to remember it in an altar here... Find it and my mistress at the playhouse, Raelis Shai, will reward you greatly for its delivery.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 170 // from: 55.2
  SAY #36651 /* ~I put no faith in chance, my hounds, only in destiny and decay, and the two are not so different. If you wish it, I shall leave, but our fates may be more entwined than you might wish.~ */
  IF ~~ THEN GOTO 171
END

IF ~~ THEN BEGIN 171 // from: 170.0
  SAY #36652 /* ~You see, Mekrath took from me a certain gem of great importance and placed it in an altar here. I would like to impress upon you the fact that it might be in your interest to retrieve that gem and deliver it to me at my playhouse.~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 172 // from: 53.2 220.2
  SAY #36653 /* ~A bit part, I'm afraid, and the show was terrible. Amn is no place for satire, but at least it be safer than the planes...~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 173 // from: 59.0 72.2
  SAY #36654 /* ~Well, if you'll not have me, the Sigil theater troupe surely will... But let there be no hard feelings between us: You have given me my freedom, and for that I am grateful.~ */
  IF ~~ THEN GOTO 174
END

IF ~~ THEN BEGIN 174 // from: 173.0
  SAY #36655 /* ~Look, Mekrath stole a gem of great personal value from me and secreted it in an altar here, if I remember. Perhaps you would be so kind as to deliver it to me at the playhouse under the Five Flagons Inn.~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 175 // from: 59.1 67.2 79.2
  SAY #36656 /* ~Very well, but let us stay a moment more. Upon my confinement here, Mekrath took from me a certain jewel that I hesitate to do without. I believe he stored it in an altar, if memory serves...~ */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 176 // from: 62.0
  SAY #36657 /* ~I would not have it any other way. Who among us know the vagaries of fate? You are here and, if you will have me, I shall stay with you until I choose otherwise.~ */
  IF ~~ THEN GOTO 177
END

IF ~~ THEN BEGIN 177 // from: 176.0
  SAY #36658 /* ~The only thing I can be sure of is that all things fall, all things decay, and even the stones shall turn to dust. If I do so in your company, how is that different from doing so in another's?~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 178 // from: 63.0
  SAY #36659 /* ~Let us turn to more practical matters, then. Prior to falling into Mekrath's foul grasp, I carried with me a gem of great importance. I was to deliver it to Raelis Shai, mistress of the Sigil theater troupe.~ */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 179 // from: 63.1
  SAY #36660 /* ~You do yourself an injustice, friend, but no matter. I must depart, though it is with reluctance. In an altar in this place is a gem that holds a certain importance for me...~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 180 // from: 62.2
  SAY #36661 /* ~Aye, but isn't that the rub of it? We come in parcels to this life, limb to limb and nerve to nerve, even an umbilicus to tether the aged to the newly born. If you do not want the whole of me, my ravens, then you shall not have the half of me...~ */
  IF ~~ THEN GOTO 181
END

IF ~~ THEN BEGIN 181 // from: 180.0
  SAY #36662 /* ~Though I suppose a piece of me still is missing: Upon my capture, I was stripped of a certain gem, which the wizard placed in an altar here, if hazy memory still serves. I long for its return.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 182 // from: 67.0 79.0
  SAY #36663 /* ~I am my own master, and I shall render my life however short I wish it! There are greater beings in this world than either you or me so, forgive me, but this grub sees little point in bowing to the ant!~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 183 // from: 68.0
  SAY #36664 /* ~You've never walked the planes, then, have you? Never seen the horrors of the Abyss, never fallen under the gaze of the Lady of Pain, never marched through the quasi-elemental Plane of Dust in the retinue of a balor...~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 184 // from: 69.2
  SAY #36665 /* ~Aye, the distaste was mutual. He stole a gem from me upon my capture, placing it in an altar here, and should the ant ever care to perform a service for the grub, you may deliver it to me at the playhouse of the Sigil theater troupe.~ */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 185 // from: 68.2
  SAY #36667 /* ~Aye, another chance at slavery, full of yelling and belligerence, built on hollow threats that you have neither the will nor soul to enforce. Oh, I have every sense of what I'm missing, and I assure you, my raven of slavery, I want it not.~ */
  IF ~~ THEN GOTO 186
END

IF ~~ THEN BEGIN 186 // from: 185.0
  SAY #36668 /* ~No, I shall return to my mistress with the Sigil theater troupe, and should you ever care to renegotiate our mutual distaste for each other, I suggest you bring a gift...~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 187 // from: 67.1 79.1
  SAY #36669 /* ~He had no name, or at least none he chose to give... He was just another balor in the Blood War, and I marched endlessly in his retinue through the quasi-elemental Plane of Dust...~ */
  IF ~~ THEN GOTO 188
END

IF ~~ THEN BEGIN 188 // from: 187.0
  SAY #36670 /* ~I sang burlesque songs about the parentage of his enemies and so he let me live. It was that simple and that complex... I was his favorite and he, perhaps, was mine.~ */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 189 // from: 74.0
  SAY #36671 /* ~Very well. My memories are hazy, but I believe it to be in an altar here. Once it is recovered, we must bring it to Raelis Shai, mistress of the Sigil theater troupe, for she will reward us handsomely for such a service.~ */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 190 // from: 74.1
  SAY #36672 /* ~Very well then, as a token of my trust, I will leave you here in the presence of my gem. Should you have an ounce of wit or honor about you, I would like to see it returned to me.~ */
  IF ~~ THEN GOTO 191
END

IF ~~ THEN BEGIN 191 // from: 190.0
  SAY #36673 /* ~I shall be staying at the playhouse of the Sigil theater troupe, currently beneath the Five Flagons Inn, where my mistress shall reward you most admirably for the safe conduct of the jewel.~ */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 192 // from: 74.2
  SAY #36674 /* ~Fine, fine, take the gem and with my blessing. It is a petty costume jewel that I was to deliver to Mistress Raelis Shai of the Sigil theater troupe.~ */
  IF ~~ THEN GOTO 193
END

IF ~~ THEN BEGIN 193 // from: 192.0
  SAY #36675 /* ~Pawning it will bring you but a paltry sum of gold, far less than what Miss Shai can offer. By whatever route it reaches her, as long as it does so, I am happy. If you wish to find it, I believe it to be in an altar here.~ */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 194 // from: 73.1
  SAY #36676 /* ~Mayhaps you shall, mayhaps you shan't. Afore this ruffled raven flies, I must tell you of one thing: In an altar here in the mage's lair is a most important gem.~ */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 194.0
  SAY #36677 /* ~Prior to my capture, I was to deliver it to Mistress Raelis Shai of the Sigil theater troupe, currently beneath the Five Flagons Inn. If you find it, please make the delivery in my stead as it is important that she receives it.~ */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 196 // from:
  SAY #36692 /* ~Few are, my raven. So few are. For the merest moment, two destinies converge, two fates collide, two dreams entwine as one before unraveling to spiral off into the ether...~ */
  IF ~~ THEN GOTO 101
END

IF ~~ THEN BEGIN 197 // from:
  SAY #36695 /* ~Few are, my raven. So few are. For the merest moment, two destinies converge, two fates collide, two dreams entwine as one before unraveling to spiral off into the ether...~ */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 198 // from:
  SAY #36728 /* ~Yes, Miss Raelis. Ah... my ravens, there be a tale between us that is long overdue: Forgive me if I led you to believe that yon gem was just a worthless bauble for the stage.~ */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 199 // from: 198.0
  SAY #36729 /* ~In truth, it be far more interesting: a planar jewel, a nexus between the Astral and the Prime Material.~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 200 // from: 87.0 93.1
  SAY #36730 /* ~Oh my, time is short and here I am to give a lecture on the nature of the multiverse...~ */
  IF ~~ THEN GOTO 201
END

IF ~~ THEN BEGIN 201 // from: 200.0
  SAY #36731 /* ~As you are well aware, this playhouse in which we stand is property of the Sigil theater troupe, which is to say Miss Raelis, myself, and our company of fellow actors.~ */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 202 // from: 88.0 88.1
  SAY #36732 /* ~Yes, well... Travel between planes is not the easiest thing, especially into and out of what we call the Prime Material Plane, which is this one which the Sword Coast and the whole world of Faerûn is but an infinitesimal part...~ */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 203 // from: 89.0 89.1 93.0
  SAY #36733 /* ~"A Comedy of Terrors," it was called, and the fact that the playwright wished to remain anonymous should have been sufficient clue.~ */
  IF ~~ THEN GOTO 204
END

IF ~~ THEN BEGIN 204 // from: 203.0
  SAY #36734 /* ~Little did we know that the sordid tale of lust between two certain planar beings might hold a mirror to the truth. Within hours, the theater was left in ruins and a price was placed upon our fleeing heads.~ */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 205 // from: 90.0 90.1
  SAY #36735 /* ~Aye, my questioning hounds, one does not satirize Duke Rowan Darkwood, factol of the Fated, and expect to live a life of safety...~ */
  IF ~~ THEN GOTO 206
END

IF ~~ THEN BEGIN 206 // from: 205.0
  SAY #36736 /* ~A wretched cambion hunts us as we speak and has apparently tracked us down to the Prime Material, though he has yet to make his move.~ */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 207 // from: 91.0 91.1 94.0
  SAY #36737 /* ~To travel between planes, we birds of flight can pass through what are called young conduits, whipping snakelike tubes that writhe within the Astral Plane, their heads and tails clinging to different pieces of the multiverse.~ */
  IF ~~ THEN GOTO 208
END

IF ~~ THEN BEGIN 208 // from: 207.0
  SAY #36738 /* ~The planar stone acts like a charmer's pipe upon these conduits, bringing them to us that we might enter and pass through.~ */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 209 // from: 87.1
  SAY #36739 /* ~ 'Tis true, I lied to you and not once as you might think, but twice...~ */
  IF ~~ THEN GOTO 210
END

IF ~~ THEN BEGIN 210 // from: 209.0
  SAY #36740 /* ~The stone was not even mine but Mekrath's, and I was sent to steal it. He never coveted what was mine, for I never had anything to covet!~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 211 // from: 104.0
  SAY #42373 /* ~Then you seem to make a career of freeing the imprisoned from their cages, my raven... and so you should, as you do it well. Might I inquire as to the identity of this hostage? An old lover? A relative, mayhap?~ */
  IF ~~ THEN REPLY #42374 /* ~It is an old friend, as I said. Her name is Imoen, and I grew up with her at Candlekeep... and I'll not abandon her to those wizards.~ */ GOTO 212
  IF ~~ THEN REPLY #42375 /* ~That's not important. Let's go.~ */ GOTO 213
END

IF ~~ THEN BEGIN 212 // from: 211.0
  SAY #42376 /* ~Ah, the raven springs off to rescue <PRO_HISHER> lost friend! I know this type of tale well, berk, and this sparrow will be pleased to join you in your quest. Off we go, then!~ */
  IF ~~ THEN DO ~SetGlobalTimer("HaerDalisRomance","GLOBAL",1800)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 213 // from: 211.1
  SAY #42377 /* ~This sparrow exists but to serve you, my raven. Our travels together should prove interesting, at the very least...~ */
  IF ~~ THEN DO ~SetGlobalTimer("HaerDalisRomance","GLOBAL",1800)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 214 // from:
  SAY #42673 /* ~Then you seem to make a career of freeing the imprisoned from their cages, my raven... and so you should, as you do it well. May I inquire as to the identity of this hostage? An old lover? A relative, mayhap?~ */
  IF ~~ THEN REPLY #42674 /* ~It is an old friend, as I said. Her name is Imoen, and I grew up with her at Candlekeep... and I'll not abandon her to those wizards.~ */ GOTO 215
  IF ~~ THEN REPLY #42675 /* ~That's not important. Let's go.~ */ GOTO 216
END

IF ~~ THEN BEGIN 215 // from: 214.0
  SAY #42677 /* ~Ah, the raven springs off to rescue his lost friend! I know this type of tale well, berk, and this sparrow will be pleased to join you in your quest. Off we go, then!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut17e")~ EXIT
END

IF ~~ THEN BEGIN 216 // from: 214.1
  SAY #42678 /* ~This sparrow exists but to serve you, my raven. Our travels together should prove interesting, at the very least...~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut17e")~ EXIT
END

IF ~~ THEN BEGIN 217 // from:
  SAY #50205 /* ~So this is the road that you choose to take. Not that of boon companionship but that of finance. 'Tis not what I expected, my raven.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 72
END

IF WEIGHT #6 ~Global("RaelisHasGem","GLOBAL",1)
Global("PlanarPrison","GLOBAL",0)~ THEN BEGIN 218 // from:
  SAY #58505 /* ~Be on the wary, my raven. Anything could come through the conduits and endanger us all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 219 // from: 104.1
  SAY #58672 /* ~Danger is nothing new to me, my raven. And should it come, my blades shall guard it from us both. Let us stride together, then, and find this prey you seek... it should be an interesting venture!~ */
  IF ~~ THEN DO ~SetGlobalTimer("HaerDalisRomance","GLOBAL",1800)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 220 // from: 163.0
  SAY #61043 /* ~All under the auspices of the famous Sigil theater troupe, currently residing beneath the Five Flagons Inn. I do believe we've been on the Prime Material for almost three seasons now...~ */
  IF ~~ THEN REPLY #61044 /* ~No, I'm sorry, none of them sound familiar.~ */ GOTO 164
  IF ~~ THEN REPLY #61045 /* ~You played Elminster?~ */ GOTO 166
  IF ~~ THEN REPLY #61046 /* ~Uh, the yugoloth, was it? Yeah, you stole the show with that one, if I recall.~ */ GOTO 172
END

IF ~~ THEN BEGIN 221 // from: 103.2
  SAY #61295 /* ~So be it. I will linger with the primes here for a short while yet... Should you change your mind soon, my raven, you can find me in the tavern above.~ */
  IF ~~ THEN DO ~ChangeAIScript("",DEFAULT)
SetLeavePartyDialogFile()
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0522",405,330,14)~ EXIT
END

IF ~~ THEN BEGIN 222 // from: 103.3
  SAY #61297 /* ~As you wish, my raven. This sparrow shall fly, with you or not, as the fates determine. Perhaps we shall meet again. Farewell!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
