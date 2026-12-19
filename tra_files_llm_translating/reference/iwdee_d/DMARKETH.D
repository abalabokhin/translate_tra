// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMARKETH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMARKETH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7950 /* ~Well, well. What have we here? To whom do I owe the pleasure of this visit?~ */
  IF ~~ THEN REPLY #10838 /* ~I'll be asking the questions. Who are you?~ */ DO ~AddJournalEntry(34249,INFO)
~ GOTO 1
  IF ~~ THEN REPLY #10839 /* ~I am called <GABBER>. Who are you?~ */ DO ~AddJournalEntry(34249,INFO)
~ GOTO 1
  IF ~  Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #10840 /* ~You must be Marketh. I've heard about you.~ */ DO ~AddJournalEntry(34249,INFO)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #10842 /* ~I am Lord Chamberlain Marketh. I'm responsible for making sure that New Dorn's Deep runs efficiently, among other things.~ */
  IF ~~ THEN REPLY #10843 /* ~Even if you have to crush a few gnomes into the ground to do it, eh?~ */ GOTO 3
  IF ~~ THEN REPLY #10844 /* ~Lord Chamberlain? New Dorn's Deep? That's a little pretentious, don't you think?~ */ GOTO 4
  IF ~  Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #10845 /* ~Ah. Marketh. You're the guy who likes beating up women. You must feel like a really big man.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #10846 /* ~You have? Terrific! News travels quickly even on the outskirts of the Underdark, it seems. I'm glad to see that New Dorn's Deep is getting a reputation.~ */
  IF ~~ THEN REPLY #10848 /* ~New Dorn's Deep? It seems like New Dorn's Deep is nothing more than a slave camp. Aren't you being a little pretentious?~ */ GOTO 4
  IF ~  Global("Ginafae_Eye","GLOBAL",1)
~ THEN REPLY #10852 /* ~Yeah, you have a reputation for beating up women. You feel like you're a big man because you can beat up Ginafae?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #10853 /* ~If my superior needs something done, it must be done, whatever the cost. I don't have the luxury or time to be burdened with ethics.~ */
  IF ~~ THEN REPLY #10854 /* ~Have you ever stopped to consider the possibility that your superior is *evil*?~ */ GOTO 6
  IF ~~ THEN REPLY #10855 /* ~Hmm. I guess that is kind of a difficult situation to be in.~ */ GOTO 7
  IF ~~ THEN REPLY #10857 /* ~Ah. I like your attitude. Is there any chance I could do business with you and your superior?~ */ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.0
  SAY #10858 /* ~Certainly not. We believe that New Dorn's Deep is going to be the center of a very impressive community in the coming years. A community which the dwarves will have no part in, of course.~ */
  IF ~~ THEN REPLY #10859 /* ~You're living in a dream world, Marketh.~ */ GOTO 9
  IF ~~ THEN REPLY #10860 /* ~Interesting. Crazy, but interesting.~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 1.2 2.1
  SAY #10865 /* ~Yeah, I guess I do feel like I'm pretty big. After all, I'm a human man and Ginafae's a dark elf woman. They're not very sturdy. It's pretty easy to just throw them around if they lip off to you.~ */
  IF ~~ THEN REPLY #10866 /* ~You black-hearted rat. You're actually *joking* about beating up a woman?~ */ GOTO 12
  IF ~~ THEN REPLY #10867 /* ~Why don't you try picking on someone your own size?~ */ GOTO 13
  IF ~~ THEN REPLY #10868 /* ~Heh. You're a funny guy. How'd you wind up here?~ */ GOTO 14
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #10869 /* ~Oh, here it comes. "You're grinding up people and destroying their lives... blah, blah, blah... the children... blah, blah, blah..." I didn't claw my way to the top of the heap just to be taken down by something as pathetic as moral sentiment. Give it a rest.~ */
  IF ~~ THEN REPLY #10870 /* ~No, I *won't* just give it a rest. You'll pay for what you've done.~ */ GOTO 17
  IF ~~ THEN REPLY #10873 /* ~How did you wind up here, anyway?~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #10883 /* ~Exactly. Moral fortitude is easy to display when your life is all bunny rabbits and rainbows. Down here in the lava pools of Dorn's Deep, everything's not quite so... pleasant. If I weren't doing this, someone else would be.~ */
  IF ~~ THEN REPLY #10885 /* ~That's no excuse. I hold you responsible for the villainous deeds taking place down here. I'll make you pay for your crimes.~ */ GOTO 17
  IF ~~ THEN REPLY #10886 /* ~Nice rationale. I understand what you're saying, but it still seems pretty shallow.~ */ GOTO 16
  IF ~~ THEN REPLY #10887 /* ~Makes sense to me. Say, is there any chance I could get in on the action?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 3.2 7.2
  SAY #10890 /* ~Oh, I'm sorry, but you've done enough damage already, friend. Run along now.~ */
  IF ~~ THEN REPLY #18857 /* ~You don't get it, do you, Marketh? I came here for your badge. I'm not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 9 // from: 4.0
  SAY #10891 /* ~Ah, but this dream *will* come true, my friends. There is nothing anyone can do to stop it. Now, if you'll excuse me, I have some business to attend to.~ */
  IF ~~ THEN REPLY #18858 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 10 // from: 4.1
  SAY #10892 /* ~Ha! We'll see who's crazy when our forces march across Icewind Dale. It will truly be a sight to behold. Now, you must excuse me. I have someplace I'd rather be right now.~ */
  IF ~~ THEN REPLY #18859 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 11 // from:
  SAY #10893 /* ~Yes, farewell indeed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0
  SAY #10894 /* ~It's better than being serious about beating up men. That's practically all Ginafae did before Malavon brought her here. She was a priestess of Lolth! Abusing her "inferior male servants" was practically her entire job. Malavon is her brother, and if you've met him, you *know* how deranged he is. Now, if you'll excuse me...~ */
  IF ~~ THEN REPLY #10863 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 13 // from: 5.1
  SAY #10895 /* ~No, no, thank you. If I did that, I could get hurt. Badly. I think I'll just stick to avenging my sex's mistreatment at Ginafae's hands. She used to be a priestess of Lolth, using her snake whip on every male in sight, including her brother, Malavon. She deserves every beating I give her. At least my fists don't send magical waves of pain shooting through her body. Now, if you'll excuse me, I think I'll be leaving before you decide to jump me.~ */
  IF ~~ THEN REPLY #18860 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 14 // from: 5.2 6.1
  SAY #10899 /* ~Well, I used to be part of a silly adventuring company. I was in it for the money. They were in it for some sort of "noble cause." That's what brought us here. They came to stop Poquelin. After we had slaughtered most of Poquelin's beast minions, he offered us all jobs working for him.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #10900 /* ~Of course, the stupid paladin started spouting off about how Poquelin would pay for his evil and so on. That's when I decided to slip my dagger into our wizard's back. He died without a sound. I killed our priest too. Poquelin made short work of the paladin. He appreciated my help and my style. The rest is history.~ */
  IF ~~ THEN REPLY #10902 /* ~You bastard. I hate traitors.~ */ GOTO 16
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #10903 /* ~Dishonorable fiend! I will avenge the death of my holy brother-in-arms. Prepare to defend yourself, scum!~ */ GOTO 17
  IF ~  Class(LastTalkedToBy,MAGE_ALL)
~ THEN REPLY #10906 /* ~So, you like killing mages, eh? I can guarantee that you're not going to die without a sound.~ */ GOTO 18
  IF ~~ THEN REPLY #10907 /* ~Hmm. Interesting.~ */ GOTO 19
END

IF ~~ THEN BEGIN 16 // from: 7.1 15.0
  SAY #10908 /* ~Well, too bad, kid. Keep yourself alive... that's the name of the game. Speaking of which, I think I'll be leaving now. Farewell, fools.~ */
  IF ~~ THEN REPLY #18861 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 17 // from: 6.0 7.0 15.1
  SAY #10909 /* ~Guess what, Goodytums? If you think I'm going to stick around to watch you do a dramatic vengeance dance for me, you're wrong. Farewell, idiot.~ */
  IF ~~ THEN REPLY #18862 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 15.2
  SAY #10910 /* ~Whoops. I suppose it was crude of me to talk about killing mages in front of a practitioner of "the Art." Oh well, no matter. By the time you wiggle your fingers, I'll be long gone. Oh, and the next time you're in the shadows... watch your back. Farewell, speedy.~ */
  IF ~~ THEN REPLY #18863 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 15.3
  SAY #10911 /* ~Yes, well... I like to think so. Story time is over now, children. I'd best be making my exit. Farewell.~ */
  IF ~~ THEN REPLY #18864 /* ~You don't get it, do you, Marketh? I came here for your badge. You're not going anywhere until you hand it over.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from:
  SAY #10912 /* ~This morning, I woke up and realized that my little ring was a fake and that my little concubine was gone. I have no idea who you are, but I feel safe in assuming that *you* are responsible.~ */
  IF ~~ THEN REPLY #10913 /* ~Yes. Good guess.~ */ GOTO 21
  IF ~~ THEN REPLY #10924 /* ~You are correct. You've reached the end of your rule, Marketh.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 8.0 9.0 10.0 12.0 13.0 16.0 17.0 18.0 19.0 20.0 20.1 22.0 22.1
  SAY #10927 /* ~You know, you look like a reasonable person. I'm just a thief. I'm not looking for a fight. I don't suppose there's any chance you'd just take the badge and let me go, is there?~ */
  IF ~  Global("Ginafae_Promise","GLOBAL",1)
~ THEN REPLY #10948 /* ~Yes, actually. I promised Ginafae I wouldn't hurt you. Hand over the badge and I'll let you go.~ */ DO ~GiveItem("Marketh",LastTalkedToBy)
SetGlobal("Marketh_Gone","GLOBAL",1)
EscapeArea()
~ GOTO 23
  IF ~  CheckStatGT(LastTalkedToBy,13,INT)
~ THEN REPLY #18869 /* ~Hmm... I've got an idea, Marketh. Why don't you hand over the badge *and* all of your armor and weapons? I don't want you causing any trouble.~ */ DO ~GiveItem("sw1h47",LastTalkedToBy)
GiveItem("Marketh",LastTalkedToBy)
GiveItem("dragarm",LastTalkedToBy)
GiveItem("valiant",LastTalkedToBy)
~ GOTO 26
  IF ~  !Global("Ginafae_Promise","GLOBAL",1)
~ THEN REPLY #18870 /* ~Hmm... I guess so. Just give me the badge and get out of here.~ */ DO ~GiveItem("Marketh",LastTalkedToBy)
SetGlobal("Marketh_Gone","GLOBAL",1)
EscapeArea()
~ GOTO 25
  IF ~~ THEN REPLY #18871 /* ~No. No chance at all. Your time has come, Marketh.~ */ DO ~Enemy()
~ GOTO 24
END

IF ~~ THEN BEGIN 22 // from:
  SAY #10965 /* ~I should have killed you the first time I saw you. I knew you'd be trouble. Well, you've done it. Ginafae's gone, and so's my ring. Malavon worded his contingency too literally. Since she didn't physically cross the border of the palace, she wasn't affected by Malavon's spells. Clever girl. You both outsmarted me.~ */
  IF ~~ THEN REPLY #10977 /* ~Thanks.~ */ GOTO 21
  IF ~~ THEN REPLY #10978 /* ~If I didn't think you were degenerate scum, I'd appreciate the compliment.~ */ GOTO 21
END

IF ~~ THEN BEGIN 23 // from: 21.0
  SAY #10979 /* ~Ah, what a sweet girl she is. Very well. Say goodbye to Poquelin for me. Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.3
  SAY #10980 /* ~Very well. If you're so anxious for death, come and get it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 21.2 26.1
  SAY #10964 /* ~Ah... you're truly a saint. I'm sure Ilmater will give you a big pat on the head when you die. Farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 21.1
  SAY #18865 /* ~Ugh... how embarrassing. Fine, here's my Black Dragon Scale... you know how hard it is to get this? Here's my sword. Uh, I don't suppose there's any chance you'd let me keep this ring around my neck, is there? At least leave me *something*.~ */
  IF ~~ THEN REPLY #18867 /* ~No. Sorry, Marketh. Hand over everything.~ */ DO ~GiveItem("gorgon",LastTalkedToBy)
TakePartyGold(500)
SetGlobal("Marketh_Gone","GLOBAL",1)
EscapeArea()
~ GOTO 27
  IF ~~ THEN REPLY #18868 /* ~Okay, you can keep your precious ring.~ */ DO ~SetGlobal("Marketh_Gone","GLOBAL",1)
EscapeArea()
~ GOTO 25
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #18866 /* ~*sigh* Fine. Here you go. Farewell.~ */
  IF ~~ THEN EXIT
END
