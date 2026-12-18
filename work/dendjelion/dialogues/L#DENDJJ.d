BEGIN L#DENDJJ
BEGIN L#DNBG
BEGIN L#DNNC

CHAIN IF ~NumTimesTalkedTo(0)~ THEN L#DNNC nec.d
@0 /* Death! Death to the living, by Myrkul's decree! No rest, never rest, only rage and hatred! */
== L#DENDJJ IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @1 /* Never knew a Myrkulite who wasn't a step away from mad. This one's gone plenty of steps further than that. */
== L#DNNC @2 /* You! Living ones! You too will know the elegy of the unliving! Myrkul take you! */
DO ~Enemy()~ EXIT

CHAIN IF ~NumTimesTalkedTo(0)~ THEN L#DNBG bg.d
@3 /* MALFUS! Taste steel, coward, and may your pathetic life be consumed by Bhaal's endless hunger... what?! */
== L#DENDJJ IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @4 /* Still lookin' for his enemy right as he turns back to flesh. I can respect that, heh. */
== L#DNBG @5 /* What is this?! Who are you, and where is my hated enemy? Are you, too, servants of that wretched Myrkulite Malfus? */
END
+ ~Dead("L#DNNC")~ + @6 /* Malfus has been destroyed. I did the deed. */ EXTERN L#DNBG bg.d.1
++ @7 /* Calm down. You were turned to stone, and I restored you. */ EXTERN L#DNBG bg.d.2
++ @8 /* I have gone through the effort of reversing your petrification, and I expect a reward. */ EXTERN L#DNBG bg.d.2

CHAIN L#DNBG bg.d.1
@9 /* I see. Thank you for slaying the heretic. */
EXTERN L#DNBG bg.d.3

CHAIN L#DNBG bg.d.2
@10 /* Petrified, was I? Damn him! He would even deny me my rightful place in death at the Lord of Murder's side! */
EXTERN L#DNBG bg.d.3

CHAIN L#DNBG bg.d.3
@11 /* You have done a great deed in restoring me, and you will be rewarded, stranger. Oh, yes... I will bestow upon you the greatest reward I can offer. That is, the gift of my lord Bhaal, patron of death and slaughter! */
== L#DNBG IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @12 /* But what is this I see? One of you wears my lord's symbol. What is your name, halfling? Do you whisper the name of our master with each murder, each blessing of death? */
== L#DENDJJ IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @13 /* Name's Dendjelion. Can't say I do much of the whisperin' crap, but I send plenty to Bhaal just the same. Sadly, since you're about to try an' kill us, you'll have to be next. Nothin' personal, brother. */
== L#DNBG IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @14 /* Ha! You hold true to the spirit of our faith, if nothing else. Very well, Dendjelion, servant of Bhaal. May whomever is sent to our lord's realm be bestowed with the greatest honor they have ever known! */
== L#DENDJJ IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @15 /* Yeah, yeah, honor. You can have all of that an' then some. I like livin', thanks. */
== L#DNBG @16 /* Behold the power of Bhaal's most unholy servant, fools! */
DO ~StartCutSceneMode()
	Enemy()
	CreateCreatureEffect("l#dnwi","spraised",[2990.1087],SW)
	CreateCreatureEffect("l#dnwi","spraised",[3080.1042],SW)
	CreateCreatureEffect("l#dnwi","spraised",[2583.1089],SE)
	CreateCreatureEffect("l#dnwi","spraised",[2455.1244],E)
	CreateCreatureEffect("l#dnwi","spraised",[2660.1260],NE)
	Wait(2)
	EndCutSceneMode()~ EXIT

EXTEND_BOTTOM DEDION 16 #1
+ ~Global("L#DendjelionStatue","GLOBAL",1)
Global("L#DendjelionStatueKnowStory","GLOBAL",0)~ + @17 /* Can you tell me anything about the statue by the shoreside? */ DO ~SetGlobal("L#DendjelionStatueKnowStory","GLOBAL",1)~ + d.statue.1
+ ~Global("L#DendjelionStatue","GLOBAL",1)
Global("L#DendjelionStatueKnowStory","GLOBAL",1)~ + @18 /* Can you tell me the story of Karakus again? */ + d.statue.1
END

CHAIN DEDION d.statue.1
@19 /* Ah. *cough* The monument to the insanity of zealotry. */
== DEDION @20 /* That statue was present before my inhabitation of this isle, but from the... tales I have been told by the native spirits, it is the petrified form of a most wretched man... one known as Karakus, servant of Bhaal. */
== L#DENDJJ IF ~IsValidForPartyDialog("L#DENDJELION")~ THEN @21 /* Servant of Bhaal, eh? Now you've got me interested. */
== DEDION @22 /* Many years ago, Karakus and his arch-enemy, the necromancer Malfus—who served Myrkul, Lord of Bones—fought a battle to the death here on the isle. The spirits were *cough* greatly angered, further fueled by the unholy servants using their dark powers to forcibly command them to fight the two's petty feuds. */
= @23 /* After a long-fought battle, Karakus was *cough* able to slay Malfus, but the necromancer uttered a final curse with his dying breath, turning him into stone. His statue has been there, where you discovered him, ever since. */
= @24 /* His enemy, Malfus, suffered an even worse fate. For his transgressions against the spirits, his own spirit has been cursed to remain on this isle, underground, unable to ever leave or find rest. I have *cough* encountered his shade here in the past, and he has caused me no end of annoyance. */
= @25 /* Regardless, their fate serves as a lesson for all—keep your living affairs separated from the dead, lest you become one of them. */
END
++ @26 /* Can you restore Karakus to flesh? */ + d.statue.2
++ @27 /* I see. I wanted to ask something else. */ + d.statue.3

CHAIN DEDION d.statue.2
@28 /* That would be most unwise. Blackguards *cough* are not known for their gratitude, and servants of Bhaal, less so. But I could not stop you from attempting it, should you have the power. */
= @29 /* In any case, I unfortunately *cough* lack the resources to perform the necessary magic. I have little need for scrolls of Stone to Flesh here. Perhaps, if you found the remains of Malfus, who was a mage of no small ability... though he will doubtlessly be guarding his remaining bones. */
= @30 /* Otherwise, your other option would be seek aid from another arcanist elsewhere. It is no concern of mine. */
COPY_TRANS DEDION 16

CHAIN DEDION d.statue.3
@31 /* Ask. *cough* I still have life left in me. */
COPY_TRANS DEDION 16

EXTEND_TOP DKIERAN2 1 
+ ~Global("L#DendjelionStatue","GLOBAL",1)
Global("L#DendjelionStatueKnowStory","GLOBAL",1)
Global("Know_Mirror_Door","GLOBAL",2)~ + @32 /* Do you have any scrolls of Stone to Flesh, by any chance? */ DO ~SetGlobal("L#DendjelionStatueKnowStory","GLOBAL",2)~ EXTERN DKIERAN2 d.statue.4
END

CHAIN DKIERAN2 d.statue.4
@33 /* As a matter of fact, I do. Some acquaintance's transmutation magic gone awry, I presume? ...Never mind. I don't need to know. Here, take it. */
DO ~GiveItemCreate("scrlpet",LastTalkedToBy,1,0,0)~
END
++ @34 /* Thank you. There's something else I wanted to ask. */ + 1
++ @35 /* I'll put it to good use. Farewell. */ EXIT

////AreaCheck("L#UF11") [DENDJELION]

CHAIN IF ~Global("L#DendjelionL#UF11","GLOBAL",1)~ THEN L#DENDJJ UF13.00
@36 /* A man gettin' down with a winter wolf? Ha! Never seen that one before. Hey, <PLAYER1>! Take a look at this paintin'! You tell me that ain't the most amazin' thing you've ever seen! */
END
IF~~THEN REPLY @37 /* I... don't think that's what they're doing, Dendjelion. */ EXTERN L#DENDJJ UF13.01
IF~~THEN REPLY @38 /* This is someone's culture we're looking at. Please stop heckling it. */ EXTERN L#DENDJJ UF13.02
IF~~THEN REPLY @39 /* Ugh. Can't. Unsee. I wish I still thought they were just hunting. */ EXTERN L#DENDJJ UF13.03
IF~~THEN REPLY @40 /* Leave your observations to yourself. We're not here on a tourist trip. */ EXTERN L#DENDJJ UF13.04

CHAIN L#DENDJJ UF13.01
@41 /* You don't see it? Maybe you ain't lookin' from the right place, heh. Try standin' where I'm at. */
EXTERN L#DENDJJ UF13.05

CHAIN L#DENDJJ UF13.02
@42 /* You're not allowed to find someone's culture entertainin' where you come from? Never mind that I'm not even tryin' to heckle it. I think it's a damn good paintin', if that makes you feel better. */
EXTERN L#DENDJJ UF13.05

CHAIN L#DENDJJ UF13.03
@43 /* I thought that too, at first. It looked like he was just brandishin' a stick, but now... well, he's still brandishin' a stick, if you get what I mean. */
EXTERN L#DENDJJ UF13.05

CHAIN L#DENDJJ UF13.05
@44 /* If we can believe these pictures, these people weren't pushovers when it came to fightin' and doin' impressive business. Not 'impressive' as in the wolf thing... well, maybe you need a special kind of guts to go for that. */
==L#DENDJJ @45 /* Over there I saw some lady, and weird creatures I've never seen, and somethin' that looked like a festival or celebration, but this one over here really caught my eye. These people set up a nice, friendly trap for... I think it's a pack of bears with some of the biggest damn teeth I've ever seen. And again, there—are those snow wyrms? */
END
IF~~THEN REPLY @46 /* I'm afraid we can't just take these paintings at face value. */ EXTERN L#DENDJJ UF13.06
IF~~THEN REPLY @47 /* That does look impressive. */ EXTERN L#DENDJJ UF13.07
IF~~THEN REPLY @48 /* Enough. I don't have time to marvel at past events. */ EXTERN L#DENDJJ UF13.04

CHAIN L#DENDJJ UF13.06
@49 /* You think? Nah, I'm sure some of these had to have really happened. People don't just make this crap up. */
EXTERN L#DENDJJ UF13.08

CHAIN L#DENDJJ UF13.07
@50 /* Right? It's a shame we can't find a couple of these people to share a drink with. The stories they could tell us! Bears with massive teeth, wyrms, and... well, I wouldn't say no to how that bit o' fun with the wolf went down. */
==L#DENDJJ @51 /* Then again, they wouldn't really know the worth of a good drink, would they? I guess I'd have to teach them. I'd teach them a *lot*. */
END
IF~~THEN REPLY @52 /* Maybe drinking is how they ended up drawing these surreal paintings. */ EXTERN L#DENDJJ UF13.09
IF~~THEN REPLY @53 /* That's enough, Dendjelion. We can't just stand about all day. */ EXTERN L#DENDJJ UF13.04

CHAIN L#DENDJJ UF13.08
@54 /* You're a real stick-in-the-mud sometimes, <PLAYER1>, you know that? You could do with a sense of wonder now and again. */
END
IF~~THEN REPLY @55 /* Maybe you're right. I'd like to meet one of these people if only to separate the fact from the fiction. Maybe some of their wicked tales are true after all—even that one of the giant shrimp there. */ EXTERN L#DENDJJ UF13.09
IF~~THEN REPLY @56 /* Unfortunately, I prefer to keep my feet on the ground than walk around with my head in the clouds. Now shut up and get moving. */ EXTERN L#DENDJJ UF13.04

CHAIN L#DENDJJ UF13.04
@57 /* Ugh, fine. */
DO ~SetGlobal("L#DendjelionL#UF11","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ UF13.09
@58 /* Ha! Now I'm even more interested in meeting one for real, so thanks for that. */
DO ~SetGlobal("L#DendjelionL#UF11","GLOBAL",2)~ EXIT

////DENDJELION x KULDAHAR (has chimera)

CHAIN IF ~Global("L#DendjelionL#KUCHH","GLOBAL",1)~ THEN L#DENDJJ CHIMERADEAD.00
@59 /* Hah! Take those chopped heads, build a pillar with them and it's gonna be taller than me. */
==L#DENDJJ @60 /* Oh, killin' things so much bigger than I feels so damn good. */
END
IF~~THEN REPLY @61 /* Why? */ EXTERN L#DENDJJ CHIMERADEAD.01
IF~~THEN REPLY @62 /* We don't have time for this. Let's move on. */ EXTERN L#DENDJJ CHIMERADEAD.02

CHAIN L#DENDJJ CHIMERADEAD.01
@63 /* Eh? I don't know. Maybe I just like the sound they make when I kick their corpse afterward. I just like it, that's all. It ain't hard to get it, hmm? */
==L#DENDJJ @64 /* That chimera... there was somethin' more to that creature. Or... to that fight. Knowin' there are three heads that can munch on your head gives this... thrill I never knew before! */
END
IF~~THEN REPLY @65 /* I suppose it's normal. It's like passing a... really deadly test. */ EXTERN L#DENDJJ CHIMERADEAD.03
IF~~THEN REPLY @66 /* There's nothing unusual about it, I guess. It's a bit like marking territory. */ EXTERN L#DENDJJ CHIMERADEAD.04
IF~~THEN REPLY @67 /* You know what? Whatever. We should move on. */ EXTERN L#DENDJJ CHIMERADEAD.02
IF~~THEN REPLY @68 /* That is so true! Hah. */ EXTERN L#DENDJJ CHIMERADEAD.05
IF~~THEN REPLY @69 /* Maybe. I don't know. I'm mostly glad the work is done. */ EXTERN L#DENDJJ CHIMERADEAD.06

CHAIN L#DENDJJ CHIMERADEAD.03
@70 /* Test? Huh, maybe. Whatever that was I did damn good. */
==L#DENDJJ @71 /* Anyway, we should move on. Let's show everyone what we've got! I wish I could keep one of those bloody things. */
DO ~SetGlobal("L#DendjelionL#KUCHH","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ CHIMERADEAD.04
@72 /* So like pissin'? Haha, true! In a way, of course. It's not like I'm takin' my thing out and literally markin' that gorge and all that snow. */
==L#DENDJJ @73 /* ...on the other hand... */
==L#DENDJJ @74 /* Nah. Just jokin'. Let's go. Let's take those heads to the man that sent us here. */
DO ~SetGlobal("L#DendjelionL#KUCHH","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ CHIMERADEAD.05
@75 /* We agree then! Good! */
==L#DENDJJ @76 /* Anyway, let's take those heads to the man that sent us here. */
DO ~SetGlobal("L#DendjelionL#KUCHH","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ CHIMERADEAD.06
@77 /* Well, I hope you know it's not all 'bout work. It's also fun and showin' everyone we're not some week team, but damn fighters. */
==L#DENDJJ @78 /* Come now. Let's take those heads to the man that sent us here. */
DO ~SetGlobal("L#DendjelionL#KUCHH","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ CHIMERADEAD.02
@79 /* Erh... fine. */
DO ~SetGlobal("L#DendjelionL#KUCHH","GLOBAL",2)~ EXIT

////Dendjelion x Skineater (corpse)

CHAIN IF ~Global("L#DendjelionL#TS10","GLOBAL",1)~ THEN L#DENDJJ SKINEATER.00
@80 /* Oi! Look at that poor fella! Hah... Well... I'm not sure if I'll ever learn to make that expression he's makin'. He must have been screamin' when somethin' or someone got him. */
END
IF~~THEN REPLY @81 /* Dendjelion, please... Could you stop mocking the dead? */ EXTERN L#DENDJJ SKINEATER.01
IF~~THEN REPLY @82 /* I don't think your normal face is far from what he's showing us. You're not a beauty, you know that, right? */ EXTERN L#DENDJJ SKINEATER.02
IF~~THEN REPLY @83 /* Please, we need to move! Now. */ EXTERN L#DENDJJ SKINEATER.03

CHAIN L#DENDJJ SKINEATER.01
@84 /* Why? I don't mind if they mock me back, haha! */
EXTERN L#DENDJJ SKINEATER.04

CHAIN L#DENDJJ SKINEATER.02
@85 /* What? I'm a fuckin' Miss Decency, don't you know? */
EXTERN L#DENDJJ SKINEATER.04

CHAIN L#DENDJJ SKINEATER.04
@86 /* Anyway, I think this place is damn charmin', and the more corpses we're goin' to find, the richer we're gonna be. */
==L#DENDJJ @87 /* Each of those fools must have had at least a few gold pieces. And whatever kind of monster we're going to find at the end of that... bushy maze, it also may have somethin' precious in its hideout. */
==L#DENDJJ @88 /* I'm damn happy we took this job. */
DO ~SetGlobal("L#DendjelionL#TS10","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ SKINEATER.03
@89 /* Yeah yeah... Whatever. */
DO ~SetGlobal("L#DendjelionL#TS10","GLOBAL",2)~ EXIT


////CDSCALE - PartyHasItem("CDSCALE") [DENDJELION]

CHAIN IF ~Global("L#DendjelionCDSCALE","GLOBAL",1)~ THEN L#DENDJJ ff.cdscale.00
@90 /* Haha! Looks like that un-livin' dragon bitch we carved those scales from just went and turned into somethin' a bit more portable, eh? Imagine the look on her face if she knew! */
DO ~IncrementGlobal("L#DendjelionCDSCALE","GLOBAL",1)~
==L#DENDJJ @91 /* I'm sure she's seethin' wherever she is right now. Somebody put the thing on! That'll piss her off even more! */
EXIT

//CLAW OF KAZGAROTH (LavaIt-IWD)

CHAIN IF ~Global("L#DendjelionKazgoroth","GLOBAL",1)~ THEN L#DENDJJ KAZG.00
@92 /* The claw of Kazgaroth, eh? I think I recognize it. */
DO ~IncrementGlobal("L#DendjelionKazgoroth","GLOBAL",1)~
END
IF~~THEN REPLY @93 /* You know what this thing is? */ EXTERN L#DENDJJ KAZG.01
IF~~THEN REPLY @94 /* This thing creeps me out... let's not talk about it. */ EXTERN L#DENDJJ KAZG.02

CHAIN L#DENDJJ KAZG.01
@95 /* Yeah, I do. If I'm not wrong, it's the severed claw of a deadly beast—the dreaded Kazgaroth. */
==L#DENDJJ @96 /* Priests call it a beast of pure evil whose existence opposes the balance. A wretched monster that just... tears things apart, leaving nothing but torn flesh and mists of blood in its trail. I didn't even need to make things up—that's exactly how gory the tales are, heh. */
==L#DENDJJ @97 /* And I'll just add that it was quite close to Bhaal... heheheh. I'm not goin' to bore you with spooky bedtime stories now, but you wouldn't sleep easily with Kazgaroth's eyes on you, let me put it that way. */
==L#DENDJJ @98 /* You'd get nightmares... maybe lose your mind. And definitely your dignity, once you piss your breeches. Hahaha! */
END
IF~~THEN REPLY @99 /* And this is really the claw of that beast? */ EXTERN L#DENDJJ KAZG.03
IF~~THEN REPLY @100 /* Ugh, way to make a severed claw even more disgusting and bizarre than it already is. */ EXTERN L#DENDJJ KAZG.04
IF~~THEN REPLY @101 /* That's more detail than I needed. I'm putting it away. */ EXTERN L#DENDJJ KAZG.02

CHAIN L#DENDJJ KAZG.03
@102 /* It looks like the drawings I've seen, so I reckon it is. */
EXTERN L#DENDJJ KAZG.05

CHAIN L#DENDJJ KAZG.04
@103 /* Ah, quit your whinin'. It's a powerful artifact on its own. Not nearly as powerful as the whole beast, of course, but enough to make it worth your while. */
EXTERN L#DENDJJ KAZG.05

CHAIN L#DENDJJ KAZG.05
@104 /* I know it's weird, but take my word for it. Try wearin' the thing. It'll give you the edge in a fight, even if it doesn't feel good. */
==L#DENDJJ @105 /* I don't know exactly what it might do, but if it's as powerful as I think it is, we have no reason not to use it with how dangerous our quest's gotten. Don't go actin' all squeamish. */
==L#DENDJJ @106 /* Who cares if its ugly if it makes our lives easier? Or just keep it around, I guess. I don't care. C'mon, let's kill something. I'm goin' to get rusty if we keep jabberin'. */
EXIT

CHAIN L#DENDJJ KAZG.02
@107 /* Right. Let's go find somethin' else to kill, heh. */
EXIT

//1ST FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",2)~ THEN  L#DENDJJ 01.00
@108 /* So, you're from that tree-village? */
END
IF~~THEN REPLY @109 /* Kuldahar? No. I joined a group in Easthaven. We were going east when an avalanche--well... it took almost everyone. Luckily, I'm here today. */ EXTERN  L#DENDJJ 01.01
IF~~THEN REPLY @110 /* Well, I'm from everywhere! Wherever I go, I feel at home. Call me a wanderer. A <MANWOMAN> of all the roads. */ EXTERN  L#DENDJJ 01.02
IF~~THEN REPLY @111 /* That's none of your business. */ EXTERN  L#DENDJJ 01.03

CHAIN  L#DENDJJ 01.01
@112 /* Hah! It looks like death was already chewin' you and decided to spit you out the very last moment! And now that smell of yours makes sense. */
END
IF~~THEN REPLY @113 /* Hey! I don't smell! You smell! */ EXTERN  L#DENDJJ 01.04
IF~~THEN REPLY @114 /* Well, you seem to enjoy stories about how someone died. Or almost died. */ EXTERN  L#DENDJJ 01.04

CHAIN  L#DENDJJ 01.04
@115 /* Sure I do. Blame the road. The weather. And everythin' I've seen before I hit the road and ended up in that Kuldahar place. */
EXTERN  L#DENDJJ 01.05

CHAIN  L#DENDJJ 01.02
@116 /* And someone who speaks many words that mean literally nothin'. If you don't want to tell me, that's fine with me. */
EXTERN  L#DENDJJ 01.05

CHAIN  L#DENDJJ 01.05
@117 /* Kuldahar was fine thawin' my ass, but not for anythin' else. Way too quiet and borin'. A tavern, an inn. some temple. Houses among the roots. A big moldy hole, dare I say! */
END
IF~~THEN REPLY @118 /* So, where are you from? Somehow, I doubt you're from Ten Towns. */ EXTERN  L#DENDJJ 01.06
IF~~THEN REPLY @119 /* Look, I don't really care. We should move on. We have work to do. */ EXTERN  L#DENDJJ 01.03

CHAIN  L#DENDJJ 01.06
@120 /* Hah! Westgate, of course! A fine place with all kinds of fun! Wanna risk all your money? You go gamblin'. Wanna get a black eye? You go do some fightin' in the underground clubs. You want some shaggin'? You go and talk with the boys and girls at the port. They're always eager to make some squats with you. */
== L#DENDJJ @121 /* Just make sure they took a bath in the last few days. Unless you want to catch some damn thing. The gods mercifully spared me that pleasure. */
== L#DENDJJ @122 /* That's my Westgate. Alive and wicked all day and all night. */
END
IF~~THEN REPLY @123 /* Sounds like a... thrilling place. */ EXTERN  L#DENDJJ 01.07
IF~~THEN REPLY @124 /* So, that's why you're so wicked yourself. */ EXTERN  L#DENDJJ 01.08
IF~~THEN REPLY @125 /* Whatever. I think I'm done talking now. We should be moving. */ EXTERN  L#DENDJJ 01.03
IF~~THEN REPLY @126 /* Sounds horrible, if I can be honest. */ EXTERN  L#DENDJJ 01.09

CHAIN  L#DENDJJ 01.07
@127 /* Hah! As thrillin' as pulling Bhaal's rock and sack, believe me. */
EXTERN  L#DENDJJ 01.10

CHAIN  L#DENDJJ 01.08
@128 /* Wicked? Hah! Perhaps. It's just as wicked as pulling Bhaal's rock and sack. */ 
EXTERN  L#DENDJJ 01.10

CHAIN  L#DENDJJ 01.09
@129 /* Horrible? I can't disagree more, hah! */
EXTERN  L#DENDJJ 01.10

CHAIN  L#DENDJJ 01.10
@130 /* Many whine about Westgate and its climate. But you never get bored there. You never take your guard down and it makes you better. And all those surprises the place always has for you! Vampires. Wererats. Bloomin' black market. */
== L#DENDJJ @131 /* I miss it already, haha! */
END
IF~~THEN REPLY @132 /* A suitable place for a man with your sense of humor and urges, I can see. */ EXTERN  L#DENDJJ 01.11
IF~~THEN REPLY @133 /* I prefer a different kind of place. Somewhere I would feel safe. Places that aren't like some rusty, broken machine. */ EXTERN  L#DENDJJ 01.12
IF~~THEN REPLY @134 /* It's all a bit sick. I suppose I'd like to end the talk here and just move on, if you don't mind. */ EXTERN  L#DENDJJ 01.03

CHAIN  L#DENDJJ 01.11
@135 /* Perhaps my palate and tongue don't need any fancy tastes. Or maybe they're twisted and bizarre enough to enjoy all the meals they get. */
EXTERN  L#DENDJJ 01.13

CHAIN  L#DENDJJ 01.12
@136 /* It's much more than rusty and broken. It's a pure delight. */
EXTERN  L#DENDJJ 01.13

CHAIN  L#DENDJJ 01.13
@137 /* But don't look at me as if I said somethin' wrong. We all have different tastes, no? */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",3)~ EXIT

CHAIN  L#DENDJJ 01.03
@138 /* Yeah. Whatever. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",3)~ EXIT

//2ND FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",5)~ THEN  L#DENDJJ 02.00
@139 /* Livin' in Westgate isn't as bad as many say it is, you know. */
END
IF~~THEN REPLY @140 /* Oh really? */ EXTERN  L#DENDJJ 02.01
IF~~THEN REPLY @141 /* Well, isn't it also infamous for its corruption? */ EXTERN  L#DENDJJ 02.02
IF~~THEN REPLY @142 /* I don't care. Really. Can we just move on, please? */ EXTERN  L#DENDJJ 02.03

CHAIN  L#DENDJJ 02.01
@143 /* Really. People think it's like a big sewer with horns. */
EXTERN  L#DENDJJ 02.04

CHAIN  L#DENDJJ 02.02
@144 /* It is. That means there's always work. Don't such things make the crime bloom? And when it blooms mercenaries and guards won't be left unemployed. */
EXTERN  L#DENDJJ 02.04

CHAIN  L#DENDJJ 02.04
@145 /* You wouldn't be the first one to judge Westgate, you know. */
END
IF~~THEN REPLY @146 /* I'm not judging it. I'm just saying that living there seems... demanding. You have to keep your senses sharp all the time. Otherwise you may end in the gutter. */ EXTERN  L#DENDJJ 02.05
IF~~THEN REPLY @147 /* How do you describe that city makes me think it's full of suffering, poverty and inequality. Sorry, but those aren't things I can ever support, Dendjelion. */ EXTERN  L#DENDJJ 02.05
IF~~THEN REPLY @148 /* I think you misunderstood me. I have no doubts that Westgate is an exciting place and as a mercenary, I believe that I would indeed have a lot of work out there. */ EXTERN  L#DENDJJ 02.05
IF~~THEN REPLY @149 /* Whatever. I think we should move on. I don't want to talk about it anymore. */ EXTERN  L#DENDJJ 02.03

CHAIN  L#DENDJJ 02.05
@150 /* I would call Westgate a rottin' gem, aye I would. Many see it as poison. A dangerous rot. */
== L#DENDJJ @151 /* But it's still a gem. And my home, heh. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",6)~ EXIT

CHAIN  L#DENDJJ 02.03
@152 /* Fine. If you want us to work, then be a leader and show the way, instead of bein' a slow slug. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",6)~ EXIT

//3RD FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",8)~ THEN  L#DENDJJ 03.00
@153 /* So, what do you know about Bhaal? Hmm? Indulge me. */
END
IF~~THEN REPLY @154 /* He's the feared God of Murder, right? */ EXTERN  L#DENDJJ 03.01
IF~~THEN REPLY @155 /* I don't know much about him, to be honest. */ EXTERN  L#DENDJJ 03.02
IF~~THEN REPLY @156 /* I heard he's fond of smoked salmon. Unless I'm thinking about someone else now. */ EXTERN  L#DENDJJ 03.03
IF~~THEN REPLY @157 /* Go and indulge yourself. I don't have time for this. */ EXTERN  L#DENDJJ 03.04

CHAIN  L#DENDJJ 03.01
@158 /* Aye, he is. */
EXTERN  L#DENDJJ 03.05

CHAIN  L#DENDJJ 03.02
@159 /* Even the basics? You never heard of the Lord of Murders? You must have been hidin' under some rock then. */
EXTERN  L#DENDJJ 03.05

CHAIN  L#DENDJJ 03.03
@160 /* Hah! That's a good one! */
EXTERN  L#DENDJJ 03.05

CHAIN  L#DENDJJ 03.05
@161 /* Bhaal is a powerful one, I'm tellin' you. No wonder many fear his people. Hah! If I only got a single coin for everyone that ran just right after they found out I'm one of his faithful boys. */
== L#DENDJJ @162 /* But there is somethin' I haven't told you. */ 
END
IF~~THEN REPLY @163 /* Yes? */ EXTERN  L#DENDJJ 03.06
IF~~THEN REPLY @164 /* I don't really care. We don't have time for this, let's just move on. */ EXTERN  L#DENDJJ 03.04

CHAIN  L#DENDJJ 03.06
@165 /* I am actually one of Bhaal's Children. */
END
IF~~THEN REPLY @166 /* WHAT?! */ EXTERN  L#DENDJJ 03.07
IF~~THEN REPLY @167 /* But... how? Is that even... possible? */ EXTERN  L#DENDJJ 03.07
IF~~THEN REPLY @168 /* You're joking, right? */ EXTERN  L#DENDJJ 03.07

CHAIN  L#DENDJJ 03.07
@169 /* Hahaha! Just look at your face! Priceless. I'm jokin'. I wanted to see your face, that's all. Heh. */
== L#DENDJJ @170 /* But I'm actually gettin' somewhere with that joke. You know, there is a prophecy by some Alaundo. He believes that Bhaal will make some kids all over the realms and die. Then, the kids will carry his power, bring death and all that fun. */
== L#DENDJJ @171 /* I wish I could witness all that fear, amazement, confusion and fascination they'll bring. 'Cause that's how it's goin' to look, right? */
END
IF~~THEN REPLY @172 /* It's hard to say. I don't exactly know the prophecy or tale or whatever it is. But I guess many won't know how to act. Some people will try to stop them. Fight them directly, perhaps. */ EXTERN  L#DENDJJ 03.08
IF~~THEN REPLY @173 /* I believe those are just bedtime stories. Some tales to scare kids or make them listen to their parents and eat when the kids say they don't want to eat anything. */ EXTERN  L#DENDJJ 03.09
IF~~THEN REPLY @174 /* I don't know and I don't really care. We live here and now, I'd rather focus on important matters, not some old tales told by some geezer. Let's get going. */ EXTERN  L#DENDJJ 03.04

CHAIN  L#DENDJJ 03.08
@175 /* Ah, that's gonna be quite a show, then! All those sibling' fightin' with normal men. All that fear, hatred, and excitement. I already feel aroused, haha. */
EXTERN  L#DENDJJ 03.10

CHAIN  L#DENDJJ 03.09
@176 /* Well, if I had kids, I would surely tell them about Bhaal takin' them if they're not gonna eat their food, hah. If only to have some fun and mess with them. */
== L#DENDJJ @177 /* I would be damn bad father, haha. Good I don't made any bastards yet. */
EXTERN  L#DENDJJ 03.10

CHAIN  L#DENDJJ 03.10
@178 /* But now, let me say that askin' me to join after you were told who I served -- that impressed me. You certainly have your rocks in place. */
END
IF~Gender(Player1,MALE)~THEN REPLY @179 /* Sure I do. */ EXTERN  L#DENDJJ 03.11
IF~Gender(Player1,FEMALE)~THEN REPLY @180 /* I'd like to remind you that I'm a woman. */ EXTERN  L#DENDJJ 03.12
IF~~THEN REPLY @181 /* I need powerful allies and you looked like someone who can handle problems we may need to face. */ EXTERN  L#DENDJJ 03.13
IF~~THEN REPLY @182 /* Well, I like to surround myself with handsome halflings. That's my thing you know. */ EXTERN  L#DENDJJ 03.14
IF~~THEN REPLY @183 /* There are times I wonder if that was a good decision at all. */ EXTERN  L#DENDJJ 03.15
IF~~THEN REPLY @184 /* Whatever. I think we should move on. We have no more time to waste. */ EXTERN  L#DENDJJ 03.04

CHAIN  L#DENDJJ 03.11
@185 /* Hah! Good! Keep then handin'! */
EXTERN  L#DENDJJ 03.16

CHAIN  L#DENDJJ 03.12
@186 /* Nah, women can have rocks too! Perhaps not that literal, but just look at you! You certainly know how to deal with different kind of things! */
EXTERN  L#DENDJJ 03.16

CHAIN  L#DENDJJ 03.13
@187 /* That I can do, good you never had any doubts about it. */
EXTERN  L#DENDJJ 03.16

CHAIN  L#DENDJJ 03.14
@188 /* Haha! You were lucky to find me near that rock them! Not sure if its the height or hairy feet you like, but -- you're welcome. Hahaha. */
EXTERN  L#DENDJJ 03.16

CHAIN  L#DENDJJ 03.15
@189 /* Of course it was. You should remember that. */
EXTERN  L#DENDJJ 03.16

CHAIN  L#DENDJJ 03.16
@190 /* Now, that makes me wonder: how many other maniacs would you let join this group. Or what kind of damn work you are ready to accept. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",9)~ EXIT

CHAIN  L#DENDJJ 03.04
@191 /* Watch out or you'll get borin' as hell. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",9)~ EXIT

//4TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",11)~ THEN  L#DENDJJ 04.00
@192 /* So, what was the first work you've ever accepted, hmm? Carryin' things? Huntin'? Servin' some mossback? */
END
IF~~THEN REPLY @193 /* Yes, actually. I was a servant, but I wanted something more from life than helping some old geezers. */ EXTERN  L#DENDJJ 04.01
IF~~THEN REPLY @194 /* I had to take care of some mice in an old hunting hut near the place I lived. */ EXTERN  L#DENDJJ 04.02
IF~~THEN REPLY @195 /* I was asked to find a lost dog. He run away into the forest and their owners started to worry. */ EXTERN  L#DENDJJ 04.02
IF~~THEN REPLY @196 /* I was helping a mage researching weird frogs. I once had to take care of them when he was away. */ EXTERN  L#DENDJJ 04.02
IF~~THEN REPLY @197 /* I helped to move some boxes in the port. Hard work, but at least my hands arms got bigger and harder. */ EXTERN  L#DENDJJ 04.03
IF~~THEN REPLY @198 /* I can barely remember my old life to be honest. */ EXTERN  L#DENDJJ 04.04
IF~~THEN REPLY @199 /* That's none of your business. We should move on. */ EXTERN  L#DENDJJ 04.05

CHAIN  L#DENDJJ 04.01
@200 /* Good for you! Servin' can be humiliatin'. Especially if you don't even respect those that give you orders. */
EXTERN  L#DENDJJ 04.06

CHAIN  L#DENDJJ 04.02
@201 /* Well, you must be good with animals then. Good. I'll know who to send if we're attacked by some boars or wolves. Maybe you'll find some way of calmin' them down! */
EXTERN  L#DENDJJ 04.06

CHAIN  L#DENDJJ 04.03
@202 /* Fortunate. And healthy. Not to mention people respect signs of physical strength. And they make you look better, eh? */
EXTERN  L#DENDJJ 04.06

CHAIN  L#DENDJJ 04.04
@203 /* A pity. */
EXTERN  L#DENDJJ 04.06

CHAIN  L#DENDJJ 04.06
@204 /* When I was just a kid I was told to fetch something from the port. An old rag. So I went there. It was night. That was when I was there. I found the weird thing. The man who hired me told me to burn it. */
== L#DENDJJ @205 /* Later, I found out that rag was proof that my boss killed a sailor who was stupid enough to mess with some significant people. But I was paid well. */
END
IF~~THEN REPLY @206 /* Sounds horrible. But you needed that money, right? */ EXTERN  L#DENDJJ 04.07
IF~~THEN REPLY @207 /* I hope you spent the coins well. */ EXTERN  L#DENDJJ 04.07
IF~~THEN REPLY @208 /* So, you were scum even when you were still a kid, hmm? */ EXTERN  L#DENDJJ 04.08
IF~~THEN REPLY @209 /* Whatever. Can we move on now? We've got work to do. */ EXTERN  L#DENDJJ 04.05

CHAIN  L#DENDJJ 04.07
@210 /* I bought bread for me and my brother. That idiot got sick but I didn't wanna leave him to die. */
EXTERN  L#DENDJJ 04.09

CHAIN  L#DENDJJ 04.08
@211 /* Yeah, I was scum that had to buy some bread for my sick brother. I always had those sick urges to help him. */
EXTERN  L#DENDJJ 04.09

CHAIN  L#DENDJJ 04.09
@212 /* Now, he's dead anyway. */
END
IF~~THEN REPLY @213 /* You miss him, right? */ EXTERN  L#DENDJJ 04.10
IF~~THEN REPLY @214 /* I bet he would be fine if he knew that picking up a fight in a pub is a bad idea. */ EXTERN  L#DENDJJ 04.11
IF~~THEN REPLY @215 /* I'm sorry, Dendjelion. */ EXTERN  L#DENDJJ 04.12

CHAIN  L#DENDJJ 04.10
@216 /* Miss him? He was soft. He would always get into trouble. And he cared for that damn dog which died just before him... */
== L#DENDJJ @217 /* Yeah, I kinda miss that idiot. */
EXTERN  L#DENDJJ 04.13

CHAIN  L#DENDJJ 04.11
@218 /* Well, he would always do stupid things. And he cared for that dog which died just before he did. That made him even more reckless. */
== L#DENDJJ @219 /* Until the end. */
EXTERN  L#DENDJJ 04.13

CHAIN  L#DENDJJ 04.12
@220 /* Why? You didn't start the fight or got him into trouble. You weren't even there. */
EXTERN  L#DENDJJ 04.13

CHAIN  L#DENDJJ 04.13
@221 /* He got himself killed. He paid the price for not bein' smart enough. Then, things got worse and now, he's gone. */
== L#DENDJJ @222 /* But hey, at least I can hunt that Noon guy. My brother's killer. A funny chain it is, isn't it? My brother killed his brother, so he killed my brother and now, I'm gonna kill him. */
== L#DENDJJ @223 /* I woundn't be a big brother if I left his death like that. Even if he was askin' for all that happened to him. */
END
IF~~THEN REPLY @224 /* Perhaps you should let it go? */ EXTERN  L#DENDJJ 04.14
IF~~THEN REPLY @225 /* While we are quite different on how we perceive life, I really understand why you want to get this Noon. */ EXTERN  L#DENDJJ 04.15
IF~~THEN REPLY @226 /* Well, I'm sure we'll get that Noon guy and the chain will be over. */ EXTERN  L#DENDJJ 04.15
IF~~THEN REPLY @227 /* Eh, can we go now? I think I'm done talking. */ EXTERN  L#DENDJJ 04.05

CHAIN  L#DENDJJ 04.14
@228 /* Nah. And don't even try to convince me. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",12)~ EXIT

CHAIN  L#DENDJJ 04.15
@229 /* Mhm. */
== L#DENDJJ @230 /* Anyway, let's keep movin' before Bhaal will think I got soft. Let's kill some things. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",12)~ EXIT

CHAIN  L#DENDJJ 04.05
@231 /* Fine. If you're that smart, show us the way. Where are we goin' now? */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",12)~ EXIT

//5TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",14)~ THEN  L#DENDJJ 05.00
@232 /* Uh... I thought findin' Noon would take less time. */
END
IF~~THEN REPLY @233 /* Speaking of him - have you known him before the incident? */ EXTERN  L#DENDJJ 05.01
IF~~THEN REPLY @234 /* Patience. We'll find him. That's why we shouldn't slow down now. Come. */ EXTERN  L#DENDJJ 05.02

CHAIN  L#DENDJJ 05.01
@235 /* Incident? Just name it properly - before he killed my brother. No one's goin' to cry or moan and namin' it differently pisses me off. */
== L#DENDJJ @236 /* Yeah, I met him once before it happened. Saw him meet with some fanny man. He returned some paintin' that was stolen from him. All radiant and smilin'. His kind annoy me. */
END
IF~~THEN REPLY @237 /* You mean knights and paladins? */ EXTERN  L#DENDJJ 05.03
IF~~THEN REPLY @238 /* Radiant and smiling? Well, you must hate pregnant women then. */ EXTERN L#DENDJJ 05.03
IF~~THEN REPLY @239 /* We don't have time for this, really. Let's just get going. */ EXTERN  L#DENDJJ 05.02

CHAIN  L#DENDJJ 05.03
@240 /* I mean men who think they're above most things that happen on the streets. Men who think that are kinder, cleaner and better. Ugh. They make me wanna throw up. */
== L#DENDJJ @241 /* I wander where he was when my brother was sick. Or when we had to serve. Or when half of the street burned when the arsonist realized how fond he was of my street. */
== L#DENDJJ @242 /* Then, people like Noon come, return some stolen portrait, throw some coins at the beggars and pretend they saved the world. Pathetic. */
END
IF~~THEN REPLY @243 /* Wel, if he serves Lliira, no wonder he's more fond of portraits and joy, right? */ EXTERN  L#DENDJJ 05.04
IF~~THEN REPLY @244 /* Look, we don't have time for this. I think we should move on. */ EXTERN  L#DENDJJ 05.02

CHAIN  L#DENDJJ 05.04
@245 /* Yeah, okay. Fine. But still, he pisses me off. Pretendin' some joy, stupid dances and festivals are gonna fix things. That they will make people happier. Yeah, maybe for a minute. And next, they'll return to their sad houses, eat crap, shag with people that disgust them so they have a place to live. */
== L#DENDJJ @246 /* Sweet, eh? */
END
IF~~THEN REPLY @247 /* I am not sure where all of this is comming from, Dendjelion. Noon may have killed your brother, but he's not responsible for everything bad that happens. */ EXTERN  L#DENDJJ 05.05
IF~~THEN REPLY @248 /* Well, no wonder you hate him and him-alike. You've seen many things and to be honest, I understand you and why he's making you sick. */ EXTERN  L#DENDJJ 05.06
IF~~THEN REPLY @249 /* Look, I think you're frustrated, because loosing your brother shook you a bit more than you'd like to admit. And because you can't even avenge him properly. */ EXTERN  L#DENDJJ 05.07
IF~~THEN REPLY @250 /* Whatever. I think we should move on now. We have more important things to do than sit and talk. */ EXTERN  L#DENDJJ 05.02

CHAIN  L#DENDJJ 05.05
@251 /* Maybe. */
EXTERN  L#DENDJJ 05.08

CHAIN  L#DENDJJ 05.06
@252 /* Good. */
EXTERN  L#DENDJJ 05.08

CHAIN  L#DENDJJ 05.07
@253 /* You like analyzin' thing, eh? */
EXTERN  L#DENDJJ 05.08

CHAIN  L#DENDJJ 05.08
@254 /* Well, I suppose I told you more than I wanted to. Don't mind that old shagger, I would feel better if I knew where that knighty is hidin'. That's all. */
== L#DENDJJ @255 /* It's gonna be better soon. (grins) And meanwhile, we'll have fun doin' some other work, killin' things here and there. Heh. I suppose it could be worse. */
END
IF~~THEN REPLY @256 /* We'll find Noon, Dendjelion. */ EXTERN  L#DENDJJ 05.09
IF~~THEN REPLY @257 /* I think it would be healthier if you at least partially let it all go. */ EXTERN  L#DENDJJ 05.10
IF~~THEN REPLY @258 /* Great. And now, let's move on. */ EXTERN  L#DENDJJ 05.11

CHAIN  L#DENDJJ 05.09
@259 /* Sure, we'll do. There is no other option. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",15)~ EXIT

CHAIN  L#DENDJJ 05.10
@260 /* No can, <PLAYER1>. No can. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",15)~ EXIT

CHAIN  L#DENDJJ 05.11
@261 /* Fine. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",15)~ EXIT

CHAIN  L#DENDJJ 05.02
@262 /* Ugh... fine. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",15)~ EXIT

//6TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",17)~ THEN  L#DENDJJ 06.00
@263 /* You know what I like about Bhaal's way of solvin' things? It always forces a change, hehe. */
== L#DENDJJ @264 /* No tryin' to change someone's mind. No waitin' for miracles to happen. There is a snap -- and a change is here. Simple. */
END
IF~~THEN REPLY @265 /* But the snap is someone's death. It's not a little price to pay. */ EXTERN  L#DENDJJ 06.01
IF~~THEN REPLY @266 /* Well, there is truth in that. Some changes take way too much time. */ EXTERN  L#DENDJJ 06.02
IF~~THEN REPLY @267 /* We don't have time for this. We should move on. Now. */ EXTERN  L#DENDJJ 06.03

CHAIN  L#DENDJJ 06.01
@268 /* Hah! There is always a price! */
EXTERN  L#DENDJJ 06.04

CHAIN  L#DENDJJ 06.02
@269 /* Aye, they do! And that's when a quick change can actually be a relief, hehe. */
EXTERN  L#DENDJJ 06.04

CHAIN  L#DENDJJ 06.04
@270 /* You never felt that such a solution may be better than others, hmm? Never thought somethin' like: "it's gonna be quick and it will make everythin' so much easier." */
END
IF~~THEN REPLY @271 /* Of course I did. */ EXTERN  L#DENDJJ 06.05
IF~~THEN REPLY @272 /* I have had such thoughts once in a while, but that doesn't mean I have to surrender to them. Thinking something and doing something are two different things. */ EXTERN  L#DENDJJ 06.05
IF~~THEN REPLY @273 /* No, not really. I only consider options that are compatible with my moral code, Dendjelion. */ EXTERN  L#DENDJJ 06.05
IF~~THEN REPLY @274 /* I'm not going to answer that. I'd rather move on. */ EXTERN  L#DENDJJ 06.03

CHAIN  L#DENDJJ 06.05
@275 /* Perhaps next time you should listen to all your thoughts, even the dark ones. Doin' somethin' the easier and faster way isn't that bad. No matter what you do, there will be some consequences anyway. */
END
IF~~THEN REPLY @276 /* Yes, but some consequences are easier to stand than others. */ EXTERN  L#DENDJJ 06.06
IF~~THEN REPLY @277 /* You may be right. I try to follow the rules most of the time. Sometimes, I do what I think is right and I fail anyway. People die and I found out all that carefulness was for nothing. */ EXTERN  L#DENDJJ 06.07
IF~~THEN REPLY @278 /* I don't want to listen anymore about this. We should better move on. */ EXTERN  L#DENDJJ 06.03

CHAIN  L#DENDJJ 06.06
@279 /* Yeah, maybe. But you're makin' your life harder and harder. At some point you're gonna crack. If not because of dark thoughts, then under your own expectations. */
== L#DENDJJ @280 /* Really. I'm not tryin' to tempt you into becomin' someone like me, movin' to Westgate, chase some knighties, but perhaps you are pushin' yourself to hard sometimes, eh? */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",18)~ EXIT

CHAIN  L#DENDJJ 06.07
@281 /* Just an idea I thought you may wanna think over. */
== L#DENDJJ @282 /* You know, perhaps you are pushin' yourself too hard sometimes, eh? Think about it. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",18)~ EXIT

CHAIN  L#DENDJJ 06.03
@283 /* Ah, and suddenly you have an urgent thing to focus on, eh? Fine. Let's move on. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",18)~ EXIT

//7TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",20)~ THEN  L#DENDJJ 07.00
@284 /* You must wonder how such a nice guy like myself found someone who would teach me about Bhaal, hmm? I can tell you - unless you have better things to do. */
END
IF~~THEN REPLY @285 /* I was wondering how that happened, to be honest. */ EXTERN  L#DENDJJ 07.01
IF~~THEN REPLY @286 /* Actually, you're right and I DO have better things to do. I hope you get what I mean. */ EXTERN  L#DENDJJ 07.02

CHAIN  L#DENDJJ 07.01
@287 /* It was still in Westgate. I met this half-orc. I promised to keep his name for myself. Not a charmin' type, but he knew things. And he had books about the Lord of Murder. He said he would let me take a look at them if I helped him with a thing or two. */
END
IF~~THEN REPLY @288 /* What did he tell you to do? */ EXTERN  L#DENDJJ 07.04
IF~~THEN REPLY @289 /* I presume it was something more complex than cleaning his chambers, yes? */ EXTERN  L#DENDJJ 07.03
IF~~THEN REPLY @290 /* Look, I understand you like sharing things, but I have no time for this. I hope you understand what I'm saying. */ EXTERN  L#DENDJJ 07.02

CHAIN  L#DENDJJ 07.03
@291 /* Hah! Somethin' much more complex, yeah! */
EXTERN  L#DENDJJ 07.04

CHAIN  L#DENDJJ 07.04
@292 /* I had to prove that I wasn't some softie. That I was able to make a sacrifice when needed or risk my own life. Luckily, it was more abour risk than sacrifice as I found out later. */
== L#DENDJJ @293 /* There was this priest of Sune. He was stayin' in Westgate, but after a few days he would move on to... somewhere. I don't remember. The thing is that he had somethin' the half-orc wanted. A special gem that had to be destroyed. But the priest had two loyal members of the Order of the Ruby Rose with him. */
== L#DENDJJ @294 /* As you probably guessed, I had to get the gem. I put drugs in the wine so the Order members weren't even able to hold their weapons properly. Then, I got to the priest and... well, I took the gem. But not without a fight. I still have a scar on my armpit -- see? He stabbed me with a damn butter knife, hah. Good hair covers it. Butter knife... not the best kind of scar to shine with, I say. */
== L#DENDJJ @295 /* But I ran, locked him away in his own chamber. He never found out who I was, the half-orc got the gem, I could study the book. */
== L#DENDJJ @296 /* Then, I learned more and more. And I realized it's kinda my thing. I considered determinism my poison and I saw it in the dogma. Killin' has consequences, but they - as I may have mentioned before - cause other things to happen. Good things. Bad things. All kinds of things. */
== L#DENDJJ @297 /* My damn brother is proof of it, I guess. Anyway, when the half-orc left, he gave me few less valuable scrolls. So I read more. I had to kill to survive anyway, so... */
== L#DENDJJ @298 /* I suppose you can imagine how it went from there. I would also tell my brother about Bhaal. It was fun. But he was skilled in another kind of art. Just as shady. */
== L#DENDJJ @299 /* You know what happened to him, you know why I left Westgate. So yeah. Now, I'm here. */
END
IF~~THEN REPLY @300 /* Sometimes, I wonder if it's your own fault who you have become. */ EXTERN  L#DENDJJ 07.05
IF~~THEN REPLY @301 /* It's a bit of a sad story, to be honest. I think there's a lot of grief and bitterness in it, you know. You had to do all kinds of things to survive. */ EXTERN  L#DENDJJ 07.06
IF~~THEN REPLY @302 /* It's a nice story. Hah, perhaps you should write a book one day. When you are old and wrinkled. */ EXTERN  L#DENDJJ 07.07
IF~~THEN REPLY @303 /* Gods, you bored me to death. I'm done talking. I just want to move on. Really. Now. Get it? */ EXTERN  L#DENDJJ 07.02

CHAIN  L#DENDJJ 07.05
@304 /* Hah! Of course it is! Consequences, remember? I killed. I took things. Drugged people. I deserve this life, heh. And it's fine with me. */
EXTERN  L#DENDJJ 07.08

CHAIN  L#DENDJJ 07.06
@305 /* Well, we all do everythin' we can to survive, no? I appreciate it, but I do not need sympathy. It's not why I told you my story. */
EXTERN  L#DENDJJ 07.08

CHAIN  L#DENDJJ 07.07
@306 /* Nah, I don't think I'm gonna live long enough to get wrinkled, haha. With my style of life? Not gonna happen. */
EXTERN  L#DENDJJ 07.08

CHAIN  L#DENDJJ 07.08
@307 /* Speakin' about where we are now and about consequences - still thinkin' about those guys that ended up under the snow? Did you do it because of them? You could just... leave. Go somewhere else, no? */
END
IF~~THEN REPLY @308 /* I still do. And... perhaps that's indeed why I can't leave all of that and go somewhere else. */ EXTERN  L#DENDJJ 07.09
IF~~THEN REPLY @309 /* No. I don't really care what happened, I barely remember them. I'm still here because of gold, fame, and all that magic I can get and use. */ EXTERN  L#DENDJJ 07.10
IF~~THEN REPLY @310 /* I do think about them sometimes, but they're not the reason why I do what I do. I have my own reasons. */ EXTERN  L#DENDJJ 07.10
IF~~THEN REPLY @311 /* Oh, you mean Hrothgar and the rest of the band. I never cared much about them to be honest. I do it because I feel like doing so. */ EXTERN  L#DENDJJ 07.10
IF~~THEN REPLY @312 /* I do all of that in their names. Yes. I didn't want that initiative to die with them. */ EXTERN  L#DENDJJ 07.09
IF~~THEN REPLY @313 /* That's a personal question. I don't want to answer it. I would rather move on. Understood? */ EXTERN  L#DENDJJ 07.02

CHAIN  L#DENDJJ 07.09
@314 /* I see. Well, I think it would be better if you were doin' things for your own good rather than becomin' what someone else wanted', but hey -- it's your life. */
EXTERN  L#DENDJJ 07.11

CHAIN  L#DENDJJ 07.10
@315 /* I see. Well, it's good you have some business in it. 'Cause you have, right? That's how I understand what you said. */
EXTERN  L#DENDJJ 07.11

CHAIN  L#DENDJJ 07.11
@316 /* Anyway, I suppose we shared enough time for just one break. If it's gonna turn even more personal now, I may need to change my pants and the other ones have a hole in them. So, yeah, let's not get too soft and huggish and just move on now, eh? */
==L#DENDJJ @317 /* Also, I wouldn't like Bhaal to get jealous! I heard he can be a rapacious god, haha. */ 
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",21)~ EXIT

CHAIN  L#DENDJJ 07.02
@318 /* Yeah, I get it. For Bhaal's sack, you got kinda boring, you know? */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",21)~ EXIT

//8TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",23) Gender(Player1,MALE)~ THEN  L#DENDJJ 08.00m
@319 /* Hey! You have some pants? Mine got totally ripped and I need spare ones! I saw your bulge, at least I'll have some space there for my own gear, haha. */
END
IF~~THEN REPLY @320 /* This one question made me feel so uncomfortable on so many levels, that it's even hard to count them. */ EXTERN  L#DENDJJ 08.01
IF~~THEN REPLY @321 /* Eww! That's not really hygenic. And really, really, really wrong. Seriously, you can't be asking this for real. */ EXTERN  L#DENDJJ 08.01
IF~~THEN REPLY @322 /* Sure. But I've got only some used one. Wanna give them a try? */ EXTERN  L#DENDJJ 08.02
IF~~THEN REPLY @323 /* Ugh, just stow it. It's not funny. Go away and bother someone else. */ EXTERN  L#DENDJJ 08.03

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",23) !Gender(Player1,MALE)~ THEN  L#DENDJJ 08.00f
@324 /* Hey! You have some pants? Mine got totally ripped and I need spare ones! You don't have the same gear I do, but I'll think of how to to deal with it, haha. */
END
IF~~THEN REPLY @320 /* This one question made me feel so uncomfortable on so many levels, that it's even hard to count them. */ EXTERN  L#DENDJJ 08.01
IF~~THEN REPLY @325 /* Eww! That's not really hygenic. And really really really wrong. Seriously, you can't be asking this for real. */ EXTERN  L#DENDJJ 08.01
IF~~THEN REPLY @322 /* Sure. But I've got only some used one. Wanna give them a try? */ EXTERN  L#DENDJJ 08.02
IF~~THEN REPLY @323 /* Ugh, just stow it. It's not funny. Go away and bother someone else. */ EXTERN  L#DENDJJ 08.03

CHAIN  L#DENDJJ 08.01
@326 /* Hahaha! */
EXTERN  L#DENDJJ 08.04

CHAIN  L#DENDJJ 08.02
@327 /* What?! You'd--share... hahaha! A true fiend, I say! */
EXTERN  L#DENDJJ 08.04

CHAIN  L#DENDJJ 08.04
@328 /* I'm just messin' with you. Sorry, but I'm used to my own pants, haha. Lasted fashion in Westhavian. Anyway, I thought I would lighten the mood. We've been in some serious stuff and while I like murder, it looks like you want to beat Bhaal's personal score, heh. Not that I think it's wrong, it's fine. But so much work means sore muscles, right? */
END
IF~~THEN REPLY @329 /* I know what you mean. Things have been tense lately. */ EXTERN  L#DENDJJ 08.05
IF~~THEN REPLY @330 /* It's our work, I'd say. At least we'll get some proper fame and most probably as much gold as we'll be able to hold. */ EXTERN  L#DENDJJ 08.06
IF~~THEN REPLY @331 /* Sometimes I wish I could take a day off. Take a bath. Eat whatever I want. Simple things, but certainly something you may miss when fighting monster in some dens forgotten by most. */ EXTERN  L#DENDJJ 08.05
IF~~THEN REPLY @332 /* Ugh, you know, it's all very nice, but I'm not in the mood for talks. So... go away. Please. */ EXTERN  L#DENDJJ 08.03

CHAIN  L#DENDJJ 08.05
@333 /* Well, let's hope we'll have some breaks to enjoy simple pleasures and then, get back to work - with all our powers ready for anythin' that is yet to come. Heh. */
EXTERN  L#DENDJJ 08.07

CHAIN  L#DENDJJ 08.06
@334 /* Ah. Fame. Gold. Everything for a fine dose of killin'. Music for ears, I say. */
EXTERN  L#DENDJJ 08.07

CHAIN  L#DENDJJ 08.07
@335 /* Anyway, we joked a bit. Teased and exchanged some thoughts. It's time to get back to work now, right? */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",24)~ EXIT

CHAIN  L#DENDJJ 08.03
@336 /* Oh, aren't you sweet and kind? If you wanna get back to work already, then sure. Your choice! */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",24)~ EXIT

//9TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",26)~ THEN  L#DENDJJ 09.00
@337 /* You ever thought how you're gonna leave this world? */
END
IF~~THEN REPLY @338 /* Yes, actually I did. */ EXTERN  L#DENDJJ 09.01
IF~~THEN REPLY @339 /* No, not really. I never thought about it. */ EXTERN  L#DENDJJ 09.02
IF~~THEN REPLY @340 /* That's not something we're gonna talk about. It's better for us to move on. */ EXTERN  L#DENDJJ 09.03

CHAIN  L#DENDJJ 09.01
@341 /* Good! Haha, it means you're better than most. People are usually afraid of their own end. Softies. */
EXTERN  L#DENDJJ 09.04

CHAIN  L#DENDJJ 09.02
@342 /* Really? Hah, I'm always amazed by those who never thought about how it all may end. But we can change that, right? */
EXTERN  L#DENDJJ 09.04

CHAIN  L#DENDJJ 09.04
@343 /* So, you can see where we are now. You saw some horrors, right? Some bodies here and there. Undead. A pinch of doom. Is there anythin' here tied with how you're gonna leave the stage? */
END
IF~~THEN REPLY @344 /* I think I'll actually die in peace. In my bed. Quite contrary to my everyday life, right? */ EXTERN  L#DENDJJ 09.05
IF~~THEN REPLY @345 /* Hmm, I think I'll die on the battlefield. With some powerful creatures perhaps. Or a horde of demons. Undead, perhaps. */ EXTERN  L#DENDJJ 09.06
IF~~THEN REPLY @346 /* Well, I think I'll die in some stupid accident. I'll fall onto something sharp. It would be ironic, right? Fighting hoardes, being killed by a... bucket of forks, or somethin' like that. */ EXTERN  L#DENDJJ 09.07
IF~~THEN REPLY @347 /* If I were to guess, I would say I would die from some unusual disease. I always catch a cold or the flu. Perhaps, I'll get something more deadly somewhere in future. */ EXTERN  L#DENDJJ 09.08
IF~~THEN REPLY @348 /* I'll be assassinated, of course! And people will cry after me. Perhaps all nearby lands will mourn! */ EXTERN  L#DENDJJ 09.09
IF~~THEN REPLY @349 /* You know, I really don't want to talk about this. I want to get going. */ EXTERN  L#DENDJJ 09.03

CHAIN  L#DENDJJ 09.05
@350 /* Hah. Well. Borin' and fun in the same time. Borin' because... well, it's not really spectacular. On the other hand, though, fun. To fight hoardes and die of old age or somethin' normal like that. Heh. */
EXTERN  L#DENDJJ 09.10

CHAIN  L#DENDJJ 09.06
@351 /* Hah, I like it. It wouldn't be a borin' way to go, I say. */
EXTERN  L#DENDJJ 09.10

CHAIN  L#DENDJJ 09.07
@352 /* Hahaha! Well, I'd love to see those faces when they are told that a hero died by a set of cutlery! Hah! */
EXTERN  L#DENDJJ 09.10

CHAIN  L#DENDJJ 09.08
@353 /* Huh. Grim. I like it. But hey, if you ever suffer from somethin' like that and you want me to ease your pain, just let me know. It's not like I don't know mercy. Would do that for a fair leader like you. */
EXTERN  L#DENDJJ 09.10

CHAIN  L#DENDJJ 09.09
@354 /* Hah. Well, I bet EVERYONE would cry. I would! Hehe. */
EXTERN  L#DENDJJ 09.10 

CHAIN  L#DENDJJ 09.10
@355 /* I think I will die in a painful way. In a long fight. Or I'll bleed myself to death. Somethin' like that. */
END
IF~~THEN REPLY @356 /* That's not very... optimistic. */ EXTERN  L#DENDJJ 09.10x
IF~~THEN REPLY @357 /* Why do you think so? */ EXTERN  L#DENDJJ 09.10x

CHAIN  L#DENDJJ 09.10x
@358 /* Well, that's how my sort of people die, no? Westhavian. The bad guy. Killer. */
END
IF~~THEN REPLY @359 /* It looks as if you were ready for it already. */ EXTERN  L#DENDJJ 09.11
IF~~THEN REPLY @360 /* I... think I'd rather move on. I'm done talking about this. */ EXTERN  L#DENDJJ 09.03
IF~~THEN REPLY @361 /* I bet it won't be that bad. */ EXTERN  L#DENDJJ 09.12

CHAIN  L#DENDJJ 09.11
@362 /* And that's somethin' bad? At least I won't be taken by surprise. */
EXTERN  L#DENDJJ 09.13

CHAIN  L#DENDJJ 09.12
@363 /* Of course it will. Don't get me wrong, but I'm kinda certain of it. */
EXTERN  L#DENDJJ 09.13

CHAIN  L#DENDJJ 09.13
@364 /* But it doesn't mean it's not how it should be. I messed with this life quite a bit! Hah. I bet many are gonna remember me. */
== L#DENDJJ @365 /* And others like me will come, doing equally messed up things. And life will go on, heh. */
END
IF~~THEN REPLY @366 /* Sometimes, I don't get where you are getting all those ideas from, Dendjelion. */ EXTERN  L#DENDJJ 09.14
IF~~THEN REPLY @367 /* It's the same with both good and bad guys, right? */ EXTERN  L#DENDJJ 09.15
IF~~THEN REPLY @368 /* I... think we should move on. I'm done talking about death. */ EXTERN  L#DENDJJ 09.03

CHAIN  L#DENDJJ 09.14
@369 /* Neither do I. Maybe I'm mad or something, hehe... */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",27)~ EXIT

CHAIN  L#DENDJJ 09.15
@370 /* And that's the funny part. Heh. In the end, it doesn't make a difference. */
== L#DENDJJ @371 /* It's time to move on, isn't it? Come. There are things to do. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",27)~ EXIT

CHAIN  L#DENDJJ 09.03
@372 /* Mhm. Fine. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",27)~ EXIT

//10TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",29)~ THEN  L#DENDJJ 10.00
@373 /* So, you like my symbol? I carved it myself. */
END
IF~~THEN REPLY @374 /* It's a bit... grim, to be honest. */ EXTERN  L#DENDJJ 10.01
IF~~THEN REPLY @375 /* Really? Well, it must have took you a while. I can see quite a number of details here. */ EXTERN  L#DENDJJ 10.02
IF~~THEN REPLY @376 /* Uhm, no. Such things aren't really my cup of tea, to be honest. Also, it looks kinda dark. */ EXTERN  L#DENDJJ 10.01
IF~~THEN REPLY @377 /* It looks quite good, I must say. */ EXTERN  L#DENDJJ 10.02
IF~~THEN REPLY @378 /* I don't really care. Can we just move on? */ EXTERN  L#DENDJJ 10.03

CHAIN  L#DENDJJ 10.01
@379 /* Well, did you expect it to be nice and bright? It's a symbol of God of Murder, for... Bhaal's sake. */
EXTERN  L#DENDJJ 10.04

CHAIN  L#DENDJJ 10.02
@380 /* It looks like you can appreciate fine woodwork, heh. Good to know. */
EXTERN  L#DENDJJ 10.04

CHAIN  L#DENDJJ 10.04
@381 /* It took me a few days to make it. Then, I had it enchanted. It cost me a fortune, I'm tellin' you! But it was worth it. It saved me a couple of times. */
END
IF~~THEN REPLY @382 /* I can imagine. Sometimes it's not about sharp swords and plate armors, but about tricks and aces hidden in the sleeves. */ EXTERN  L#DENDJJ 10.05
IF~~THEN REPLY @383 /* That's all very nice, but I think we should better get going. */ EXTERN  L#DENDJJ 10.03

CHAIN  L#DENDJJ 10.05
@384 /* Hah, true. It ain't a huge discovery, but that's certainly true. */
== L#DENDJJ @385 /* But you know, I am thinkin' fondly on all that time I had to spend on makin' that little wooden beauty. And all those cuts and splinters... hah. Good times. */
END
IF~~THEN REPLY @386 /* Could you tell me more about how it was created? */ EXTERN  L#DENDJJ 10.06
IF~~THEN REPLY @387 /* So you like carving? Is that some... hobby of yours? */ EXTERN  L#DENDJJ 10.07
IF~~THEN REPLY @388 /* Let's just get moving... I don't have time to spend on talking about some stupid trinkets. */ EXTERN  L#DENDJJ 10.03

CHAIN  L#DENDJJ 10.06
@389 /* Sure. I guess I can. It all started when I found out I REALLY like carvin'. */
EXTERN  L#DENDJJ 10.08

CHAIN  L#DENDJJ 10.07
@390 /* Yeah. I suppose I can call it like that. */
EXTERN  L#DENDJJ 10.08

CHAIN  L#DENDJJ 10.08
@391 /* Maybe you'll find it hard to believe, but when I was new to the mercenary thing, there were times I had to wait DAYS before anyone would decide to hire me. You know, it's not hard to find someone to handle dirty work in Westgate. Before different kinds of work I would carve. */
== L#DENDJJ @392 /* I started with wooden daggers, then I made other small objects. When I read the texts on Bhaal, I decided to give this symbol a try. Well, not that exact one. This is the thirteenth version of it, haha! */
== L#DENDJJ @393 /* It took me a lot of time and practice, but then I made this thing. Then I made it even better, enhanced it and paid other priest of Bhaal to do some spellish stuff with it. */
== L#DENDJJ @394 /* It took patience. A hard lesson, but it helped me. You know, to gather thoughts. Decided I like it. Carvin'. Bhaal. Dirty work. */
END
IF~~THEN REPLY @395 /* The more I talk to you, the more I think your life has little to do with impulsive decision. */ EXTERN  L#DENDJJ 10.09
IF~~THEN REPLY @396 /* Yet another boring story of yours. I should have expected that. */ EXTERN  L#DENDJJ 10.03

CHAIN  L#DENDJJ 10.09
@397 /* Well, I had quite a few of those, too! But not all of them. */
== L#DENDJJ @398 /* Many of them were my choices. Like the one to stay alive. */
== L#DENDJJ @399 /* Anyway, I think we should move on now. It's gettin' cold. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",30)~ EXIT

CHAIN  L#DENDJJ 10.03
@400 /* You want to move on already, eh? Fine then... */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",30)~ EXIT

//11TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",32)~ THEN  L#DENDJJ 11.00
@401 /* Would you like to see Westgate one day? We talked about this place, but never about you goin' there! I think there is a chance you'd like it! */
END
IF~~THEN REPLY @402 /* Not a big one, though... */ EXTERN  L#DENDJJ 11.01
IF~~THEN REPLY @403 /* Well, sure. I would be quite glad to see some other place than Ten Towns and the whole Icewind Dale. And I think I'm done with all that ice and snow. */ EXTERN  L#DENDJJ 11.02
IF~~THEN REPLY @404 /* I'm not sure Westgate is a place for someone like me, to be honest. */ EXTERN  L#DENDJJ 11.01
IF~~THEN REPLY @405 /* Heh, perhaps I should see it with my own eyes. Check if all those stories you tell me have any truth to them. */ EXTERN  L#DENDJJ 11.02
IF~~THEN REPLY @406 /* I don't really care about Westgate. Can we go now? */ EXTERN  L#DENDJJ 11.03

CHAIN  L#DENDJJ 11.01
@407 /* Nah, I'll try to keep the optimism here and assume there are some parts of it you could actually like with asses. Not the prettiest part, but there are some you like to look at, hahaha. */
EXTERN  L#DENDJJ 11.04

CHAIN  L#DENDJJ 11.02
@408 /* Ah, Westgate has that weird charm...! Sick and smelly charm, haha. */
EXTERN  L#DENDJJ 11.04

CHAIN  L#DENDJJ 11.04
@409 /* If you ever go there, I will show you places many Westhavians never heard of themselves. Peculiar places. Illegal places. Legal places with illegal stuff. Illegal places with... legal stuff. Any combination you want. */
== L#DENDJJ @410 /* I am rarely a host and - I promise I won't force you to make any sacrifices to Bhaal for those couple of nights at my place. Well, unless you'll feel like givin' some sacrifices, but that's all up to you. */
END
IF~~THEN REPLY @411 /* Not sure why are you planning all of this already... */ EXTERN L#DENDJJ 11.05
IF~~THEN REPLY @412 /* What makes you think I'd stay with you or that we'll keep seeing each other once we're done with our work here? */ EXTERN  L#DENDJJ 11.05
IF~~THEN REPLY @413 /* You know what? I think I'll pass. We are too busy for all that crap. */ EXTERN  L#DENDJJ 11.03

CHAIN  L#DENDJJ 11.05
@414 /* Well, because you wouldn't just forget about your pal? I said - you don't need to kill anyone. Consider it like a... visitin' your grandma. Just with more drinkin', fightin' and everythin'. WAY more drinkin'. Unless your grandma is an addict or somethin'. I wouldn't judge. Just makin' it all clear. */
== L#DENDJJ @415 /* Jokes aside - I kinda got used to you bein' around. And keepin' in contact with people I successfully worked with is what I do. I think, because you're gonna be the first one on the list. But I kinda feel <PLAYER1> is a fine way to start such a list. */
END
IF~~THEN REPLY @416 /* Somehow I feel you are - in a really weird way - asking me if I'd like to work with you when all of this is over. */ EXTERN  L#DENDJJ 11.06
IF~~THEN REPLY @417 /* Whatever. I think I'm done with all of that crap and I'd rather move on. Now. */ EXTERN  L#DENDJJ 11.03

CHAIN  L#DENDJJ 11.06
@418 /* And wouldn't that be temptin'? */
END
IF~~THEN REPLY @419 /* Maybe. Let's discuss it when our work for Ten Towns is done, hmm? */ EXTERN  L#DENDJJ 11.07
IF~~THEN REPLY @420 /* No. Really. */ EXTERN  L#DENDJJ 11.03

CHAIN  L#DENDJJ 11.07
@421 /* Ha! I knew it. Fine, let's get back to that once we are completely done with all that ice, undead things and whatever is hidin' under all that white crap. */
== L#DENDJJ @422 /* Come now, comrade! Before we get rusty or somethin'. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",33)~ EXIT

CHAIN  L#DENDJJ 11.03
@423 /* Perhaps you're no fun after all. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",33)~ EXIT

//12TH FRIENDSHIP

CHAIN IF ~Global("L#DendjelionFriendshipTalk","GLOBAL",35)~ THEN  L#DENDJJ 12.00
@424 /* One more thing I didn't mention before, you know. */
END
IF~~THEN REPLY @163 /* Yes? */ EXTERN  L#DENDJJ 12.01
IF~~THEN REPLY @425 /* Oh, just stow it already. */ EXTERN  L#DENDJJ 12.02

CHAIN  L#DENDJJ 12.01
@426 /* You're fine, you know. Much better than I thought you were gonna be. */
END
IF~~THEN REPLY @427 /* Hah. Well, you're not so bad yourself, Dendjelion. */ EXTERN  L#DENDJJ 12.03
IF~~THEN REPLY @428 /* Whatever. I don't really care what you think, to be honest. */ EXTERN  L#DENDJJ 12.02

CHAIN  L#DENDJJ 12.03
@429 /* Hah. Well, I thought I would keep it short. But you know - you like talkin'. You like killin'. I bet you would share a bottle of gin if I felt like drinkin' to our work. What else should a halfling expect from a companion, eh? All in all, you are a good one. You know. */
== L#DENDJJ @430 /* I think you know. */
END
IF~~THEN REPLY @431 /* ...Friend? */ EXTERN  L#DENDJJ 12.04
IF~Gender(Player1,MALE)~THEN REPLY @432 /* ...Man? */ EXTERN  L#DENDJJ 12.04
IF~Gender(Player1,FEMALE)~ THEN REPLY @433 /* ...Woman? */ EXTERN  L#DENDJJ 12.04
IF~~THEN REPLY @434 /* Heh. I know what you mean. */ EXTERN  L#DENDJJ 12.05
IF~~THEN REPLY @435 /* Whatever. You're really getting on my nerves. */ EXTERN  L#DENDJJ 12.02

CHAIN  L#DENDJJ 12.04
@436 /* Yeah. */
EXTERN  L#DENDJJ 12.06

CHAIN  L#DENDJJ 12.05
@252 /* Good. */
EXTERN  L#DENDJJ 12.06

CHAIN  L#DENDJJ 12.06
@437 /* Eh, I think I'm gettin' way too soft, though! But I thought I owed you those damn words. You know, in case someone gutted me or smashed my head before I could say that under an influence. It would be much easier with some gin, hah. */
== L#DENDJJ @438 /* Anyway, I think I'm done bein a softie now so... let's just move on. Fine? Before I think I'm makin' an idiot of myself. */
== L#DENDJJ @439 /* Come! What are we waitin' for! Let's gut some creeps! Hehe. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",36)~ EXIT

CHAIN  L#DENDJJ 12.02
@440 /* Oh, how sweet of you. You know what? Go fuck yourself. */
DO ~SetGlobal("L#DendjelionFriendshipTalk","GLOBAL",36)~ EXIT

//AFTER DEATH

CHAIN IF ~Global("L#DendjelionDied","GLOBAL",2)~ THEN  L#DENDJJ AD.00
@441 /* Ugh... what... happend. For Bhaal's--rocks... Argh... */
END
IF~~THEN REPLY @442 /* You were dead, but you're back. */ EXTERN  L#DENDJJ AD.01

CHAIN  L#DENDJJ AD.01
@443 /* Crap... I... always thought the worst part of dyin' is bein' dead. Now... I think that... gettin' back is equally as GREAT... */
END
IF~~THEN REPLY @444 /* Well, I thought a blackguard would be a bit tougher. Get your things together, at least worms won't dine on you. */ EXTERN  L#DENDJJ AD.02
IF~~THEN REPLY @445 /* Heh, I bet it's going to get a bit better as soon as you get some air, drink some water. Perhaps we'll brew something so you can regenerate. */ EXTERN  L#DENDJJ AD.03

CHAIN  L#DENDJJ AD.02
@446 /* Well, I would choke, of that I am sure. */
EXTERN  L#DENDJJ AD.04

CHAIN  L#DENDJJ AD.03
@447 /* Brew? Uh, just... give me some gin already. */
EXTERN  L#DENDJJ AD.04

CHAIN  L#DENDJJ AD.04
@448 /* I think I need to walk it off or somethin'... */
END
IF~~THEN REPLY @449 /* Heh, sure. Let's move on. */ EXTERN  L#DENDJJ AD.05
IF~~THEN REPLY @450 /* Fine, but let me know if you need a break. */ EXTERN  L#DENDJJ AD.06

CHAIN  L#DENDJJ AD.05
@451 /* Great... */
DO ~SetGlobal("L#DendjelionDied","GLOBAL",3)~ EXIT

CHAIN  L#DENDJJ AD.06
@452 /* Nah... maybe in a moment. First a deep breath. Then I'll take a piss. And then we can make a stop. */
DO ~SetGlobal("L#DendjelionDied","GLOBAL",3)~ EXIT

//DRUNK

CHAIN IF ~Global("L#DendjelionDrunk","GLOBAL",1)~ THEN  L#DENDJJ DRUNK.00
@453 /* Hah... Well, and now this world seems sooo much... better! Bit swirlish and... quick. But way... better! */
== L#DENDJJ @454 /* It's been a while since I've been that drunk... Don't mind me! Will... adapt! In a second. Well... maybe two, hah. */
END
IF~~THEN REPLY @455 /* Well, a drunk halfling with a sword. I'm not sure if that's what I needed today. */ EXTERN  L#DENDJJ DRUNK.01
IF~~THEN REPLY @456 /* It looks like I have one cheerful blackguard now! Maybe I should sell some tickets for that show! */ EXTERN  L#DENDJJ DRUNK.02

CHAIN  L#DENDJJ DRUNK.01
@457 /* Oh, of course that's--that's what you needed! Hah! Who wouldn't! */
EXTERN  L#DENDJJ DRUNK.03

CHAIN  L#DENDJJ DRUNK.02
@458 /* If you make them pay... make the price high! Haha! Higher than me, that's for sure...! Hahaha! */
EXTERN  L#DENDJJ DRUNK.03

CHAIN  L#DENDJJ DRUNK.03
@459 /* You know... it's good we found some time... for fun. Life isn't just about... work. Right...? Heh. */
END
IF~~THEN REPLY @460 /* I suppose it's not. */ EXTERN  L#DENDJJ DRUNK.04
IF~~THEN REPLY @461 /* You are embarassing yourself, Dendjelion. */ EXTERN  L#DENDJJ DRUNK.05

CHAIN  L#DENDJJ DRUNK.04
@462 /* R-right! */
EXTERN  L#DENDJJ DRUNK.06

CHAIN  L#DENDJJ DRUNK.05
@463 /* What?! Oh, don't be a softie! There's... nothing bad about... having a drink. Once or twice in a WHILE. */
EXTERN  L#DENDJJ DRUNK.06

CHAIN  L#DENDJJ DRUNK.06
@464 /* If you ever want to... have a drink... I am ready to be your guy. We can go together! It's... better that way. */
== L#DENDJJ @465 /* And... if we get into trouble... huh... at least there will be two of us! And two people in trouble...  is better than one! Twice as fun...! Hahaha! */
== L#DENDJJ @466 /* Now... let's have a short walk. I may need some air... and walking... perhaps somethin' to eat. */
DO ~SetGlobal("L#DendjelionDrunk","GLOBAL",2)~ EXIT

//MYRKUL

CHAIN IF ~Global("L#DendjelionMyrkul","GLOBAL",1)~ THEN  L#DENDJJ MYRKUL.00
@467 /* Well, it looks like Myrkul threw quite a merry bunch in here... Hah. That old geezer. Wonder what else is hidin' in these tombs. */
== L#DENDJJ @468 /* We should definitely check it out, hehe. */
DO ~SetGlobal("L#DendjelionMyrkul","GLOBAL",2)~ EXIT

//EXPANSION 1: AR9500

CHAIN IF ~Global("L#DendjelionAR9500","GLOBAL",1)~ THEN  L#DENDJJ FROST.00
@469 /* Well, yet another place that will do anythin' to freeze my damn ass off! You really know how to find the damnest of places, <PLAYER1>. */
END
IF~~THEN REPLY @470 /* Little Bhaalist is unhappy! Come on, Dendjelion, it's not that bad. And we're here for a reason, you know. */ EXTERN  L#DENDJJ FROST.01
IF~~THEN REPLY @471 /* We both know it could be worse, Dendjelion. I am sorry we don't work in nicer places, I'd like it too, but... at least we usually find something nice for ourselves under the snow. Some lost swords. Magic rigns and pendants. You know they're worth a lot of gold. */ EXTERN  L#DENDJJ FROST.01

CHAIN  L#DENDJJ FROST.01
@472 /* Eh... I like weird shit-holes, but when I see a new one, I kinda feel the North has nothing else to offer. Don't you think that? */
== L#DENDJJ @473 /* Where are the big gamblin'-houses? Where are the brothels? Theatres where you can throw old veggies at half-drunk actors? Here it's just snow, snow, snow, snow -- oh, look! Some ice! And then, snow again. */
END
IF~~THEN REPLY @474 /* I miss some places we don't see up north. */ EXTERN  L#DENDJJ FROST.02
IF~~THEN REPLY @475 /* You know, if we don't want to freeze off our asses - how do you put it - we should better move on. Come. */ EXTERN  L#DENDJJ FROST.03

CHAIN  L#DENDJJ FROST.02
@476 /* I've got my personal pick, but let's hear what you actually miss. Hmm? */
END
IF~~THEN REPLY @477 /* Well, since you mentioned it... a brothel would be nice. Not just because of its plesantries, but because it's always a good place to get some information. */ EXTERN  L#DENDJJ FROST.03x
IF~~THEN REPLY @478 /* Oh, I would kill for a bath-house. Getting all that dirt and sweat off me, relax in some warm waters, and perhaps, enjoy a nice talk without the threat of being attacked... */ EXTERN  L#DENDJJ FROST.04
IF~~THEN REPLY @479 /* A theatre would be nice, but only a good one. With some nice plays, professional actors and a well-prepared scenography. It would be a nice change. */ EXTERN  L#DENDJJ FROST.05
IF~~THEN REPLY @480 /* Gambling can give you some thrill. Well, it can also ruin your life, but I think I can hold the beast inside and not lose everything I have. So... some gamblin-house, a casino sounds alright. */ EXTERN  L#DENDJJ FROST.06
IF~~THEN REPLY @481 /* I miss big promenades with all kinds of shops and goods. Food, swords, books, and perfume. Such places are always filled with stuff to enjoy with all your senses. */ EXTERN  L#DENDJJ FROST.06
IF~~THEN REPLY @482 /* A huge library where I could spend time and read old texts. Perhaps find out about things no one has heard about in centuries. I'd really like that. */ EXTERN  L#DENDJJ FROST.06
IF~~THEN REPLY @483 /* That's probably not what you expected, but I would like to see a proper temple. Perhaps, pray a bit. */ EXTERN  L#DENDJJ FROST.07
IF~~THEN REPLY @484 /* I don't know. Can't we just move on? */ EXTERN  L#DENDJJ FROST.03

CHAIN  L#DENDJJ FROST.03x
@485 /* Hah. Yeah. I am SO SURE you would go there to "gather information", haha. But yeah, it sounds good. */
EXTERN  L#DENDJJ FROST.08

CHAIN  L#DENDJJ FROST.04
@486 /* Hehe, and that would also be a chance to look at some nice, naked bodies, eh? I bet you thought about that. It indeed sounds nice, hah. */
EXTERN  L#DENDJJ FROST.08

CHAIN  L#DENDJJ FROST.05
@487 /* If that's what you like. Sure. Why not. */
EXTERN  L#DENDJJ FROST.08

CHAIN  L#DENDJJ FROST.06
@488 /* Sounds good to me. Heh. */
EXTERN  L#DENDJJ FROST.08

CHAIN  L#DENDJJ FROST.07
@489 /* Doesn't sound like a lot of fun, but hey - your choice! */
EXTERN  L#DENDJJ FROST.08

CHAIN  L#DENDJJ FROST.08
@490 /* Well, I would like to visit a distillery. I have a specific one in mind, in Westgate, obviously. We would go there with my brother and his damn dog, talk, and drink a bit. And actually see how strong the drinks are made, hah. */
== L#DENDJJ @491 /* But today, any distillery would do. To relax. Feel that smell. Talk about shit. */
END
IF~~THEN REPLY @492 /* Well, that's something I would enjoy myself. */ EXTERN  L#DENDJJ FROST.09
IF~~THEN REPLY @493 /* Isn't a distillery a bit like a... factory, or something like that. It's not usually open for people, I think. */ EXTERN  L#DENDJJ FROST.10
IF~~THEN REPLY @494 /* You know, I think I'd rather move on now. Before that wind freezes our butts off, how you put it. */ EXTERN  L#DENDJJ FROST.03

CHAIN  L#DENDJJ FROST.09
@495 /* Who wouldn't? */
EXTERN  L#DENDJJ FROST.11

CHAIN  L#DENDJJ FROST.10
@496 /* Yeah and that's the nice part. You don't have to bother yourself with some damn youngsters drinkin' for the first time. It's just you, the barrels, and your companion. */
== L#DENDJJ @497 /* ...and a small bribe to make the guard stay out for the night, but that's not a big problem. */
EXTERN  L#DENDJJ FROST.11

CHAIN  L#DENDJJ FROST.11
@498 /* Ah, memories. Anyway, I suppose we should move on now. Otherwise, we may freeze to death. */
== L#DENDJJ @499 /* Come, let's keep thinkin' about better places and deal with this... icy nightmare as soon as possible, eh? */
DO ~SetGlobal("L#DendjelionAR9500","GLOBAL",2)~ EXIT

CHAIN  L#DENDJJ FROST.03
@500 /* Fine, fine... */
DO ~SetGlobal("L#DendjelionAR9500","GLOBAL",2)~ EXIT

//EXPANSION 2: AR9713

CHAIN IF ~Global("L#DendjelionAR9713","GLOBAL",1)~ THEN  L#DENDJJ PLACE.00
@501 /* Hah, that looks like a place Bhaalists would eagely meet and do... well, the usual stuff, hehe. */
END
IF~~THEN REPLY @502 /* You surely pick quite dark places, but on the other hand... they probably match your sacrifices and rites. */ EXTERN  L#DENDJJ PLACE.01
IF~~THEN REPLY @503 /* I don't even want to hear what things you and your people would do in such a place. */ EXTERN  L#DENDJJ PLACE.02
IF~~THEN REPLY @504 /* We don't have time for this. Let's just move on. */ EXTERN  L#DENDJJ PLACE.03

CHAIN  L#DENDJJ PLACE.01
@505 /* Because they're the best and they don't lure commoners. You don't have to waste your time on throwin' them out. Most of them aren't even worthy of bein' a sacrifice. */ 
EXTERN  L#DENDJJ PLACE.04

CHAIN  L#DENDJJ PLACE.02
@506 /* We would bake biscuits, and what else, hmm? Haha. */
EXTERN  L#DENDJJ PLACE.04

CHAIN  L#DENDJJ PLACE.04
@507 /* That place isn't bad. The problem is that gettin' here would be troublesome. */
== L#DENDJJ @508 /* Sayin' that, let's investigate what's exactly here and move on. */
DO ~SetGlobal("L#DendjelionAR9713","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ PLACE.03
@509 /* Fine... Damn you, sometimes you're no fun. */
DO ~SetGlobal("L#DendjelionAR9713","GLOBAL",2)~ EXIT

//FINAL 

CHAIN IF ~Global("L#DendjelionFinal","GLOBAL",1)~ THEN  L#DENDJJ FINAL.00
@510 /* So, it looks like we're almost there! Hah, I can smell the diabolical sweat all over the place! Hah, I bet it's gonna be quite a fight! */
END
IF~~THEN REPLY @511 /* Aren't you afraid? */ EXTERN  L#DENDJJ FINAL.01
IF~~THEN REPLY @512 /* Well, it's surely going to be fun. That fight awaiting us. */ EXTERN  L#DENDJJ FINAL.01

CHAIN  L#DENDJJ FINAL.01
@513 /* It's gonna be fine. Probably lots of smashin' and crushin'. Probably some fire or other damn arcane stuff. Hah, perhaps he's gonna call for help! Hopefully, he'll get the good lookin' ones. At least we could look at some hot stuff when savin' this damn world. */
== L#DENDJJ @514 /* ...I can't believe I'm doin' this... but if everyone's gone, taken by some devils or demons, how will I get the weekly sacrifice to Bhaal? So... I suppose he'll forgive me for doin' something "good" first. */
END
IF~~THEN REPLY @515 /* No matter happens, it was nice working with you. */ EXTERN  L#DENDJJ FINAL.02
IF~~THEN REPLY @516 /* Okay, let's just go and finish this. */ EXTERN  L#DENDJJ FINAL.03

CHAIN  L#DENDJJ FINAL.02
@517 /* Hah! Sure it was. But don't pretend that dyin' is an option. We're winnin' this and having a feast later on! Perhaps even an orgy, haha. Well, I'm havin' one, that's for sure. I damn deserve it. */
== L#DENDJJ @518 /* You may join in, if you want, hehe. But first things first. Some slayin' will be a fine introduction for further fun. */
== L#DENDJJ @519 /* Come. I got horny already. Let's deal with that son of a bitch. */
DO ~SetGlobal("L#DendjelionFinal","GLOBAL",2)~ EXIT

CHAIN  L#DENDJJ FINAL.03
@520 /* Fine. On we go. */
DO ~SetGlobal("L#DendjelionFinal","GLOBAL",2)~ EXIT

// BHAAL'S BUTCHERY

CHAIN IF ~Global("L#DendjelionSword","GLOBAL",1)~ THEN L#DENDJJ SWORDBHAAL.00
@521 /* Ha, now that's somethin'! Look at how sharp this damn blade is! You wouldn't object to lettin' me play with it, would you? */
END
IF~~THEN REPLY @522 /* That dull, grey sword? It doesn't seem that impressive. */ EXTERN L#DENDJJ SWORDBHAAL.01
IF~~THEN REPLY @523 /* Go ahead. Have fun. */ EXTERN L#DENDJJ SWORDBHAAL.02

CHAIN L#DENDJJ SWORDBHAAL.01
@524 /* You don't see it, eh? Look at the crossguard. See that skull? */
==L#DENDJJ @525 /* This is a weapon made by Bhaalists, <PLAYER1>. My type of people. Oh, it's thirsty, alright. Thirsty for blood. I'm sure it'll feel fine in my hands. And even finer when I stab it into the guts of the next thing we fight. */
==L#DENDJJ @526 /* From everything I've heard from my clergy, this must be the sword known as Bhaal's Butchery. I ain't big on lore, but even I've heard enough tales to know about this beauty. Heard it was lost to this world, but here it is. */
==L#DENDJJ @527 /* Guess we now know what happened to the champion who was wieldin' it, eh? */
END
IF~~THEN REPLY @528 /* I suppose that makes you the next champion of Bhaal. */ EXTERN L#DENDJJ SWORDBHAAL.CHAMP
IF~~THEN REPLY @529 /* Those kinds of legends are often wrong. */ EXTERN L#DENDJJ SWORDBHAAL.03
IF~~THEN REPLY @530 /* That's enough. You can use it if you want, but I don't have to hear about it. */ EXTERN L#DENDJJ SWORDBHAAL.02

CHAIN L#DENDJJ SWORDBHAAL.02
@531 /* Right, right. I was plannin' on usin' it regardless of what you said, anyhow. Let's get goin. I'm itchin' to give this blade a try. */
DO ~~ EXIT

CHAIN L#DENDJJ SWORDBHAAL.CHAMP
@532 /* Eh? Yeah, sure. I just like killin' things, so it suits me fine as long as I don't have to keep screamin' "my lord Bhaal" like that bastard. */
EXTERN L#DENDJJ SWORDBHAAL.03

CHAIN L#DENDJJ SWORDBHAAL.03
@533 /* You know, just havin' this mighty blade in my hand, holdin' it, it's arousin' in a way. */
END
IF~~THEN REPLY @534 /* I... did not need to know that. */ EXTERN L#DENDJJ SWORDBHAAL.04
IF~~THEN REPLY @535 /* That's all it takes to turn you on? */ EXTERN L#DENDJJ SWORDBHAAL.04
IF~GlobalGT("L#DendjelionSexActive","GLOBAL",5)~THEN REPLY @536 /* Well, we could always take care of that... one way or another. */ DO ~SetGlobal("L#DendjelionSwordSex","GLOBAL",1)~ EXTERN L#DENDJJ SWORDBHAAL.05
IF~~THEN REPLY @537 /* Stop it. Do whatever you like with the blade, just stop talking about it. */ EXTERN L#DENDJJ SWORDBHAAL.02

CHAIN L#DENDJJ SWORDBHAAL.04
@538 /* What can I say? I'm into some weird things. */
EXTERN L#DENDJJ SWORDBHAAL.06

CHAIN L#DENDJJ SWORDBHAAL.05
@539 /* Oh, it turned you on, too? Or are you always ready? Haha. I don't really care and sure, let's have fun! Once we stop, that is. */
EXTERN L#DENDJJ SWORDBHAAL.06

CHAIN L#DENDJJ SWORDBHAAL.06
@540 /* Anyways, about the sword... it's powerful, I'll tell you that much. The priestly tales say that it could threaten the world, and even life itself... hell if I know what that means, but if it means it's good a killin', that's good enough for me. */
==L#DENDJJ @541 /* They say this blade's flames are fueled by Bhaal's desire for murder. Killin' keeps it sharp and fuels its power, like oil for a lamp, more or less. */
==L#DENDJJ @542 /* We'll see if the legends hold up soon enough. I'll be the one to test it, and I'll be the one to test it, if you dont mind. */
==L#DENDJJ IF ~Global("L#DendjelionSwordSex","GLOBAL",1)~ THEN @543 /* And if you're still willin' to go for a round or two in bed, we can get to that whenever we rest. Better not wait too long, though, cause I'm already startin' to get antsy. Heh. */
EXIT

//DANDJELION HAS THE SWORD IN HIS HANDS AND SWORD1 TALK HAPPENED

CHAIN IF ~Global("L#DendjelionSword","GLOBAL",3)~ THEN L#DENDJJ SWORDBHAAL2.00
@544 /* Oh yes, now that was satisfyin'! This blade's just as good as I thought it was. Damn! */
DO ~IncrementGlobal("L#DendjelionSword","GLOBAL",1)~
END
IF~!GlobalGT("L#DendjelionSexActive","GLOBAL",5)~THEN REPLY @545 /* You're very excited. Guess that battle really got the blood pumping. */ EXTERN L#DENDJJ SWORDBHAAL2.01
IF~GlobalGT("L#DendjelionSexActive","GLOBAL",5)~THEN REPLY @545 /* You're very excited. Guess that battle really got the blood pumping. */ EXTERN L#DENDJJ SWORDBHAAL2.01.1
IF~~THEN REPLY @546 /* Not bad. Let's go find someone else to try it on. */ EXTERN L#DENDJJ SWORDBHAAL2.02

CHAIN L#DENDJJ SWORDBHAAL2.01
@547 /* You know, people always think I'm an ungrateful bastard who doesn't appreciate anythin', but they just don't know me. I do appreciate that you let me use this sword. */
END
IF~~THEN REPLY @548 /* You're welcome. Let's go and try it out some more. */ EXTERN L#DENDJJ SWORDBHAAL2.02
IF~~THEN REPLY @549 /* Whatever. */ EXIT

CHAIN L#DENDJJ SWORDBHAAL2.01.1
@550 /* Oh, it's more than the blood in my arms that's pumpin'. */
EXTERN L#DENDJJ SWORDBHAAL2.01

CHAIN L#DENDJJ SWORDBHAAL2.02
@551 /* Hah! Now that's what I'm talkin' about. I almost feel sorry for the next poor sap we come across. */
EXIT

//DANJELION'S REVENGE
BEGIN L#NOON

CHAIN IF ~Global("L#NoonBringHim","GLOBAL",4)~ THEN L#DENDJJ NOONISHERE0.00
@552 /* That's him! Hahaha! We finally found that bastard! I knew he would still be somewhere here! */
==L#NOON @553 /* Bhaalist... Dendjelion. You-- */
==L#DENDJJ @554 /* Surprised to see me, eh? If you thought I would let you get away with killin' my brother. */
==L#NOON @555 /* I am sorry to say that, but your brother's recklessness is what killed him. I came there to warn him, but he attacked. He wouldn't stop. And in the end, he impaled himself on my sword when he charged. I told you that already, but you never listen, do you? */
==L#DENDJJ @556 /* Do you really think I give a damn thing if it was an accident or not? It was your damn sword! */
==L#DENDJJ @557 /* You and your kind--thinkin' some smiles here and there, and some fuckin', dancin', and clappin' will change the world into a better place. Surprise - it won't. */
==L#DENDJJ @558 /* And I'll be glad to show you that. */
==L#NOON @559 /* Eh, it's pointless. You! You two work together, yes? Don't meddle in matter. Do you really think you know who and what the halfling is? He is a servant of Bhaal. The infamous Lord of Murder. */
END
IF~~THEN REPLY @560 /* Ah! Really?! How is that even possible?! */ EXTERN L#DENDJJ NOONISHERE0.01
IF~~THEN REPLY @561 /* Do you think I haven't noticed? He is literally HOLDING the symbol of Bhaal. */ EXTERN L#DENDJJ NOONISHERE0.01

CHAIN L#DENDJJ NOONISHERE0.01
@562 /* You really think <PRO_HESHE> doesn't know? Hah! */
==L#DENDJJ @563 /* I do not hide such things. */
==L#NOON @564 /* And have you told <PLAYER1> that the one you want to blindly avenge, the one you call brother, wasn't truly your brother? */
==L#DENDJJ @565 /* Do you really think I care if we came from one sack? */
END
IF~~THEN REPLY @566 /* Dendjelion? Could you tell me what this all means? */ EXTERN L#DENDJJ NOONISHERE0.02
IF~~THEN REPLY @567 /* Noon, do you really think I care? */ EXTERN L#NOON NOONISHERE0.03x

CHAIN L#DENDJJ NOONISHERE0.02
@568 /* I think you know what sack is, right? */
==L#NOON @569 /* Your insolence knows no limits. */
EXTERN L#DENDJJ NOONISHERE0.03

CHAIN L#NOON NOONISHERE0.03x
@570 /* Perhaps you should. */
EXTERN L#DENDJJ NOONISHERE0.03

CHAIN L#DENDJJ NOONISHERE0.03
@571 /* He WAS my brother. A stupid kid I've decided to take care of. And someone I never wanted to kill in the long run. And I got mad easily. */
==L#DENDJJ @572 /* He wouldn't survive on his own. */
==L#NOON @573 /* A lie is a lie. It's not the first time. It's part of you that troubles me, Bhaalist. You lie. You kill. You follow blind vengeance. */
END
IF~~THEN REPLY @574 /* We all lie. We all kill. And we all have something we would avenge, if we lose it. */ EXTERN L#DENDJJ NOONISHERE0.04
IF~~THEN REPLY @575 /* Well... there is some truth in your words, Noon. */ EXTERN L#DENDJJ NOONISHERE0.05

CHAIN L#DENDJJ NOONISHERE0.04
@576 /* That I agree with... */
EXTERN L#DENDJJ NOONISHERE0.06

CHAIN L#DENDJJ NOONISHERE0.05
@577 /* You agree with that radiant softie? You make me sick... */
EXTERN L#DENDJJ NOONISHERE0.06

CHAIN L#DENDJJ NOONISHERE0.06
@578 /* You may say things, Noon. Bah! I may be wrong about some things! Yeah, I like to kill. But I HAVE my right to feel that you should pay. And I am not givin' up on that. */
==L#DENDJJ @579 /* I am not goin' to change my mind. And I am done talkin'. This is the moment. So, <PLAYER1> - what side are you on, eh? */ 
END
IF~~THEN REPLY @580 /* I'm with you. */ EXTERN L#DENDJJ NOONISHERE0.07
IF~~THEN REPLY @581 /* I know this may seem blind and many will call it wrong, but I promised to help you. I do not break promises I make. */ EXTERN L#DENDJJ NOONISHERE0.07
IF~~THEN REPLY @582 /* I am sorry, I know I have promised to help you, but I can't. I won't kill a knight in the name of blind vengeance. */ EXTERN L#DENDJJ NOONISHERE0.08
IF~~THEN REPLY @583 /* Noon... Dendjelion is yours. I am not going to help you, halfling, you're asking for too much. */ EXTERN L#DENDJJ NOONISHERE0.08

CHAIN L#DENDJJ NOONISHERE0.07
@252 /* Good. */
==L#NOON @584 /* It looks like you're all fools. I'm sorry for what is about to happen. */
DO ~SetGlobal("L#NoonBringHim","GLOBAL",5) Enemy()~ EXIT

CHAIN L#DENDJJ NOONISHERE0.08
@585 /* You-- */
==L#DENDJJ @586 /* So be it. If that's how you wanna play... */
DO ~LeaveParty() Enemy() SetGlobal("L#NoonBringHim","GLOBAL",10)~ EXIT

//L#NOON

CHAIN IF ~Global("L#NoonBringHim","GLOBAL",10)~ THEN L#NOON DENDJDEAD0x00
@587 /* I am sorry you had to witness this. */
==L#NOON @588 /* I have nothing against you. I'm just sorry you had to work with that man. Perhaps next time you should be more careful with whom you allow to stay close. */
==L#NOON @589 /* Goodbye, travelers. I wish you well. */
DO ~SetGlobal("L#NoonBringHim","GLOBAL",11) AddexperienceParty(20000) ReputationInc(1) EscapeArea()~ EXIT

//DENDJELION AFTER KILLING NOON

CHAIN IF ~Dead("L#NOON") Global("L#NoonBringHim","GLOBAL",5)~ THEN L#DENDJJ NOONISDEAD0.00
@590 /* It's... over. */
==L#DENDJJ @591 /* It's fuckin' over. */
END
IF~~THEN REPLY @592 /* Are you okay? */ EXTERN L#DENDJJ NOONISDEAD0.01
IF~~THEN REPLY @593 /* Would you like to talk about this? */ EXTERN L#DENDJJ NOONISDEAD0.01

CHAIN L#DENDJJ NOONISDEAD0.01
@594 /* I don't wanna talk. I'm just happy it's over. */
==L#DENDJJ @595 /* And believe me, he deserved that. */
END
IF~~THEN REPLY @596 /* If you say so. */ EXTERN L#DENDJJ NOONISDEAD0.02
IF~~THEN REPLY @597 /* I'm not sure he did. */ EXTERN L#DENDJJ NOONISDEAD0.02
IF~~THEN REPLY @598 /* I know, Dendjelion. I know. */ EXTERN L#DENDJJ NOONISDEAD0.02

CHAIN L#DENDJJ NOONISDEAD0.02
@599 /* I appreciate what you did. I'll stay with you. What would you do without my help anyway, eh? */
==L#DENDJJ @600 /* Consider it a damn appreciation gift. */
==L#DENDJJ @601 /* Anyway, let's just keep goin', eh? I really don't wanna talk about this now. */
DO ~SetGlobal("L#NoonBringHim","GLOBAL",6) AddexperienceParty(10000) AddXPObject("L#DENDJELION",10000) ReputationInc(-1)~ EXIT

//DENDJELION AFTER KILLING NOON 2

CHAIN IF ~Global("L#NoonBringHim","GLOBAL",8)~ THEN L#DENDJJ NOONISDEAD2.00
@602 /* So... yeah, I just wanted to tell you that I'm fine. In case you were still wonderin'. You should focus on better things than that. */
END
IF~~THEN REPLY @603 /* You sure? */ EXTERN L#DENDJJ NOONISDEAD2.01
IF~~THEN REPLY @604 /* I'm not really thinking about it, to be honest. */ EXTERN L#DENDJJ NOONISDEAD2.02

CHAIN L#DENDJJ NOONISDEAD2.01
@605 /* Yeah. I thought it would be a bit different, but hey - life is always different than we expect it to be, no? Probably it's the same with death. */
==L#DENDJJ @606 /* Thanks for your help though. But that's all. I don't want to talk about it again. */
==L#DENDJJ @607 /* It's gonna be better that way. Just wanted to make sure you know it's all fine. */
DO ~SetGlobal("L#NoonBringHim","GLOBAL",9)~ EXIT

CHAIN L#DENDJJ NOONISDEAD2.02
@608 /* I see. Good then. */
DO ~SetGlobal("L#NoonBringHim","GLOBAL",9)~ EXIT

//SEX-DENDJELION WANTS

CHAIN IF ~Global("L#DendjAfter1stSex","GLOBAL",4)~ THEN L#DENDJJ HEWANTSIT.00
@609 /* So, I think I should be direct now. I've been feelin' like havin' some fun with you. So, once you asked me for some help to relax and this time I'd like to ask you for the same thing. What say you, eh? You in? (grin) I bet it's gonna be quite fun. */
END
IF~~THEN REPLY @610 /* Well, why not. We can have some fun, if that's what you're looking for. */ EXTERN L#DENDJJ HEWANTSIT.01
IF~~THEN REPLY @611 /* No. Go and play with that little thing you have. If you think I'll be your play thing-- */ EXTERN L#DENDJJ HEWANTSIT.02
IF~~THEN REPLY @612 /* You have to excuse me, but no, but I promise to let you know when I feel it's fine. Do we have a deal? */ EXTERN L#DENDJJ HEWANTSIT.03

CHAIN L#DENDJJ HEWANTSIT.01
@613 /* Hah, good! I knew our little agreement will be somethin' for both of us to enjoy. */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ HEWANTSIT.02
@614 /* What?! Well, I let you play with me, so perhaps that was also wrong, eh? */
==L#DENDJJ @615 /* No would be fine, but accusin' me of that shit is way too much. */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",8) RestParty()~ EXIT

CHAIN L#DENDJJ HEWANTSIT.03
@616 /* Eh, a pity. */
==L#DENDJJ @617 /* Well, my damn hand. It looks like it's just the two of us now. Heh. */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",11) RestParty()~ EXIT


CHAIN IF ~Global("L#DendjAfter1stSex","GLOBAL",5)~ THEN L#DENDJJ HEWANTSIT.00
@618 /* Ah, that was great. Thanks. I really needed that. And you know what? Every time with you is gettin' better and better. */
==L#DENDJJ @619 /* If you need somethin', you know where to find me. (winks) */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",6)~ EXIT

//SEX

CHAIN IF ~Global("L#DendjelionSexActive","GLOBAL",4)~ THEN L#DENDJJ SEX1.00
@620 /* So, I'm here. Now, since everythin' is clear and we know we can have fun together... (grins) */
==L#DENDJJ @621 /* What's your thing, eh? */
END
IF~~THEN REPLY @622 /* Well, I think I'm done being a leader for today. Perhaps we should switch roles? (grin back) */ EXTERN L#DENDJJ SEX1.01x
IF~~THEN REPLY @623 /* Well, I am still your leader, so I think I'm in position to tell you what I want, heh. You'd like that? */ EXTERN L#DENDJJ SEX1.02x

CHAIN IF ~Global("L#DendjelionSexActive","GLOBAL",7)~ THEN L#DENDJJ SEX1.00b
@624 /* So... we're doin' it again, eh? I can already feel that nice thrill, hehe. Soo... */
EXTERN L#DENDJJ SEX1.03x

CHAIN L#DENDJJ SEX1.01x
@625 /* Haha! If that's what you want, then sure. That I can do. Quite well. */
EXTERN L#DENDJJ SEX1.03x

CHAIN L#DENDJJ SEX1.02x
@626 /* Ah, so that's what you like. Hehehe, sure. If givin' orders is in your blood, then why should we change it now? Hah. */
EXTERN L#DENDJJ SEX1.03x

CHAIN L#DENDJJ SEX1.03x 
@627 /* What exactly are we talking about now? Kissin'? Some old fashioned shaggin'? What would you like to do, eh? */
END
IF~RandomNum(3,1)~THEN REPLY @628 /* Kissing. Some teasing, perhaps. Nothing more. That's all in today's repertoire. */ EXTERN L#DENDJJ SEX1.01
IF~RandomNum(3,2)~THEN REPLY @628 /* Kissing. Some teasing, perhaps. Nothing more. That's all in today's repertoire. */ EXTERN L#DENDJJ SEX1.02
IF~RandomNum(3,3)~THEN REPLY @628 /* Kissing. Some teasing, perhaps. Nothing more. That's all in today's repertoire. */ EXTERN L#DENDJJ SEX1.03
IF~RandomNum(10,1)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.04
IF~RandomNum(10,2)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.05
IF~RandomNum(10,3)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.06
IF~RandomNum(10,4)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.07
IF~RandomNum(10,5)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.08
IF~RandomNum(10,6)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.09
IF~RandomNum(10,7)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.10
IF~RandomNum(10,8)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.11
IF~RandomNum(10,9)~ THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.12
IF~RandomNum(10,10)~THEN REPLY @629 /* I think we should get to the main part, so - how you put it - good old shaggin'. You may also add some initiative on your own here, if you want. */ EXTERN L#DENDJJ SEX1.13
IF~~THEN REPLY @630 /* You know, I think I'll pass for today. */ EXTERN L#DENDJJ SEX1.14


CHAIN L#DENDJJ SEX1.01
@631 /* Ah, so the light stuff, haha. Well, that can be fun too. */
==L#DENDJJ @632 /* (comes closer) If you're so sensitive, let me lighten you up with a massage. Kissin'. No need to be shy. */
==L#DENDJJ @633 /* (He rubs your neck and starts to kiss you. His facial hair tickles you. After a while you're face to face again. He kisses you. You can feel his taste, which reminds you of timber and bitter lingonberry.) */
==L#DENDJJ @634 /* (The time passes by and you continue kissing.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.02
@635 /* Ah, so you're in mood for that kind of things today, eh? Sure. I heard I'm also fine in that... hope you'll agree with that. (grin) */
==L#DENDJJ @636 /* (He kisses you lightly then looks at you grinning again) And perhaps I could also use my teeth a bit. Not too much, but... Hehe. (Comes closer again, kisses you on the neck and then bites.) */
END
IF~~THEN REPLY @637 /* Heh. Sure. I like that. */ EXTERN L#DENDJJ SEX1.02-1
IF~~THEN REPLY @638 /* I'd rather you stick to kissing, if you don't mind. */ EXTERN L#DENDJJ SEX1.02-1

CHAIN L#DENDJJ SEX1.02-1
@639 /* Mhm. Heh, come here. */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.03
@640 /* Hmm, I think it's a fine alternative for sex. Teasing can be fun... and after all it's not our last night, eh? */
==L#DENDJJ @641 /* Perhaps that's what we need today, hehe. (He leans towards you, then grins and sits upright again) */
==L#DENDJJ @642 /* Teasing can be fun indeed. Hehe. */
END
IF~~THEN REPLY @643 /* You little... */ EXTERN L#DENDJJ SEX1.03-1
IF~~THEN REPLY @644 /* Kiss me already. */ EXTERN L#DENDJJ SEX1.03-2

CHAIN L#DENDJJ SEX1.03-1
@645 /* Hah. I may be a bit short, but not little. */
==L#DENDJJ @646 /* Now... (teases you again, but then he finally kisses you.) */
==L#DENDJJ @647 /* (He's quite enthusiastic during your kiss. You continue your time together before you fall asleep.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.03-2
@648 /* Haha, you'd like that, hmm? */
==L#DENDJJ @649 /* Well, if you're asking for it so kindly... (grins and kisses you) */
==L#DENDJJ @650 /* (You continue kissing for quite a while.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.04
@651 /* Ah, I will go for the old fashioned style today, if you don't mind. (grins) */
==L#DENDJJ @652 /* (He takes off his clothes. You can see he's flexing his muscles a bit and shows off a bit to entertain you and perhaps to impress you. Then he comes closer and you can smell the scent of his skin and hair.) */
==L#DENDJJ @653 /* (You two spend the rest of your rest together.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.05
@654 /* Hah, good. I was hopin' you'd say that. */
==L#DENDJJ @655 /* (He comes closer and kisses you. He tastes good. His lips are robust - just as himself. Dendjelion seems to enjoy you and the closeness. He holds the back of your neck, as the other hand moves down your body.) */
==L#DENDJJ @656 /* (He unpins clasps and buttons of his clothing. Then, does the same to you until you two lie skin to skin.) */
==L#DENDJJ @657 /* (You continue enjoying each other for the next hour, before both of you fall asleep.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.06
@658 /* Well, I have this rope here, so if you'd like to spice things up... (grin) */
END
IF~~THEN REPLY @659 /* Hmm, sounds interesting. */ EXTERN L#DENDJJ SEX1.06-1
IF~~THEN REPLY @660 /* I think I'd rather play with just you for now. */ EXTERN L#DENDJJ SEX1.06-2

CHAIN L#DENDJJ SEX1.06-1
@661 /* I always wanted to try this out... (grins, kisses you) */
==L#DENDJJ @662 /* (You spend the rest of your stop playing together.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.06-2
@663 /* Sure, maybe next time. I don't mind doin' all the things without additional tools. I can... (kisses your neck)... do most things on my own. */
==L#DENDJJ @664 /* Kissin'... and everythin' else. (He unpins your clothing, touches your chest and then kisses it.) */
==L#DENDJJ @665 /* (Not long later, you are both undressed together, and stretching your bodies.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.07
@666 /* Hmm, there are some positions I was hopin' to try out... (grin) */
==L#DENDJJ @667 /* (He takes your clothes off and then joins you. He puts you in position he had in mind, but being both decisive and delicate in the same time. Then, he grins and waits no more.) */
==L#DENDJJ @668 /* (The position seems fine, but is not the only one you enjoy before the two of you are both satisfied and fall asleep while sharing the pile of blankets and one pillow.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.08
@669 /* Hehehe, I like that. (He undresses quite quickly showing his full body. He comes closer and encourages you to join him.) */
==L#DENDJJ @670 /* (Before you move onto the next part of the play, he kisses your belly and chest. He encourages you to play with his own chest a bit, too.) */
==L#DENDJJ @671 /* (In a while you move on to the next part and enjoy eachother quite a bit.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.09
@672 /* Well, I thought you'd like to make it all even more relaxin' so I brought somethin' to make it possible. (He takes out a small bottle of gin from his backpack.) */
==L#DENDJJ @673 /* It's not to get wasted, no, but why shouldn't we use that in more than just one way... (offers you a drink) */
END
IF~~THEN REPLY @674 /* Hah, well, thank you. That's not a bad idea. */ EXTERN L#DENDJJ SEX1.09-1
IF~~THEN REPLY @675 /* I think I'll pass on the gin, thank you. But go on, enjoy it. And while you have that drink... */ EXTERN L#DENDJJ SEX1.09-2
IF~~THEN REPLY @676 /* I think I'd rather stay up with all my senses sharp. Perhaps you'd like that, too? */ EXTERN L#DENDJJ SEX1.09-3

CHAIN L#DENDJJ SEX1.09-1
@677 /* (You have a nice sip and then he takes quite a gulp. You feel warmth inside you - both from the alcohol and because of Dendjelon not leaving you alone for the whole night.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.09-2
@678 /* What--hah. You little beast! Hehehe. You know how to play, indeed. */
==L#DENDJJ @679 /* (He takes few sips of the alcohol and then moves to sipping and enjoying your skin.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.09-3
@680 /* Hmm, perhaps that's not a bad idea. It's better to keep senses sharp with you around, eh? (grins and kisses you) */
==L#DENDJJ @681 /* Now, let's move on to the next part now, if you don't mind... */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.10
@682 /* Right! Onto the fun then, eh? */
==L#DENDJJ @683 /* Perhaps you have never heard of it, but I would like to start with a special massage from Rashemen... We'll need to take some things off first. (Undresses, and helps you to take your clothing off...) */
==L#DENDJJ @684 /* Now lie down, head down, and let me do some manual magic, hehehe. (He sits lightly on your bare skin and starts the massage. His touch is firm and steady. You can feel that this also affects his enthusiasm, making him breathe faster. Soon, he let's you lie on your back and now he, while still sitting on your loins, leans to kiss you. Then, you feel his chest tickle you with its hair.) */
==L#DENDJJ @685 /* (A moment later you no longer limit yourself to kissing.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.11
@686 /* Well, I have a LOT of initiative. (grins) */
==L#DENDJJ @687 /* ...but I would like to start with a special somethin'. I think you may like it. (He undresses you slowly, kisses you on the lips, then on your chin, chest... he goes lower and lower.) */
==L#DENDJJ @688 /* (Before he expects any more attention from you, he gives you his whole attention to you.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.12
@689 /* Well, I am always full of ideas! Especially on that field. */
==L#DENDJJ @690 /* You know, I have a crow feather - I cleaned it first, no worries - and I thought we could use to tease each other a bit. Hehehe. I think you may like that. Now, take off that damn shirt of yours and let's move onto the fun part. */
==L#DENDJJ @691 /* We can switch roles later, but remember - I can resist much more before you make me surrender! Hehe... (He begins to play with you with the feather.) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.13
@692 /* Ah, I like it already... */
==L#DENDJJ @693 /* Now, if you let me offer something of my own... (Before he undresses, he kisses you on a cheek and... bites your ear.) */
END
IF~~THEN REPLY @694 /* You playful thing...! */ EXTERN L#DENDJJ SEX1.13-1
IF~~THEN REPLY @695 /* Hey! Cut it out! Perhaps it would be better if we moved onto the main part. */ EXTERN L#DENDJJ SEX1.13-2

CHAIN L#DENDJJ SEX1.13-1
@696 /* Well, that's me. (Bites you again, then kisses you, your chest... and then, bites it.) */
==L#DENDJJ @697 /* It's hard not to feel feral with you around, you know... */
==L#DENDJJ @698 /* Come now. I can be your wolf, if you'd like that. */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.13-2
@699 /* If that's how you'd like it to go... (grins) */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",5) RestParty()~ EXIT

CHAIN L#DENDJJ SEX1.14
@700 /* Well, maybe next time, then. Let me know once you're in the mood. */
DO ~RestParty()~ EXIT


//AFTER FIRST SEX

CHAIN IF ~Global("L#DendjAfter1stSex","GLOBAL",1)~ THEN L#DENDJJ AFTER1STSEX.00
@701 /* Well, I hope you enjoyed it! It was good. You're quite good. */
END
IF~~THEN REPLY @702 /* Mmm. Hello to you too. Well, I feel quite good, so I think you know the answer. */ EXTERN L#DENDJJ AFTER1STSEX.01
IF~~THEN REPLY @703 /* That was certainly what I needed. You did well. */ EXTERN L#DENDJJ AFTER1STSEX.01
IF~~THEN REPLY @704 /* Gods... that was a bad idea. Sorry it's not you, but... I don't usually do that kind of thing. */ EXTERN L#DENDJJ AFTER1STSEX.02
IF~~THEN REPLY @705 /* Sorry, but that was a mistake. That won't happen again. Sorry. */ EXTERN L#DENDJJ AFTER1STSEX.03

CHAIN L#DENDJJ AFTER1STSEX.01
@706 /* Haha, I'm at your service. I'm lookin' forward for the next round soon. So... just let me know once you're in the mood. */
==L#DENDJJ @707 /* You know where to find me. (grins) */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ AFTER1STSEX.02
@708 /* Oh, don't be so shy about all of this. It's sex. It's fun. */
==L#DENDJJ @709 /* If you decide you want to give it another run, you know where to find me. */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",2)~ EXIT

CHAIN L#DENDJJ AFTER1STSEX.03
@710 /* Really? Well, a pity, but I won't insist if you didn't like it. */
DO ~SetGlobal("L#DendjAfter1stSex","GLOBAL",2) SetGlobal("L#DendjelionSexActive","GLOBAL",10)~ EXIT

//////////////////////////////////////
///////////INTERJECTIONS//////////////
//////////////////////////////////////

INTERJECT_COPY_TRANS DURNST 0 DENDJURNST
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@711 /* Hah, he looks as if he was lookin' at a rabid wolf! Didn't know people are that afraid of you, <PLAYER1>! */ END

INTERJECT_COPY_TRANS DWEENOG 0 DENDJWEENOG
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@712 /* Oh, and how else would we tease you, goblin. Now, we killin' it? */ 
==DWEENOG @713 /* What...?! Why...?! */
==L#DENDJJ @714 /* Haha, just jokin'. Just like scaring your kind. */
==L#DENDJJ @715 /* Boo! */
==DWEENOG @716 /* You no fun, halfling! Weenog no likes, so... Weenog will ignore. */
==L#DENDJJ @717 /* Oh, don't take it that personally, goblin! */
==DWEENOG @718 /* Humph! */
END

INTERJECT_COPY_TRANS DMIREK 0 DENDJMIREK
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@719 /* Looks like we're gonna have some fun, haha! */
==DMIREK @720 /* Help...! Someone...?! */ END

INTERJECT_COPY_TRANS DGUS 0 DENDJGUS
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@721 /* Ugh... Endures... bleh. Endure your ass, I tell you. I hate when Ilmatari starts talkin' about that crap. */ END

INTERJECT_COPY_TRANS DCALLIAN 0 DENDJCALLI
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@722 /* Not sure where they get those names from... ugh. House of the Bleeding Rose. Perhaps I should start... dunno. House of the Naked Bones. Hah, Bhaal would kill me for such a name. */ END

INTERJECT_COPY_TRANS DCOOK 0 DENDJCOOK
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@723 /* Are we gonna cook the cook? Hah! that could be fun! */ END

INTERJECT_COPY_TRANS DCOW 0 DENDJCOW
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@724 /* Moo to you too, future steak! */ END

INTERJECT_COPY_TRANS DDIRTYLL 0 DENDJDIRTYLL
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@725 /* Hmm, that may be quite the smelly armor and perhaps a good one, too! */ END

INTERJECT_COPY_TRANS DEGENIA 0 DENDJEGENIA
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@726 /* I think I'm gonna throw up because of the amount of righteousness... */ END

INTERJECT_COPY_TRANS DNORLINO 0 DENDJNORLINOR
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@727 /* Defiler...? Oh, come on, I was just takin' a piss! And--oh, you talkin' to <PRO_HIMHER>? Well, I won't interrupt you then. <PLAYER1>, that thing is all yours. I'll go and finish. */ END

INTERJECT_COPY_TRANS DJORIL 0 DJORIL
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@728 /* Just to make sure everythin' is clear, <PLAYER1> - I'm NOT goin' into any pens! I'm not some... cow! */ END

INTERJECT_COPY_TRANS DPOQUELI 0 DPOQUELI
== L#DENDJJ IF ~InParty("L#DENDJELION") !StateCheck("L#DENDJELION",CD_STATE_NOTVALID)~ THEN
@729 /* Ugh... I don't like it already. */ END



//////////////////////////////////////
////////////// PID ///////////////////
//////////////////////////////////////

CHAIN IF ~True()~ THEN L#DENDJJ PID.00.0.00
@730 /* Yeah? Need somethin'? */
END

IF~RandomNum(1,1)~THEN REPLY @731 /* What's up, DANDELION? */ EXTERN L#DENDJJ PID.01.1.00

IF~RandomNum(2,1)~THEN REPLY @732 /* Is everything fine? */ EXTERN L#DENDJJ PID.02.1.00
IF~RandomNum(2,2)~THEN REPLY @732 /* Is everything fine? */ EXTERN L#DENDJJ PID.02.2.00

IF~RandomNum(2,1)~THEN REPLY @733 /* Is everyone in your family that... hairy? */ EXTERN L#DENDJJ PID.03.1.00
IF~RandomNum(2,2)~THEN REPLY @733 /* Is everyone in your family that... hairy? */ EXTERN L#DENDJJ PID.03.2.00

IF~RandomNum(2,1)~THEN REPLY @734 /* So, if I understood you well, you serve Bhaal, yes? */ EXTERN L#DENDJJ PID.04.1.00
IF~RandomNum(2,2)~THEN REPLY @734 /* So, if I understood you well, you serve Bhaal, yes? */ EXTERN L#DENDJJ PID.04.2.00

IF~RandomNum(2,1)~THEN REPLY @735 /* Is there someone in Westgate waiting for you? */ EXTERN L#DENDJJ PID.05.1.00
IF~RandomNum(2,2)~THEN REPLY @735 /* Is there someone in Westgate waiting for you? */ EXTERN L#DENDJJ PID.05.2.00

IF~RandomNum(2,1)~THEN REPLY @736 /* I'd like to know more about you... do you have a favorite book, or something? */ EXTERN L#DENDJJ PID.06.1.00
IF~RandomNum(2,2)~THEN REPLY @736 /* I'd like to know more about you... do you have a favorite book, or something? */ EXTERN L#DENDJJ PID.06.2.00

IF~RandomNum(2,1)~THEN REPLY @737 /* Was you travel to Kuldahar peaceful? Or have you encountered some problems on the road? */ EXTERN L#DENDJJ PID.07.1.00
IF~RandomNum(2,2)~THEN REPLY @737 /* Was you travel to Kuldahar peaceful? Or have you encountered some problems on the road? */ EXTERN L#DENDJJ PID.07.2.00

IF~!Dead("L#DDJNOO") RandomNum(2,1)~THEN REPLY @738 /* Are you sure you want to kill Noon? */ EXTERN L#DENDJJ PID.08.1.00
IF~!Dead("L#DDJNOO") RandomNum(2,2)~THEN REPLY @738 /* Are you sure you want to kill Noon? */ EXTERN L#DENDJJ PID.08.2.00

IF~RandomNum(2,1)~THEN REPLY @739 /* Was you brother a follower of Bhaal, too? */ EXTERN L#DENDJJ PID.09.1.00
IF~RandomNum(2,2)~THEN REPLY @739 /* Was you brother a follower of Bhaal, too? */ EXTERN L#DENDJJ PID.09.2.00

IF~RandomNum(2,1)~THEN REPLY @740 /* How do you like adventuring with me? */ EXTERN L#DENDJJ PID.10.1.00
IF~RandomNum(2,2)~THEN REPLY @740 /* How do you like adventuring with me? */ EXTERN L#DENDJJ PID.10.2.00

//sexual

IF~Global("L#DendjelionSexActive","GLOBAL",0)~THEN REPLY @741 /* I must admit I find you quite handsome. Is there a special someone waiting for you? I find it hard to believe you're alone. */ DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",1) SetGlobalTimer("L#DendjelionAdditionlTime","GLOBAL",TWO_DAYS)~ EXTERN L#DENDJJ PID.R1.1.00

IF~Global("L#DendjelionSexActive","GLOBAL",1) GlobalTimerExpired("L#DendjelionAdditionlTime","GLOBAL")~THEN REPLY @742 /* So, I've been thinking about you and that there's no special someone waiting for you in Westgate. What about here? Are you open for all kinds of relationships? */ DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",2)~ EXTERN L#DENDJJ PID.R2.1.00

IF~Global("L#DendjelionSexActive","GLOBAL",2)~THEN REPLY @743 /* You told me to be direct. I'm feeling frisky and I thought maybe you'd like to spend some time together. Doing certain things, if you know what I mean. */ DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",3)~ EXTERN L#DENDJJ PID.R3.1.00

IF~Global("L#DendjelionSexActive","GLOBAL",5)~THEN REPLY @744 /* Feel like doing something frisky when we stop? */ DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",6)~ EXTERN L#DENDJJ PID.R4.1.00

//must-be

++ @745 /* I think there's a problem with your voice. */ + stringfix

IF~~THEN REPLY @746 /* Nothing. We should move on. */ EXIT

CHAIN L#DENDJJ stringfix
@747 /* Agh... */
DO ~ClearAllActions() 
      StartCutSceneMode() 
      StartCutScene("L#DENFIX")~ EXIT
	  

CHAIN L#DENDJJ PID.01.1.00
@748 /* Ugh, just stop it. Otherwise I may feel a sudden urge to stuff your every hole with dandelions, if you like them so much. */
EXIT

CHAIN L#DENDJJ PID.02.1.00
@749 /* Well, I think so, yeah. I've got my sword, a fine shape. It looks like everythin' is in place. Get me some extra pair of gloves and I'll be more than good! */
==L#DENDJJ @750 /* Or just get me some gin, so I can forget about that damn wind at least for a moment or two! */
EXIT

CHAIN L#DENDJJ PID.02.2.00
@751 /* Yeah, it's all fine. But it's been a while since I had a warm bath. Two more days and I may stop smellin' like a bear or somethin'. */
==L#DENDJJ @752 /* Really. We wouldn't want that. Unless you want to lure some myconids. Then, that smell may work, haha. */
EXIT

CHAIN L#DENDJJ PID.03.1.00
@753 /* Hah! That's a weird question. Never looked me dead into his damn pants! (grin) */
==L#DENDJJ @754 /* Ah, you mean my face, right? Well, I think that may run in the family, hehe. */
EXIT

CHAIN L#DENDJJ PID.03.2.00
@755 /* Well, at least I have an additional layer to protect me from that damn wind. */
==L#DENDJJ @756 /* And that beard looks good on my anyway, he he. 'Cause it does, right? */
EXIT

CHAIN L#DENDJJ PID.04.1.00
@757 /* Yeah, I do. I do some nice killin' in his name and he gives me some powers in exchange. That's our little deal. */
==L#DENDJJ @758 /* Little deals that can make some dark deeds even darker, hehe. */
EXIT

CHAIN L#DENDJJ PID.04.2.00
@759 /* That's why I have that symbol here! */
==L#DENDJJ @760 /* And it can do so much more than look good. */
EXIT

CHAIN L#DENDJJ PID.05.1.00
@761 /* Bartenders, perhaps! Heh. No one more. I am a lonely wolf. I had my brother, but now... */
==L#DENDJJ @762 /* So it's just bartenders, few bottles of gin and damp alleys. */
EXIT

CHAIN L#DENDJJ PID.05.2.00
@763 /* I bet there is at least one guard member still angry for makin' some saucy prank... but besides them? No one, I guess. */
==L#DENDJJ @764 /* And maybe it's better that way. */
EXIT

CHAIN L#DENDJJ PID.06.1.00
@765 /* Well, actually I do! Hah! You thought I never held a book in my hand, eh? */
==L#DENDJJ @766 /* "Dark Dirks Waiting" - aye, a fair book. Not for sensitive people though, hehe. */
EXIT

CHAIN L#DENDJJ PID.06.2.00
@767 /* Well, "Dark Dirks Waiting" is fine, but I'm also into some more... dirty texts. (grins) */
==L#DENDJJ @768 /* Even those many would consider weird. I find them spicy, haha. */
EXIT

CHAIN L#DENDJJ PID.07.1.00
@769 /* Seriously, <PLAYER1>? Trouble is my middle name! */
==L#DENDJJ @770 /* I actually met quite a nice family of wolves. Well, they were wolves back then. Nowm they are scarfs and that nice sack I use as a pillow sometimes. Quite comfortable! */
EXIT

CHAIN L#DENDJJ PID.07.2.00
@771 /* A trip without troubles is not a trip, I say! */
==L#DENDJJ @772 /* There were animals. A bunch of bandits. Even one crazy lady that tried to steal my food! */
==L#DENDJJ @773 /* My travels are never borin', I tell you. */
EXIT

CHAIN L#DENDJJ PID.08.1.00
@774 /* Aye. There is no other option. Full stop. */
EXIT

CHAIN L#DENDJJ PID.08.2.00
@775 /* Yeah. And don't even try to change my mind. */
EXIT

CHAIN L#DENDJJ PID.09.1.00
@776 /* Nah, he respected my path, but he had one of his own. Equally dark, I would say, just with some different... flaws. */
==L#DENDJJ @777 /* And I respected that too. */
EXIT

CHAIN L#DENDJJ PID.09.2.00
@778 /* No, but I would tell him about Bhaal and the texts I read. He was always happy to listen. */
==L#DENDJJ @779 /* Even if there was a different path for him. */
EXIT

CHAIN L#DENDJJ PID.10.1.00
@780 /* Aye! I get my share of killin' and gold. That's enough to make me happy. */
EXIT

CHAIN L#DENDJJ PID.10.2.00
@781 /* I guess I am! If I stayed in Kuldahar I would probably be dead from boredom by now. */
EXIT

//sexual

CHAIN L#DENDJJ PID.R1.1.00  //1
@782 /* Hah! That's direct! */
==L#DENDJJ @783 /* You think I'd let that neverendin' winter freeze my face and ass if I had someone waitin'? Nah, I would think of an alternative plan. Somethin' to lure Noon. I decided to find him myself, though. */
==L#DENDJJ @784 /* And why would you ask, hmm? I sense checkin' the ground for your own plans, haha. */
END
IF~~THEN REPLY @785 /* Perhaps. You're interesting, why shouldn't I? */ EXTERN L#DENDJJ PID.R1.1.01
IF~~THEN REPLY @786 /* It's not difficult to sense something obvious, Dendjelion. */ EXTERN L#DENDJJ PID.R1.1.01
IF~~THEN REPLY @787 /* In your dreams. We should better move on. */ EXTERN L#DENDJJ PID.R1.1.02

CHAIN L#DENDJJ PID.R1.1.01
@788 /* So you like short, but hairy, muscled men. I thought that may be the thing! */
==L#DENDJJ IF ~Gender(Player1,MALE)~ THEN @789 /* You don't look bad yourself, if you want to know. Well, of course you do. Who wouldn't want to know when someone thinks you're a hunk yourself. */
==L#DENDJJ IF ~!Gender(Player1,MALE)~ THEN @790 /* You don't look bad yourself, if you want to know. Well, of course you do. Who wouldn't want to know when someone thinks you're a chicklet yourself. */
==L#DENDJJ @791 /* So yeah, that's for bein' frank with me. Now, I know I have a hook on you, hehe. */
END
IF~~THEN REPLY @792 /* Haha, very funny. */ EXTERN L#DENDJJ PID.R1.1.03
IF~~THEN REPLY @793 /* So, is there anything else you want to tell me about that? */ EXTERN L#DENDJJ PID.R1.1.04
IF~~THEN REPLY @794 /* You know, I changed my mind. You are quite annoying in a long run. */ EXTERN L#DENDJJ PID.R1.1.02

CHAIN L#DENDJJ PID.R1.1.03
@795 /* It kinda is! */
EXTERN L#DENDJJ PID.R1.1.05

CHAIN L#DENDJJ PID.R1.1.04
@796 /* Maybe I do... maybe I don't. Hehehe. */
EXTERN L#DENDJJ PID.R1.1.05

CHAIN L#DENDJJ PID.R1.1.05
@797 /* You know, I'll think about what you just said and perhaps, we could get back to that topic. But not here and now. Give me a day or two and maybe. we'll talk again. */
==L#DENDJJ @798 /* You know, I need to at least pretend I'm not that easy, hah. */
EXIT

CHAIN L#DENDJJ PID.R1.1.02
@799 /* Sure. Your call. */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",10)~ EXIT


CHAIN L#DENDJJ PID.R2.1.00  //2
@800 /* Heh, I knew you'd get back to that. */
==L#DENDJJ @801 /* Nah, there's no one right now. Not here. Not in Westgate. Not anywhere else. It's just me. But I think there is something you should know. */
==L#DENDJJ @802 /* You know, I'm not the lovey kind of guy. That sayin', I'm not lookin' for anythin' serious. I kinda think you're fine so I thought I would let you know. Lookin' for someone to spend your life with? Yeah, that's probably someone else. I can be a friend. We can drink. Damn, we can even shag, but I'm no husband type. */
==L#DENDJJ @803 /* I hope that's kinda clear. */
END
IF~~THEN REPLY @804 /* But you're open for... other kind of things, right? */ EXTERN L#DENDJJ PID.R2.1.01
IF~~THEN REPLY @805 /* Woah! Who said I'm looking for a serious kind of relationship myself. I just want to know if there are others. I don't want to feel like I'm fifth in line. */ EXTERN L#DENDJJ PID.R2.1.02
IF~~THEN REPLY @806 /* I suppose we have nothing to talk about, then. */ EXTERN L#DENDJJ PID.R2.1.03

CHAIN L#DENDJJ PID.R2.1.01
@807 /* Hehe, indeed. I never said a thing about some entertainment. With that, we can help each other. */
EXTERN L#DENDJJ PID.R2.1.04

CHAIN L#DENDJJ PID.R2.1.02
@808 /* Well, there's no such line, sadly. Hah. I suppose you'd know if I was meetin' with someone with all my options around. And no, I'm not meetin' a yeti on the side. */
EXTERN L#DENDJJ PID.R2.1.04

CHAIN L#DENDJJ PID.R2.1.04
@809 /* I wanted you to know all that. And now, if it's all clear and you still are interested in the fun part... just let me know. And still be direct, hehehe. */
EXIT

CHAIN L#DENDJJ PID.R2.1.03
@810 /* Yeah, I suppose. */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",10)~ EXIT


CHAIN L#DENDJJ PID.R3.1.00 //3
@811 /* Hah, I do. */
==L#DENDJJ @812 /* Now, it sounds quite fun, but I want to make sure you remember what I told you. We can have fun. Bah! We can still talk once in a while, work together and all of that, but no exclusions. No "we're together" thing. */
END
IF~~THEN REPLY @813 /* Sure. We're adults. It's sex, fun and some talkin. I'm not expecting it to become anything else than that. */ EXTERN L#DENDJJ PID.R3.1.01
IF~~THEN REPLY @814 /* You know... I think that maybe it's not a good idea after all. Sorry for taking your time. */ EXTERN L#DENDJJ PID.R3.1.02

CHAIN L#DENDJJ PID.R3.1.01
@815 /* Good! So, I'll come to you next time we stop and we'll have some fun. */
==L#DENDJJ @816 /* Oh, I bet we're gonna like it! */
EXIT

CHAIN L#DENDJJ PID.R3.1.02
@817 /* No worries, it's fine. At least you know what you really want. */
==L#DENDJJ @818 /* We should get goin'. */
DO ~SetGlobal("L#DendjelionSexActive","GLOBAL",10)~ EXIT

CHAIN L#DENDJJ PID.R4.1.00 //4
@819 /* Aye, aye! Always! Hehe. We'll get to the details when we stop. */
EXIT
