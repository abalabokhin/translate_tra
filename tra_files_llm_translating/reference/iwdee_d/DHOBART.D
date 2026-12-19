// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHOBART.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHOBART~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 41 26 19 13 12 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("Master_Quest","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #26940 /* ~Ah, there you are. I was beginning to wonder if I had the right place. Hail, well met, and all that rubbish. The name's Stubbletoes... Hobart[Ho-bart] Stubbletoes. And unless I'm mistaken, you must be the legendary heroes of Icewind Dale. Yes?~ */
  IF ~~ THEN REPLY #26960 /* ~Indeed we are.~ */ GOTO 1
  IF ~  Class(LastTalkedToBy,PALADIN)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #26961 /* ~A paladin does not speak proudly of his or her deeds. Let some other take the title of "hero." I have only done as my faith demands.~ */ GOTO 5
  IF ~  !Race(LastTalkedToBy,HALFLING)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #26962 /* ~I am no hero, little man. However, if you are in need of a villain, I am at your service.~ */ GOTO 5
  IF ~  Race(LastTalkedToBy,HALFLING)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #26963 /* ~I am no hero, brother. However, if you are in need of a villain, I am at your service.~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,BARD)
~ THEN REPLY #26964 /* ~A hero I am, and of heroes do I sing. I am <GABBER>, a bard and adventurer of some repute.~ */ GOTO 5
  IF ~~ THEN REPLY #26965 /* ~Perhaps.~ */ GOTO 2
  IF ~~ THEN REPLY #26966 /* ~Sorry, you must have us confused with someone else.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 3.0
  SAY #26941 /* ~I've come a long way to find you. If you are in fact heroes, then I'm sure you'd be interested in undertaking a dangerous, yet potentially rewarding mission. That is, after all, the sort of thing you heroes do. Right?~ */
  IF ~~ THEN REPLY #26967 /* ~Sure. What did you have in mind?~ */ GOTO 6
  IF ~~ THEN REPLY #26968 /* ~Sorry, but we're busy right now. Maybe some other time.~ */ GOTO 4
  IF ~~ THEN REPLY #26969 /* ~Sorry, not interested.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.5
  SAY #26942 /* ~Perhaps? Perhaps?! I don't have time for perhaps. Either you are or you aren't. What's it gonna be?~ */
  IF ~~ THEN REPLY #26970 /* ~Very well. Yes, we are the heroes of Icewind Dale.~ */ GOTO 1
  IF ~~ THEN REPLY #26966 /* ~Sorry, you must have us confused with someone else.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.6 2.1
  SAY #26943 /* ~Oh really? So you aren't the famed defenders of Kuldahar[Kul-duh-har]? The sole survivors of the doomed Easthaven expedition? Hmm... I must be getting senile in my old age. You sure look like heroes to me.~ */
  IF ~~ THEN REPLY #26972 /* ~We are the people you speak of.~ */ GOTO 1
  IF ~~ THEN REPLY #26973 /* ~Sorry, old fellow. Farewell.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2 3.1
  SAY #26944 /* ~Have it your way. But if you do happen upon any *real* heroes, let me know. I have a task that needs doing, and if you thick-browed folk aren't up for it, I'll have to find some who are.~ */
  IF ~~ THEN REPLY #26974 /* ~Wait. What is this all about?~ */ GOTO 6
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1 0.2 0.3 0.4
  SAY #26945 /* ~Feh! A bunch of pony apples and goblin wine. Call yourself whatever you want. I'm looking for people of extraordinary wits and resolve.~ */
  IF ~~ THEN REPLY #26976 /* ~Fine, we're heroes. Why is this so important to you?~ */ GOTO 6
  IF ~~ THEN REPLY #26977 /* ~Sorry, but we're not heroes.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0 4.0 5.0 12.0
  SAY #26946 /* ~There is a ruined castle I know of... not far from here. Men whisper that great treasure waits inside, guarded by fell beasts and devious traps. All who have entered have... well, died.~ */
  IF ~~ THEN REPLY #26978 /* ~*sigh* That's a very original story, friend. I suppose it's haunted too?~ */ DO ~SetGlobal("Hobart_Told","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #26979 /* ~Where is this castle?~ */ DO ~SetGlobal("Hobart_Told","GLOBAL",1)
~ GOTO 8
  IF ~~ THEN REPLY #26980 /* ~Why do you want *us* to come with you?~ */ DO ~SetGlobal("Hobart_Told","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #26969 /* ~Sorry, not interested.~ */ DO ~SetGlobal("Hobart_Told","GLOBAL",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #26947 /* ~Think you're so smart, do you? Well, there's a reason you always hear stories like this. Because they're true! People say the castle just... *whoosh* sucks people right in. They never come out again.~ */
  IF ~~ THEN REPLY #26979 /* ~Where is this castle?~ */ GOTO 8
  IF ~~ THEN REPLY #26980 /* ~Why do you want *us* to come with you?~ */ GOTO 9
  IF ~~ THEN REPLY #26969 /* ~Sorry, not interested.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 6.1 7.0
  SAY #26948 /* ~Eh... I can't tell you. I can show you, though. Listen, if you come with me, you can see for yourself. Make some money, save a few people from an awful fate, and maybe some washed-up bard will write a pretty song about it. What do you say?~ */
  IF ~~ THEN REPLY #22629 /* ~Very well. We shall accompany you.~ */ GOTO 11
  IF ~~ THEN REPLY #26980 /* ~Why do you want *us* to come with you?~ */ GOTO 9
  IF ~~ THEN REPLY #26969 /* ~Sorry, not interested.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 6.2 7.1 8.1
  SAY #26949 /* ~Heh. I can see those wheels turning in your mind. Maybe you are clever enough... I'm in this purely for the profit. A frugal man can live quite well off of the scraps of adventurers. Nothing wrong with that, eh?~ */
  IF ~~ THEN REPLY #22629 /* ~Very well. We shall accompany you.~ */ GOTO 11
  IF ~~ THEN REPLY #26969 /* ~Sorry, not interested.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 6.3 7.2 8.2 9.1
  SAY #26950 /* ~*sigh* Eh... you're useless. Find me some real heroes and there might be some gold in it for you.~ */
  IF ~~ THEN REPLY #22629 /* ~Very well. We shall accompany you.~ */ GOTO 11
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.0 9.0 10.0 12.1
  SAY #26951 /* ~Wonderful. I'll take you there right away. Now, just give me a few moments... how do I work this thing? Is this the rune that...~ */
  IF ~~ THEN DO ~SetGlobal("Master_Quest","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("cyHobTel")
~ EXIT
END

IF WEIGHT #0 ~  NumTimesTalkedToGT(0)
Global("Master_Quest","GLOBAL",0)
~ THEN BEGIN 12 // from:
  SAY #26952 /* ~Well... back again. Have you found any heroes willing to take up a challenge, or are you just pulling an old owlbear's feathers?~ */
  IF ~  !Global("Hobart_Told","GLOBAL",1)
~ THEN REPLY #26992 /* ~Hobart, you haven't told us what this challenge is all about.~ */ GOTO 6
  IF ~  Global("Hobart_Told","GLOBAL",1)
~ THEN REPLY #26993 /* ~Yes, we are willing to accompany you.~ */ GOTO 11
  IF ~~ THEN REPLY #26994 /* ~Sorry to bother you, Hobart. Farewell.~ */ EXIT
END

IF WEIGHT #1 ~  Global("Master_Quest","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #26953 /* ~Hmm. See, I told you it wasn't far. Heh, heh. Now, eh... Tymora's[Tie-more-ah] stinking luck to you and all that.~ */
  IF ~~ THEN REPLY #26995 /* ~What?! Where in Faerûn are we?~ */ GOTO 14
  IF ~~ THEN REPLY #26996 /* ~What have you done, Hobart?~ */ GOTO 17
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #26954 /* ~We're in Anauroch[An-o-rock]. It's a desert. There you go. Happy? Now, get on with the heroics. I need to rest these old bones.~ */
  IF ~~ THEN REPLY #26999 /* ~Wait...~ */ GOTO 16
  IF ~~ THEN REPLY #26996 /* ~What have you done, Hobart?~ */ GOTO 17
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from:
  SAY #26955 /* ~*sigh* You wanted to come here, right? You accepted the challenge, yes? Well, here it is. Enjoy.~ */
  IF ~~ THEN REPLY #26999 /* ~Wait...~ */ GOTO 16
  IF ~~ THEN REPLY #26995 /* ~What?! Where in Faerûn are we?~ */ GOTO 18
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 13.2 14.0 14.2 15.0 15.2 17.0 17.1 18.0 18.1
  SAY #26956 /* ~Bah! Orc-wit.~ */
  IF ~~ THEN DO ~SetGlobal("Master_Quest","GLOBAL",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("cyHobLve")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.1 14.1
  SAY #26955 /* ~*sigh* You wanted to come here, right? You accepted the challenge, yes? Well, here it is. Enjoy.~ */
  IF ~~ THEN REPLY #26999 /* ~Wait...~ */ GOTO 16
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 15.1
  SAY #26954 /* ~We're in Anauroch[An-o-rock]. It's a desert. There you go. Happy? Now, get on with the heroics. I need to rest these old bones.~ */
  IF ~~ THEN REPLY #26999 /* ~Wait...~ */ GOTO 16
  IF ~~ THEN REPLY #283 /* ~Thanks. Farewell.~ */ GOTO 16
END

IF WEIGHT #2 ~  Global("Master_Quest","GLOBAL",2)
~ THEN BEGIN 19 // from:
  SAY #27134 /* ~Don't you have enough to do in the rest of this gods-forsaken place than pester me?~ */
  IF ~  Global("Know_Luremaster","GLOBAL",1)
~ THEN REPLY #27157 /* ~Hobart, what do you know about the strange ghost that lurks near the north gate?~ */ DO ~SetGlobal("Know_Luremaster","GLOBAL",2)
~ GOTO 20
  IF ~  Global("Know_Hobart_Store","GLOBAL",1)
~ THEN REPLY #27159 /* ~Could I look at some of the things you've found? Would you be interested in trading?~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
  IF ~  Global("Know_Hobart_Store","GLOBAL",0)
~ THEN REPLY #3153 /* ~What is this place?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 23
  IF ~  Global("Know_Hobart_Store","GLOBAL",0)
~ THEN REPLY #27161 /* ~How did you find this place, Hobart?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 24
  IF ~~ THEN REPLY #27162 /* ~Sorry to bother you, Hobart. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #27135 /* ~Heh. So you met the Luremaster, eh? Watch out for him. He's craftier than a fox in winter.~ */
  IF ~~ THEN REPLY #27164 /* ~What do you know about him?~ */ GOTO 21
  IF ~~ THEN REPLY #9094 /* ~I have some other questions for you.~ */ GOTO 22
  IF ~~ THEN REPLY #27166 /* ~Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #27136 /* ~About the Luremaster? Well, I... I don't really know any more than you do. I just see him floating around the gate. Uh... other adventurers have told me his name. That's all.~ */
  IF ~~ THEN REPLY #9094 /* ~I have some other questions for you.~ */ GOTO 22
  IF ~~ THEN REPLY #27166 /* ~Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1 21.0
  SAY #27137 /* ~Yeah, get on with it. At my age, you learn not to waste time with chit-chat.~ */
  IF ~~ THEN REPLY #3153 /* ~What is this place?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 23
  IF ~~ THEN REPLY #27161 /* ~How did you find this place, Hobart?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 24
  IF ~~ THEN REPLY #27162 /* ~Sorry to bother you, Hobart. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.2 22.0 41.1
  SAY #27138 /* ~This? It's my humble refuge from the sand and sun. I've collected a few bits and pieces of treasure from the ruins over time. Most of it's junk, but at least it occupies my time.~ */
  IF ~~ THEN REPLY #27159 /* ~Could I look at some of the things you've found? Would you be interested in trading?~ */ GOTO 25
  IF ~~ THEN REPLY #27161 /* ~How did you find this place, Hobart?~ */ GOTO 24
  IF ~~ THEN REPLY #27166 /* ~Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 19.3 22.1 23.1 41.2
  SAY #27139 /* ~Eh... like you, I heard about it from someone else who came here. I've been trying to get at the treasure inside for quite a while now. I'm just one old halfling, though. Heh heh. What can I do against a ghost, hmm?~ */
  IF ~~ THEN REPLY #27175 /* ~Indeed. Are you interested in trading any of the goods you've collected?~ */ GOTO 25
  IF ~~ THEN REPLY #27166 /* ~Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0
  SAY #27140 /* ~Sure, why not? It's not like any of this junk has sentimental value. Let me see what you have.~ */
  IF ~~ THEN REPLY #24061 /* ~Very well.~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
END

IF WEIGHT #3 ~  GlobalGT("Master_Quest","GLOBAL",2)
Global("Hobart_Keep","GLOBAL",0)
~ THEN BEGIN 26 // from:
  SAY #27141 /* ~Heh heh. Amazing. You actually managed to get into the keep. You're the first. Maybe the Luremaster was right about you aft—oops. I mean... uh... heh heh.~ */
  IF ~~ THEN REPLY #27178 /* ~Wait a moment... what did the Luremaster tell you about us?~ */ DO ~SetGlobal("Hobart_Keep","GLOBAL",1)
~ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #27142 /* ~Uh... I meant that... ugh. *gulp*~ */
  IF ~~ THEN REPLY #27179 /* ~Hobart, what are you hiding?~ */ GOTO 28
  IF ~~ THEN REPLY #27180 /* ~Listen to me, Hobart, you better start telling us what you know or we might have to get "rough."~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1
  SAY #27143 /* ~Please... please don't make me tell you. H-he can hear us. *gulp* He'll kill me if I tell you. Kill me!~ */
  IF ~~ THEN REPLY #27181 /* ~I didn't realize... don't worry, we won't force you to tell us anything.~ */ GOTO 29
  IF ~~ THEN REPLY #27182 /* ~Can you at least give us some idea of what's going on here?~ */ GOTO 29
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Class(LastTalkedToBy,CLERIC)
~ THEN REPLY #27183 /* ~Hobart, I can command the forces of hell with a word. Do you think that the Luremaster scares me in the slightest? Tell... me... now.~ */ GOTO 30
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Class(LastTalkedToBy,MAGE)
~ THEN REPLY #27184 /* ~Hobart, I can level towns with a word. Do you think that the Luremaster scares me in the slightest? Tell... me... now.~ */ GOTO 30
  IF ~~ THEN REPLY #27185 /* ~You will tell me now or you will die now. It's that simple.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0 28.1
  SAY #27144 /* ~Look, I'm stuck here, just like you. I'm sorry I wasn't entirely truthful when we met... I hope you don't die like all the others. Oh! I've said too much. Please don't ask me any more!~ */
  IF ~~ THEN REPLY #27186 /* ~I understand, Hobart. Can I see what you have to trade?~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #27187 /* ~You little bastard. Tell me everything you know before I beat you to a pulp.~ */ GOTO 30
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.2 28.3 28.4 29.1
  SAY #27146 /* ~Well, since you put it that way... I know who the Luremaster is. I know all too well. I have been his guest for decades now. At least, I think it's been decades. Let me back up a bit and explain things.~ */
  IF ~~ THEN REPLY #27189 /* ~Go on.~ */ GOTO 31
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #27147 /* ~I used to be an adventurer, just like you. Back then, I had a few less inches on my belly and a few more hairs on my foolish head. My companions wanted to explore the Battle of the Bones, south of Evereska. Well, I was interested in something else, a castle called Maluradek.~ */
  IF ~~ THEN REPLY #27192 /* ~This castle?~ */ GOTO 32
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #27148 /* ~Yes, this very castle. It was as ruined then as it is now. The desert expanded, swallowing it up over a century ago. I got in easy enough. It was getting out that proved hard.~ */
  IF ~~ THEN REPLY #1785 /* ~How so?~ */ GOTO 33
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #27149 /* ~While I was searching for a way to get into the keep, the Luremaster appeared to me in all his ghostly glory. He spoke in his usual cryptic manner, presenting me with his "heroes challenge."~ */
  IF ~~ THEN REPLY #8578 /* ~What happened next?~ */ GOTO 40
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 34 // from: 40.0
  SAY #27150 /* ~What did I do? I tucked tail and ran. Without looking back, I scaled down the outer wall from the east parapets. When I turned around to walk across the desert, I found myself back in the courtyard. No matter how I tried to climb, jump, or dig my way out of this damned castle, I wound up getting nowhere.~ */
  IF ~~ THEN REPLY #27200 /* ~That's it?~ */ GOTO 35
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #27151 /* ~After days of hard work without food or water, I was seeing things. I must have passed out and started to dream. That's when I saw the Luremaster again. He asked me once again to take up his challenge. I told him that I had just come searching for some treasure. He had no pity for little old me.~ */
  IF ~~ THEN REPLY #27202 /* ~What did he do?~ */ GOTO 36
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #27152 /* ~He told me that only true heroes could leave the castle, and that, since I was obviously lacking in that department, I would have to serve him if I wanted to stay alive. He handed me a ring and told me it would transport me wherever I wanted for up to a day. By dawn, I would always appear back in the courtyard. In return, I was to find adventurers worthy of taking up his challenge.~ */
  IF ~~ THEN REPLY #27205 /* ~I thought you said it was just a dream.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #27153 /* ~Aye. And I would gladly give all the gold I've ever seen in my lifetime to have kept it just a dream. But when I woke, I found this damned ring on my finger. If I take it off, I'll die. I've been serving him ever since.~ */
  IF ~~ THEN DO ~AddJournalEntry(27214,INFO)
~ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 30.1 31.1 32.1 33.1 34.1 35.1 37.0 40.1
  SAY #27154 /* ~I'm sorry I was unpleasant to you when we met. I try not to get too attached to those I'm forced to bring here. You understand, right?~ */
  IF ~~ THEN REPLY #27215 /* ~How many others have come through here?~ */ GOTO 39
  IF ~~ THEN REPLY #27216 /* ~Right. May I look at the goods you've collected?~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #27217 /* ~Thank you for telling us. Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #27155 /* ~Over the years, there have been hundreds. You're the first to open the gates to the keep, though. *sigh* I hope you can lift the curse from this damned place.~ */
  IF ~~ THEN REPLY #27216 /* ~Right. May I look at the goods you've collected?~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #27217 /* ~Thank you for telling us. Farewell, Hobart.~ */ EXIT
END

IF ~~ THEN BEGIN 40 // from: 33.0
  SAY #27156 /* ~Well, I'm no coward, but then again I'm no orc-wit either. I don't know how it is where you come from, but where I'm from, a halfling would have to have raisins in his braincase to traffic with spirits.~ */
  IF ~~ THEN REPLY #27222 /* ~So what did you do?~ */ GOTO 34
  IF ~~ THEN REPLY #27188 /* ~I've heard enough. Farewell, Hobart.~ */ GOTO 38
END

IF WEIGHT #4 ~  GlobalGT("Master_Quest","GLOBAL",2)
Global("Hobart_Keep","GLOBAL",1)
~ THEN BEGIN 41 // from:
  SAY #27134 /* ~Don't you have enough to do in the rest of this gods-forsaken place than pester me?~ */
  IF ~  Global("Know_Hobart_Store","GLOBAL",1)
~ THEN REPLY #27159 /* ~Could I look at some of the things you've found? Would you be interested in trading?~ */ DO ~StartStore("Hobart",LastTalkedToBy)
~ EXIT
  IF ~  Global("Know_Hobart_Store","GLOBAL",0)
~ THEN REPLY #3153 /* ~What is this place?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 23
  IF ~  Global("Know_Hobart_Store","GLOBAL",0)
~ THEN REPLY #27161 /* ~How did you find this place, Hobart?~ */ DO ~SetGlobal("Know_Hobart_Store","GLOBAL",1)
~ GOTO 24
  IF ~~ THEN REPLY #27162 /* ~Sorry to bother you, Hobart. Farewell.~ */ EXIT
END
