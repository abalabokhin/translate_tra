// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DILMADIA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DILMADIA~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7945 /* ~Who the hell are you?~ */
  IF ~~ THEN REPLY #10714 /* ~I'm <GABBER>. Who the hell are *you*?~ */ DO ~SetGlobal("MetIlmadia","GLOBAL",1)
AddJournalEntry(34267,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #10715 /* ~I'm <GABBER>. May I have the honor of your name?~ */ DO ~SetGlobal("MetIlmadia","GLOBAL",1)
AddJournalEntry(34267,QUEST)
~ GOTO 2
  IF ~~ THEN REPLY #10716 /* ~My name is for my friends. You're not one of them.~ */ DO ~SetGlobal("MetIlmadia","GLOBAL",1)
AddJournalEntry(34267,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #10717 /* ~My name is not important.~ */ DO ~SetGlobal("MetIlmadia","GLOBAL",1)
AddJournalEntry(34267,QUEST)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.3
  SAY #10719 /* ~I am Maiden Ilmadia. I've been given control of this region. That means that when you're in here, you show me respect. I don't care if you're Marketh's best friend. If you step out of line, I'll have my two heaviest fire giants squash you into red paste.~ */
  IF ~  Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10720 /* ~Marketh? I'm not his friend. I killed him.~ */ GOTO 3
  IF ~~ THEN REPLY #10721 /* ~I apologize. Marketh is indeed my associate. He sent me here to see if you were in need of any aid.~ */ GOTO 4
  IF ~~ THEN REPLY #10722 /* ~Those are big words for such a small elf woman. Why don't you back up your words yourself instead of threatening me with your minions?~ */ GOTO 5
  IF ~~ THEN REPLY #10723 /* ~Your fire giants don't look so tough to me. I'm pretty sure I could wipe the floor with them.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10727 /* ~The *honor* of my name? Well, since you're so nice... my name is Maiden Ilmadia. However, *because* you're so nice, you certainly can't belong down here. Marketh's friends are all uncultured idiots and Malavon simply doesn't have any.~ */
  IF ~  Gender(LastTalkedToBy,FEMALE)
~ THEN REPLY #10728 /* ~It's hard being the odd woman out, isn't it?~ */ GOTO 6
  IF ~  Gender(LastTalkedToBy,MALE)
~ THEN REPLY #10735 /* ~What's a good-looking elf maiden like you doing in a dwarven forge like this?~ */ GOTO 7
  IF ~~ THEN REPLY #10740 /* ~You're right, I'm not supposed to be down here. I think the real question is what *you're* doing here.~ */ GOTO 7
  IF ~  Global("SPRITE_IS_DEADMalavon","GLOBAL",1)
Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10741 /* ~Malavon and Marketh are both dead. I helped usher them out of this world.~ */ GOTO 3
  IF ~  Global("SPRITE_IS_DEADMalavon","GLOBAL",1)
!Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10742 /* ~Malavon's dead. I took care of him.~ */ GOTO 3
  IF ~  !Global("SPRITE_IS_DEADMalavon","GLOBAL",1)
Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10743 /* ~Marketh's friends aren't going to be too happy when they find out I killed him.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.3 2.4 2.5
  SAY #10744 /* ~Impressive. I guess you're not expecting to make many friends down here if you're going on a killing spree. What do you want from me?~ */
  IF ~~ THEN REPLY #10745 /* ~I want to know what you're doing down here.~ */ GOTO 7
  IF ~~ THEN REPLY #10746 /* ~I need your badge.~ */ DO ~Enemy()
~ GOTO 15
  IF ~~ THEN REPLY #10747 /* ~I want you dead.~ */ DO ~Enemy()
~ GOTO 16
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #10748 /* ~Well, if you're so eager to do work for me, why don't you go kill all of the salamanders and elementals in the forge?~ */
  IF ~~ THEN REPLY #10749 /* ~I thought the salamanders were your allies.~ */ GOTO 17
  IF ~~ THEN REPLY #10750 /* ~Why don't I kill you instead?~ */ DO ~Enemy()
~ GOTO 16
END

IF ~~ THEN BEGIN 5 // from: 1.2 1.3
  SAY #10751 /* ~Don't be an idiot. Quit trying to find trouble or you'll get more than you bargained for.~ */
  IF ~~ THEN REPLY #10752 /* ~Fair enough. Let's get down to business, then. What are you doing down here?~ */ GOTO 7
  IF ~~ THEN REPLY #10753 /* ~I don't find trouble. I *make* trouble. Today, I've decided to make trouble with you. What are you going to do about it, little miss?~ */ DO ~Enemy()
~ GOTO 18
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #10754 /* ~You know it. We are a painfully small minority down here.~ */
  IF ~~ THEN REPLY #10755 /* ~What are you doing down here?~ */ GOTO 7
  IF ~~ THEN REPLY #10746 /* ~I need your badge.~ */ DO ~Enemy()
~ GOTO 15
  IF ~~ THEN REPLY #10747 /* ~I want you dead.~ */ DO ~Enemy()
~ GOTO 16
END

IF ~~ THEN BEGIN 7 // from: 2.1 2.2 3.0 5.0 6.0
  SAY #10758 /* ~Not that it's any of your business, but I suppose you're better company than the giants... My superior has requested that we dismantle the Great Forge. We are using the metal to construct a longboat of immense proportions.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #10759 /* ~When the ship is finished, the giants will row it down the great lava rapids just beyond that rock. From there, they will pick up speed and ram into the cavern wall roughly a quarter of a league away. When the wall breaks, the lava will pour into the large, low cavern beyond.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #10760 /* ~In that cavern lies the dark elf city of Rilauven. Drow always flaunt their resistance to magic. Well, we'll see just how resistant they are to lava and giant, two hundred pound broad swords. Poquelin wants to make sure our rear guard isn't crushed by those black-skinned schemers.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #10761 /* ~Besides that, my job is pretty straightforward. In our spare time, Malavon and I are attempting to use Saablic Tan's Red Wizard formula to create black unicorns. Once I locate the herd that occasionally mills around the Severed Hand, it should be simple enough to lure a few my way with my virginity and the help of a necklace that masks my "true nature."~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #10762 /* ~It just goes to show that Poquelin was right. There's nothing that can't be corrupted in some way. "Hail Ilmater!" and all that. Ha!~ */
  IF ~~ THEN REPLY #10763 /* ~My, oh my. You are one... black... hearted... bitch.~ */ DO ~Enemy()
~ GOTO 12
  IF ~  Race(LastTalkedToBy,ELF)
~ THEN REPLY #10764 /* ~You're a traitor to Tel'Quessir, Ilmadia. How could you stray so far from the moral foundation of our people?~ */ DO ~Enemy()
~ GOTO 12
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #10765 /* ~I always thought you pointy-eared folk were a bit weak in the head. Now I have my proof.~ */ DO ~Enemy()
~ GOTO 12
  IF ~~ THEN REPLY #10766 /* ~Excellent! You have a fine operation going here. Poquelin must be very pleased.~ */ GOTO 13
  IF ~~ THEN REPLY #10767 /* ~Ha ha! Yeah, "Hail Ilmater!" That's a good one. Oh! I think it's time for you to hand over your badge now.~ */ DO ~Enemy()
~ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.2
  SAY #10768 /* ~Oh, shut up. What am I supposed to do, listen to our elders and watch as the greatest race on Toril drifts into the western sea? To the Abyss with the Retreat, the houses, and the Seldarine, for all I care. And, since you appear to not approve of my life and how I live it, to the Abyss with *you*.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.3
  SAY #10769 /* ~He's relatively pleased, yes. Progress was slow when King Thargren was in charge. After a pack of water elementals and salamanders killed him, Poquelin put me in charge of the fire giant clan. I've provided the tactical knowledge the fire giants lack.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #10770 /* ~The salamanders are a crafty bunch, though. They recognize that without my leadership, they could probably rally the elementals against the fire giants. They try to sneak over here to kill me, using houses for cover. That's why I ordered the fire giants to crush them. We had to put metal plates in the ground to prevent the earth elementals from killing me when I slept.~ */
  IF ~~ THEN REPLY #10771 /* ~I thought the salamanders were your allies. Don't they drive the slaves in the mines and Durdel Anatha?~ */ GOTO 17
END

IF ~~ THEN BEGIN 15 // from: 3.1 6.1 11.4
  SAY #10772 /* ~Sorry, friend. I can't give it to you. My work here is too important to give up. Now that I've refused, I'm going to assume that your intent is to take it by force. Please forgive me if I don't wait for you to make the first move.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 3.2 4.1 6.2 17.0 17.1
  SAY #10773 /* ~Well, I'm sorry, but I don't think I'm going to let that happen. You seem like trouble to me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 4.0 14.0
  SAY #10774 /* ~*Some* of the salamanders are our allies. Shikata isn't powerful enough to bully them all into obedience, so a faction of salamanders broke off. They realized that the dismantling of the forge would cause the portals to the Elemental Plane of Fire to be destroyed. If that occurred, the salamanders would have to compete for heat.~ */
  IF ~~ THEN REPLY #10775 /* ~Interesting. I'm going to go now, Ilmadia. Farewell.~ */ DO ~Enemy()
~ GOTO 16
  IF ~~ THEN REPLY #10776 /* ~Thanks for the information, but now it's time for you to meet your ancestors in Arvandor.~ */ DO ~Enemy()
~ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 5.1
  SAY #10777 /* ~I'm going to kick your teeth in and twist your head off, you small-brained nobody. We'll see who's in trouble then.~ */
  IF ~~ THEN EXIT
END
