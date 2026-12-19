// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DALESON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DALESON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~GlobalLT("EnteredAR1300","GLOBAL",3)
OR(4)
!InParty("Nalia")
Dead("Nalia")
StateCheck("Nalia",STATE_SLEEPING)
!See("Nalia")~ THEN BEGIN 0 // from:
  SAY #24649 /* ~What? And who be you then? Come 'round the back way, did ye? I suppose ye must have. Nothin' but trolls and snakes the front way. What are ye doin' here then?~ */
  IF ~~ THEN REPLY #24650 /* ~Fear not, I have come to rescue you. ~ */ DO ~SetGlobal("EnteredAR1300","GLOBAL",3)
~ GOTO 1
  IF ~~ THEN REPLY #24651 /* ~I've come to get you fool peasants out of here before you get killed.~ */ DO ~SetGlobal("EnteredAR1300","GLOBAL",3)
~ GOTO 2
  IF ~~ THEN REPLY #24652 /* ~I'm here to rout those trolls and snakes. I'll teach them to pillage poor commoners.~ */ DO ~SetGlobal("EnteredAR1300","GLOBAL",3)
~ GOTO 3
  IF ~~ THEN REPLY #24653 /* ~Perhaps I'll take this place for myself, right out from under those trolls and snakes.~ */ DO ~SetGlobal("EnteredAR1300","GLOBAL",3)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #24654 /* ~You? Rescue me? I ain't nobody, even the trolls know that, so they left me to tend the animals 'cuz I ain't no threat. Did Miss Nalia send you?~ */
  IF ~~ THEN REPLY #24655 /* ~She doesn't want any more people to die, and she hired me to make sure of it.~ */ GOTO 29
  IF ~~ THEN REPLY #24660 /* ~Ahh, what if she did? I still don't care for you; I'm just in it for the gold.~ */ GOTO 6
  IF ~~ THEN REPLY #24661 /* ~Never heard of her. I heard of this place being attacked and thought I'd take a look.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #24656 /* ~Now why would you want to go and do something like that? Sure don't sound like you care much for the likes of me. It were Miss Nalia what sent you, wasn't it? ~ */
  IF ~~ THEN REPLY #24657 /* ~Yes, she doesn't want any else to die here, and I'm to make sure of it.~ */ GOTO 29
  IF ~~ THEN REPLY #24666 /* ~Yeah, but I don't care for any of you, at least not beyond what she's paying me.~ */ GOTO 6
  IF ~~ THEN REPLY #24667 /* ~Maybe I just heard about the attack and wanted to help. What concern is it of yours?~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #24658 /* ~Will you now? And why do you care about this place? Could only be two reasons. Either you heard this place ain't as poor as you say, or... or Miss Nalia sent you. ~ */
  IF ~~ THEN REPLY #24663 /* ~She wants to make sure no one else dies here at the hands of those trolls.~ */ GOTO 29
  IF ~~ THEN REPLY #24668 /* ~That she did, but I am still only here for the combat and any reward I might get.~ */ GOTO 6
  IF ~~ THEN REPLY #24669 /* ~Nalia, never heard of her. I just go where there's adventure to be had.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #24659 /* ~And who told you what was going on here? The Roenalls are hungry for this place, but they don't speak to your kind. Miss Nalia probably sent you, and now you've double-crossed her.~ */
  IF ~~ THEN REPLY #24664 /* ~Nalia did send me, and I just meant that I would stop the trolls from taking over. ~ */ GOTO 29
  IF ~~ THEN REPLY #24670 /* ~It's not like that at all. I'm just more interested in the combat and reward. ~ */ GOTO 6
  IF ~~ THEN REPLY #24671 /* ~And what if I have? Are you going to do something about it?~ */ GOTO 30
END

IF ~~ THEN BEGIN 5 // from: 29.0
  SAY #24662 /* ~No offense meant, but are you here to really help, or are you here to say how much someone should help? Miss Nalia is a bit more talk than action sometimes.~ */
  IF ~~ THEN REPLY #24674 /* ~I'm here to help, but I need information about the trolls. Numbers and such.~ */ GOTO 9
  IF ~~ THEN REPLY #24675 /* ~I will do my best. How many people are still alive around here? Are they hiding?~ */ GOTO 31
  IF ~~ THEN REPLY #24676 /* ~What do you mean by that? She sure seems to care about what happens to you.~ */ GOTO 32
END

IF ~~ THEN BEGIN 6 // from: 1.1 2.1 3.1 4.1
  SAY #24665 /* ~Don't care what brought you here if it gets me out alive. I'm no stranger to people helpin' for the wrong reasons. Got Miss Nalia for that. No matter, help is help is help, I always say.~ */
  IF ~~ THEN REPLY #24677 /* ~Do you know how many trolls are in this place, or if they have a leader?~ */ GOTO 9
  IF ~~ THEN REPLY #24678 /* ~Are any people hidden around here, or are any left alive at all?~ */ GOTO 31
  IF ~~ THEN REPLY #24679 /* ~What do you mean about Nalia? She seems to care a great deal.~ */ GOTO 32
END

IF ~~ THEN BEGIN 7 // from: 1.2 2.2 3.2
  SAY #24672 /* ~Nothin' personal, but thrillseekers like you get us little guys hurt. I guess you're better than nothing, and probably better than Nalia. She means well, I suppose, but she's still a noble. ~ */
  IF ~~ THEN REPLY #24680 /* ~Thanks for the vote of confidence. So, can you tell me anything about the trolls?~ */ GOTO 9
  IF ~~ THEN REPLY #24681 /* ~I don't suppose you know how many other "little guys" are still alive, or where they might be hiding?~ */ GOTO 31
  IF ~~ THEN REPLY #24682 /* ~What do you mean when you say that about this Nalia person?~ */ GOTO 32
END

IF ~~ THEN BEGIN 8 // from: 30.0
  SAY #24673 /* ~Any people left probably just want to leave and won't get in your way. Them nobles won't fight you either. Nalia might if she were here, but you never really know with her.~ */
  IF ~~ THEN REPLY #24683 /* ~Can you tell me how many trolls are in this place, or if they have a leader?~ */ GOTO 9
  IF ~~ THEN REPLY #24684 /* ~Maybe I'll leave you and your friends alone, maybe I won't. How many of you are left alive?~ */ GOTO 31
  IF ~~ THEN REPLY #24685 /* ~What do you mean when you say that about this Nalia person?~ */ GOTO 32
END

IF ~~ THEN BEGIN 9 // from: 5.0 6.0 7.0 8.0 10.0 11.0
  SAY #24686 /* ~Maybe thirty. There was a big troll that seemed to be in charge. I've kept out of sight, but I also heard him bossing something called a "yuan-ti." I don't know how many of those there are. ~ */
  IF ~~ THEN REPLY #24689 /* ~And how many of your fellows have survived so far?~ */ UNSOLVED_JOURNAL #5825 /* ~The de'Arnise keep has been invaded

Daleson told me that there were about thirty trolls within the keep, and one very large one that seemed to be in charge. He also mentioned the yuan-ti that seem to be here as well, though he did not know their numbers.~ */ GOTO 31
  IF ~~ THEN REPLY #24690 /* ~What were you saying about Nalia?~ */ JOURNAL #5825 /* ~The de'Arnise keep has been invaded

Daleson told me that there were about thirty trolls within the keep, and one very large one that seemed to be in charge. He also mentioned the yuan-ti that seem to be here as well, though he did not know their numbers.~ */ GOTO 32
  IF ~~ THEN REPLY #24694 /* ~All right then, I'll be off to do my dirty work. Try to keep out of harm's way.~ */ UNSOLVED_JOURNAL #5825 /* ~The de'Arnise keep has been invaded

Daleson told me that there were about thirty trolls within the keep, and one very large one that seemed to be in charge. He also mentioned the yuan-ti that seem to be here as well, though he did not know their numbers.~ */ GOTO 12
  IF ~~ THEN REPLY #24698 /* ~I've all I need from you. How about you start running, and we see how far you get?~ */ UNSOLVED_JOURNAL #5825 /* ~The de'Arnise keep has been invaded

Daleson told me that there were about thirty trolls within the keep, and one very large one that seemed to be in charge. He also mentioned the yuan-ti that seem to be here as well, though he did not know their numbers.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 45.0
  SAY #24687 /* ~Probably took him down to the dungeon. Lord de'Arnise had his dungeon boarded up, but I think them trolls sniffed it out. Don't know why they didn't just kill everyone.~ */
  IF ~~ THEN REPLY #24691 /* ~How many trolls did you think were here?~ */ UNSOLVED_JOURNAL #6576 /* ~The de'Arnise keep has been invaded

Daleson mentioned that Lord de'Arnise may still be alive, possibly in a dungeon that the man had boarded up long ago. Apparently he was caught trying to collect the pieces to a flail, the heads of which he kept apart throughout the keep, although Daleson didn't know why.~ */ GOTO 9
  IF ~~ THEN REPLY #24692 /* ~What was that about Nalia?~ */ UNSOLVED_JOURNAL #6576 /* ~The de'Arnise keep has been invaded

Daleson mentioned that Lord de'Arnise may still be alive, possibly in a dungeon that the man had boarded up long ago. Apparently he was caught trying to collect the pieces to a flail, the heads of which he kept apart throughout the keep, although Daleson didn't know why.~ */ GOTO 32
  IF ~~ THEN REPLY #24693 /* ~All right then, I'll be off to do my dirty work. Try to keep out of harm's way.~ */ UNSOLVED_JOURNAL #6576 /* ~The de'Arnise keep has been invaded

Daleson mentioned that Lord de'Arnise may still be alive, possibly in a dungeon that the man had boarded up long ago. Apparently he was caught trying to collect the pieces to a flail, the heads of which he kept apart throughout the keep, although Daleson didn't know why.~ */ GOTO 12
  IF ~~ THEN REPLY #24699 /* ~I've all I need from you. How about you start running, and we see how far you get?~ */ UNSOLVED_JOURNAL #6576 /* ~The de'Arnise keep has been invaded

Daleson mentioned that Lord de'Arnise may still be alive, possibly in a dungeon that the man had boarded up long ago. Apparently he was caught trying to collect the pieces to a flail, the heads of which he kept apart throughout the keep, although Daleson didn't know why.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 32.0
  SAY #24688 /* ~She may help occasionally, but we're still servants and she's still the noble. She's foolin' herself with her charity, but she tries at least.~ */
  IF ~~ THEN REPLY #24695 /* ~How many trolls did you think were still here?~ */ GOTO 9
  IF ~~ THEN REPLY #24696 /* ~And how many of your fellows did you think were still alive?~ */ GOTO 31
  IF ~~ THEN REPLY #24697 /* ~All right then, I'll be off to do my dirty work. Try to keep out of harm's way, will you?~ */ GOTO 12
  IF ~~ THEN REPLY #24700 /* ~I've all I need from you. How about you start running, and we see how far you get?~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 9.2 10.2 11.2
  SAY #24701 /* ~I'll just be staying right here, thanks all the same. They ain't bothered to come get me yet, and if you go out there making trouble, I think this is the safest place for me. ~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 13 // from: 9.3 10.3 11.3
  SAY #24702 /* ~You can't be serious?! If I go running, they'll hear for sure, even if you don't kill me yourself. I'm dead either way, and they'll raise the alarm! You don't really want to do that, do you?~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Mazzy")~ THEN REPLY #24703 /* ~Of course not, just having a little fun with you. ~ */ GOTO 14
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Mazzy")~ THEN REPLY #24704 /* ~Best you start running and hope for the best. Don't make me say it again.~ */ GOTO 15
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 233
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 289
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZYJ~ 186
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #24705 /* ~I don't know much, but I know that wasn't funny. Please, leave me.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #24706 /* ~You... you're no better than the monsters out there. Have it your way, but make no mistake, you will pay for this in the long run, I just knows it!~ */
  IF ~~ THEN DO ~ReputationInc(-4)
EscapeArea()
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 38 37 36 35 34 17 even though they appear after this state */
~Global("ThreatenedDaleson","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #182 /* ~Best you keep moving. Them trolls will smell you even in here. The walls of the servants' quarters aren't that thick.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("TalkedDaleson","GLOBAL",0)
InParty("Nalia")
!Dead("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
See("Nalia")
~ THEN BEGIN 17 // from:
  SAY #183 /* ~Miss Nalia! What are you doing here? You never come to the servants' quarters, at least not in my memory.~ */
  IF ~~ THEN DO ~SetGlobal("EnteredAR1300","GLOBAL",3)
SetGlobal("TalkedDaleson","GLOBAL",1)
~ EXTERN ~NALIAJ~ 29
END

IF ~~ THEN BEGIN 18 // from:
  SAY #184 /* ~As you would have it, Miss Nalia. ~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 30
END

IF ~~ THEN BEGIN 19 // from:
  SAY #585 /* ~Mind your tongue, lout! That's a lady you are talking to! ~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 33
END

IF ~~ THEN BEGIN 20 // from:
  SAY #610 /* ~Right, she's one stuffed old biddy, isn't she? We got a saying for her kind, we do. South end of a northbound ogre...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 34
END

IF ~~ THEN BEGIN 21 // from:
  SAY #614 /* ~M-my apologies, Miss Nalia, I... I meant nothing...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 35
END

IF ~~ THEN BEGIN 22 // from:
  SAY #627 /* ~I have news of them, Miss Nalia, though it ain't all good. Lord de'Arnise was alive this morning, and I saw him taken into the keep by a real big troll, biggest I seen. Probably took him down to the...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 37
END

IF ~~ THEN BEGIN 23 // from:
  SAY #629 /* ~Yes, Miss Nalia. He fought bravely, but didn't make it to his flail, or perhaps didn't get enough parts. There is one hidden around here somewhere, I guess, but he never told anyone where.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 195
END

IF ~~ THEN BEGIN 24 // from:
  SAY #654 /* ~I seen maybe thirty trolls. They were bossing something called a "yuan-ti," but I don't know how many of those there are. Weird things, but everything about this is odd.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #5825 /* ~The de'Arnise keep has been invaded

Daleson told me that there were about thirty trolls within the keep, and one very large one that seemed to be in charge. He also mentioned the yuan-ti that seem to be here as well, though he did not know their numbers.~ */ GOTO 46
END

IF ~~ THEN BEGIN 25 // from:
  SAY #656 /* ~Now here, I'll respect yer wishes, but I'll not have you dress it up none. Tell it for what it is.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 41
END

IF ~~ THEN BEGIN 26 // from:
  SAY #658 /* ~Never, Miss Nalia! They got but barest of service for me life. I would never...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 42
END

IF ~~ THEN BEGIN 27 // from:
  SAY #660 /* ~Yes, Miss Nalia. ~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 14.0 27.0 33.0
  SAY #39777 /* ~Oh! There was something else as well! I don't know if it will help, but I'd best tell you anyway. The big troll, he's got a whole pack of nasty-looking monsters that dig like mad.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 29 // from: 1.0 2.0 3.0 4.0
  SAY #40165 /* ~If you are here at her request, then you might at least mean well, though we shall see if you actually accomplish anything. Miss Nalia is a caring noble, but she is still a noble by any measure.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 30 // from: 4.2
  SAY #40171 /* ~I ain't no threat to the likes of you. If you're here to loot the place, can I ask that you at least kill enough of those trolls so's the rest of us can get away?~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 31 // from: 5.1 6.1 7.1 8.1 9.0 11.1
  SAY #40173 /* ~I don't know. I seen a few make a break for it, but they were killed as they ran. Maybe a few are hidden here or there. I know Lord de'Arnise is still alive—at least, he was this morning.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 32 // from: 5.2 6.2 7.2 8.2 9.1 10.1
  SAY #40177 /* ~She means well... a little too well. Thinks she's gotta help all of us "peasants." She sneaks out now and then and skulks around our taverns and such, as if it makes her "understand" us. ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 33 // from: 12.0
  SAY #40178 /* ~If you do see Miss Nalia, let her tag along. She knows this place better than anyone, or at least thinks she does. One's as good as the other sometimes, and it's better than going blind. ~ */
  IF ~~ THEN GOTO 28
END

IF WEIGHT #2 ~False()~ THEN BEGIN 34 // from:
  SAY #40182 /* ~Good day to you, my <PRO_LADYLORD>. You remember your stable boy, Daleson? Glad t' see you carryin' on after Lord de'Arnise... an' not them Roenall folks.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~False()~ THEN BEGIN 35 // from:
  SAY #40183 /* ~Well, my <PRO_LADYLORD>, maybe Nalia made a mistake puttin' you in charge. Hopefully, she changes her mind before you ruin everythin'. I ain't stayin' though.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #4 ~False()~ THEN BEGIN 36 // from:
  SAY #40184 /* ~Hullo, Nalia. Good t' see you're in good health an' all. You done well for Lord de'Arnise, you have... Hopefully, this <CHARNAME> rules as good as your father did.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~False()~ THEN BEGIN 37 // from:
  SAY #40185 /* ~Nalia... don't you think this has gone on far enough? <CHARNAME> ain't no <PRO_LADYLORD> t' follow yer father. Almost rather'd see a Roenall here than that sort. Think about it, girl.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~False()~ THEN BEGIN 38 // from:
  SAY #40186 /* ~Hullo to you, <SIRMAAM>. Just Daleson, the stableboy here.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 39 // from: 28.0
  SAY #40189 /* ~I had to feed 'em, and nothing gets between them and their food. Abandoned their post for the dog stew I made. Had to kill four dogs per meal. Disgusting! ~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #40190 /* ~They guard the main room of the dungeon, but they feed in one of the cells... to the south down the hall, in the back of the room where they first broke in. ~ */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #40194 /* ~Just wanted to warn you about them. They almost killed me, and all I was doing was dropping their food in the cell. Nothing keeps them from their food.~ */
  IF ~!IsValidForPartyDialog("Nalia")
~ THEN REPLY #40198 /* ~Thank you, Daleson. I'll be on my way now. Good luck to you.~ */ UNSOLVED_JOURNAL #16002 /* ~The de'Arnise keep has been invaded

The servant, Daleson, did have one piece of information that may be useful. The leader of the trolls keeps a pack of strange animals that eat dog stew, and when they get fed nothing stands between them and their food. Apparently, Daleson had to sneak into their cell, down the hall where they first broke in, to place the food there and they abandoned their posts and almost killed him to get at it.~ */ GOTO 43
  IF ~IsValidForPartyDialog("Nalia")
~ THEN UNSOLVED_JOURNAL #16002 /* ~The de'Arnise keep has been invaded

The servant, Daleson, did have one piece of information that may be useful. The leader of the trolls keeps a pack of strange animals that eat dog stew, and when they get fed nothing stands between them and their food. Apparently, Daleson had to sneak into their cell, down the hall where they first broke in, to place the food there and they abandoned their posts and almost killed him to get at it.~ */ EXTERN ~NALIAJ~ 194
END

IF ~~ THEN BEGIN 42 // from:
  SAY #40202 /* ~Yes, Miss Nalia. Before I go, remember to use fire against trolls when they fall down, otherwise they'll get up again.~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #20986 /* ~The de'Arnise keep has been invaded

I've been told that to kill a troll, you must use fire against them when they fall down. Otherwise, they'll get up again.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #40203 /* ~I hope this all works out. Be hard finding another place as comfortable as this. Remember to use fire on the trolls when they fall down, otherwise they'll get up again.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #20986 /* ~The de'Arnise keep has been invaded

I've been told that to kill a troll, you must use fire against them when they fall down. Otherwise, they'll get up again.~ */ EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #40211 /* ~As you would have it, Miss Nalia.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 38
END

IF ~~ THEN BEGIN 45 // from: 31.0
  SAY #41584 /* ~He was trying to get the parts for his flail. He kept it in pieces and would never say why he left it like that. Wasn't my place to ask, really.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 46 // from: 24.0
  SAY #59896 /* ~They seem to be going out of their way to not damage the keep. Never heard of careful trolls, but maybe they just like the cellar better. The cellar is...~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 40
END
