BEGIN L#ORRA

CHAIN IF ~NumTimesTalkedTo(0) Global("L#OrraJoined","GLOBAL",0)~ THEN L#ORRA JOIN.00
@0 /* These waters must have reflected more lives than we can imagine. But I suppose you're not here to listen to my thoughts and surmisals. My name is Orra Kagami. Aete ureshi yo. */
END
IF~~THEN REPLY @1 /* I'm <CHARNAME>. Orra Kagami - your name sounds somehow... exotic. */ EXTERN L#ORRA JOIN.01
IF~~THEN REPLY @2 /* Keep starting at it. Some matters need my attention and I don't have time for chit-chats. */ EXTERN L#ORRA JOIN.02

CHAIN IF ~NumTimesTalkedToGT(0) Global("L#OrraJoined","GLOBAL",0)~ THEN L#ORRA JOIN.0R
@3 /* Welcome back. How are you? */
END
IF~~THEN REPLY @4 /* You could join me if you want. */ EXTERN L#ORRA JOIN.05
IF~~THEN REPLY @5 /* Fine, but I need to go. */ EXTERN L#ORRA JOIN.02

CHAIN L#ORRA JOIN.01
@6 /* Mhm. You're right. It's... an unusual mix. My mother was a moon elf and my father was an adventurer from Kozakura. She gave me my first name, and Kagami is my father's family name. I inherited it from him. */
==L#ORRA @7 /* It's an unusual combination - at least that's what I've been told. Anyway, is that your fishing spot? I can move if you want. */
END
IF~~THEN REPLY @8 /* No. I'm an adventurer. */ EXTERN L#ORRA JOIN.04
IF~~THEN REPLY @9 /* No. I'm an adventurer and I know like NOTHING about fishing. */ EXTERN L#ORRA JOIN.03
IF~~THEN REPLY @10 /* It doesn't matter. I need to go. Goodbye. */ EXTERN L#ORRA JOIN.02

CHAIN L#ORRA JOIN.03
@11 /* Well, you don't have a fishing rod. So I should have guessed. */
EXTERN L#ORRA JOIN.04

CHAIN L#ORRA JOIN.04
@12 /* You certainly strike me as someone looking for an adventure. There's not much work here, but the place itself can be charming. Tranquil. Still, I was planning to leave and look for work elsewhere. To find new watery mirrors to look into. */
==L#ORRA @13 /* I'm not sure if you're new to this part of the world, but... I'm not. If you need some advice - remember to buy some rations and fat to protect yourself from the chill. */
END
IF~~THEN REPLY @14 /* Thank you. Do you have some kind of plan? Where are you headed? */ EXTERN L#ORRA JOIN.04-1
IF~~THEN REPLY @15 /* It's quite obvious. I'm surprised you had to learn something that clear. It's not some arcane knowledge. */ EXTERN L#ORRA JOIN.04-2
IF~~THEN REPLY @16 /* Mmm. Anyway, I guess I should be going. Take care. */ EXTERN L#ORRA JOIN.02

CHAIN L#ORRA JOIN.04-1
@17 /* I'm not sure yet. I'm still making up my mind. There are some options. Maybe I should go to Kuldahar. Or to Bryn Shander. But... perhaps the latter would be too busy for my taste. On the other hand, how busy can the cities of the cold north be... */
EXTERN L#ORRA JOIN.04-3

CHAIN L#ORRA JOIN.04-2
@18 /* Well... It's good you know that already. Perhaps this basic knowledge will save you from frostbites or unnecessary pain. */
EXTERN L#ORRA JOIN.04-3

CHAIN L#ORRA JOIN.04-3
@19 /* Hmm, I believe that adventurers like us should help each other, so... here. Take this. */
DO ~GiveItemCreate("POTN17",Player1,1,1,0)~
==L#ORRA @20 /* In case you get hurt or encounter a bear or a dire wolf. */
==L#ORRA @21 /* Anyway, I suppose I shouldn't take up any more of your time, friend. */
END
IF~~THEN REPLY @22 /* You could join me. You look like someone who knows many tricks and I need such people. */ EXTERN L#ORRA JOIN.05
IF~~THEN REPLY @23 /* Indeed, I should be going. What else can I say but: good luck! */ EXTERN L#ORRA JOIN.06

CHAIN L#ORRA JOIN.05
@24 /* I must admit that's not a bad idea. Perhaps it's going to be much easier together. */
DO ~SetGlobal("L#OrraJoined","GLOBAL",1) JoinParty()~ EXIT

CHAIN L#ORRA JOIN.06
@25 /* Thank you! */
EXIT

CHAIN L#ORRA JOIN.02
@26 /* Of course. Goodbye. */
EXIT

BEGIN L#ORRAP

CHAIN IF ~Global("L#OrraJoined","GLOBAL",1)~ THEN L#ORRAP LEAVE.00
@27 /* Does it mean you want me to leave? */
END
IF~~THEN REPLY @28 /* Sorry, but yes. We should part ways, Orra. */ DO ~SetGlobal("L#OrraJoined","GLOBAL",0)~ EXIT
IF~~THEN REPLY @29 /* No! Of course not! Get back to the formation and let's move. */ DO ~JoinParty()~ EXIT

CHAIN IF ~Global("L#OrraJoined","GLOBAL",0)~ THEN L#ORRAP REJOIN.00
@30 /* Hello, <PLAYER1>. Do you want me to join your group again? */
END
IF~~THEN REPLY @31 /* Sorry, but no. */ EXIT
IF~~THEN REPLY @32 /* Yes, Orra. I need you back. */ DO ~SetGlobal("L#OrraJoined","GLOBAL",1) JoinParty()~ EXIT