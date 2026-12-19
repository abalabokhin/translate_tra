// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHGUA1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHGUA1~

IF ~  NumberOfTimesTalkedTo(0)
Global("OHR_BRIDGE_PASS","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #78934 /* ~Halt! Who goes there?~ */
  IF ~~ THEN REPLY #78935 /* ~Those who seek the truth in darkness and the light.~ */ GOTO 1
  IF ~  Global("OHR_CULT_PASSW","GLOBAL",1)
~ THEN REPLY #78936 /* ~The brightest light casts the darkest shadow.~ */ GOTO 28
  IF ~~ THEN REPLY #78937 /* ~Do you think guards ever get bored hollering "Halt! Who goes there?" I would.~ */ GOTO 2
  IF ~~ THEN REPLY #78938 /* ~My name is unimportant. What matters is my purpose.~ */ GOTO 15
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #78939 /* ~How did you find this place?~ */
  IF ~~ THEN REPLY #78940 /* ~The Twofold Truth was revealed to us by a monk named Hammerhelm, formerly of the Sun Soul order.~ */ GOTO 9
  IF ~~ THEN REPLY #78941 /* ~Everyone knows where to find the secret temple of the Twofold Trust. It's the buzz of Hillock Court.~ */ GOTO 5
  IF ~~ THEN REPLY #78942 /* ~What does it matter? I'm here now.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #78943 /* ~Answer my question.~ */
  IF ~~ THEN REPLY #78944 /* ~I am <CHARNAME>.~ */ GOTO 15
  IF ~~ THEN REPLY #78945 /* ~"Halt! Who goes there?" "Answer my question." It's like every guard who ever lived was forced to read from the same tired script.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #78946 /* ~I'll answer your question with one of my own: How many dead guards does it take for me to walk across this bridge? The answer's entirely up to you.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #78946 /* ~I'll answer your question with one of my own: How many dead guards does it take for me to walk across this bridge? The answer's entirely up to you.~ */ GOTO 17
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #78947 /* ~Aye, and you'll go now too, if you don't answer my question.~ */
  IF ~~ THEN REPLY #78948 /* ~A monk named Hammerhelm, once a member of the Sun Soul order, told us we should come here to learn more of the Twofold Truth.~ */ GOTO 9
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78949 /* ~I could skin a cat with a spoon, but why would I want to? Let's do things the easy way: I want to cross the bridge. What will it take to make that happen?~ */ GOTO 30
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78949 /* ~I could skin a cat with a spoon, but why would I want to? Let's do things the easy way: I want to cross the bridge. What will it take to make that happen?~ */ GOTO 4
  IF ~~ THEN REPLY #78950 /* ~Then... I guess I'll just be going.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #78951 /* ~Stand aside, dolt. I've business in the temple.~ */ GOTO 29
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #78951 /* ~Stand aside, dolt. I've business in the temple.~ */ GOTO 33
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #78952 /* ~Can't do it, <PRO_RACE>. Letting you cross is more than my life's worth.~ */
  IF ~~ THEN REPLY #78953 /* ~Oh well. You can't say I didn't try.~ */ EXIT
  IF ~~ THEN REPLY #78954 /* ~I couldn't agree more.~ */ GOTO 17
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #78955 /* ~It is?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78956 /* ~You didn't know? The Twofold Trust's popularity flies higher than—whatever bird flies particularly high. Ornithology is for peasants. I'm shocked you haven't been inundated with applicants.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78956 /* ~You didn't know? The Twofold Trust's popularity flies higher than—whatever bird flies particularly high. Ornithology is for peasants. I'm shocked you haven't been inundated with applicants.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78957 /* ~Nah, not really. But I had you going, didn't I?~ */ GOTO 6
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78957 /* ~Nah, not really. But I had you going, didn't I?~ */ GOTO 7
  IF ~~ THEN REPLY #78958 /* ~You are too stupid to live. Allow me to rectify that.~ */ GOTO 17
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #78959 /* ~Hah! A worthy jest, <PRO_RACE>. But seriously, now.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 7 // from: 2.1 5.1 5.3
  SAY #78960 /* ~This is no place for jests, <PRO_RACE>. ~ */
  IF ~~ THEN GOTO 15
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 295
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #78961 /* ~There have been a few...~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78962 /* ~Steel yourself, my good man. A wave of would-be Trustees the likes of which you've never seen is about to crash down upon you. Now, if you'd be so good as to let me cross the bridge?~ */ GOTO 35
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78962 /* ~Steel yourself, my good man. A wave of would-be Trustees the likes of which you've never seen is about to crash down upon you. Now, if you'd be so good as to let me cross the bridge?~ */ GOTO 15
END

IF ~~ THEN BEGIN 9 // from: 1.0 3.0
  SAY #78963 /* ~Don't know the man.~ */
  IF ~~ THEN REPLY #78964 /* ~I hardly see how that's our problem.~ */ GOTO 10
  IF ~~ THEN REPLY #78965 /* ~And I don't know you. That's the problem with people, don't you think? There are so damn many of them.~ */ GOTO 15
  IF ~  Global("OH5100_START","GLOBAL",1)
CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #78966 /* ~What you don't know could fill Resurrection Gorge. Stand aside.~ */ GOTO 35
  IF ~  Global("OH5100_START","GLOBAL",1)
OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #78966 /* ~What you don't know could fill Resurrection Gorge. Stand aside.~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #78967 /* ~Getting across this bridge is your problem. And you'll not do so without my leave.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78968 /* ~Forgive me, gentle guardsman. What can I do to attain permission to cross your bridge?~ */ GOTO 11
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78968 /* ~Forgive me, gentle guardsman. What can I do to attain permission to cross your bridge?~ */ GOTO 12
  IF ~~ THEN REPLY #78969 /* ~Yeah, all right, you've made your point. What do I have to do to get across?~ */ GOTO 15
  IF ~~ THEN REPLY #78970 /* ~Well. If that's the way you're going to be about it, I guess I'll just have to leave. But know this: You've just made a powerful enemy. I'd watch my back if I were you.~ */ EXIT
  IF ~~ THEN REPLY #78971 /* ~I guess you'd best be leaving then.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #78972 /* ~That's more like it.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #78973 /* ~Watch your tone, <PRO_RACE>.~ */
  IF ~~ THEN GOTO 15
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 296
END

IF ~~ THEN BEGIN 13 // from: 10.4 27.3
  SAY #78974 /* ~I know not from whence you came, but your journey ends here, <PRO_RACE>!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.3
  SAY #78975 /* ~You don't give the orders here, <PRO_RACE>. Now answer my question.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 0.3 2.0 6.0 7.0 8.1 9.1 10.2 11.0 12.0 14.0 18.0
  SAY #78976 /* ~What's your purpose here?~ */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #78977 /* ~We would join the Twofold Trust.~ */ GOTO 35
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #78977 /* ~We would join the Twofold Trust.~ */ GOTO 19
  IF ~  Global("OHR_GUARD_OPT_CHOSEN","LOCALS",0)
~ THEN REPLY #78978 /* ~I heard Collus Darathon was on the lookout for prospective bridge guards. Do you know anything about that?~ */ DO ~SetGlobal("OHR_GUARD_OPT_CHOSEN","LOCALS",1)
~ GOTO 16
  IF ~~ THEN REPLY #78979 /* ~All you need know is that it begins with your demise.~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.2
  SAY #78980 /* ~What? Who told you that?~ */
  IF ~~ THEN REPLY #78981 /* ~Forgive me, friend. I was just making a joke.~ */ GOTO 18
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78982 /* ~You didn't know? There are signs posted all over the villages from here to Athkatla. "Wanted: Bridge guards. Apply in person to secret Twofold Temple. Bring resume incl. recommendations."~ */ GOTO 22
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78982 /* ~You didn't know? There are signs posted all over the villages from here to Athkatla. "Wanted: Bridge guards. Apply in person to secret Twofold Temple. Bring resume incl. recommendations."~ */ GOTO 23
  IF ~~ THEN REPLY #78983 /* ~You did, when you suddenly died in the next thirty seconds.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 2.3 4.1 5.4 15.3 16.3 28.1 28.3 30.1 31.1 34.2 34.3
  SAY #78984 /* ~On your guard, cur!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 16.0
  SAY #78985 /* ~Huh. I don't get it.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 19 // from: 15.1
  SAY #86891 /* ~And how bad do you want to do that?~ */
  IF ~~ THEN REPLY #86892 /* ~What are you suggesting?~ */ GOTO 30
  IF ~~ THEN REPLY #86893 /* ~How bad do you want to stop me?~ */ GOTO 20
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #86894 /* ~Badly enough to kill someone stupid enough to stand in my way.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #86894 /* ~Badly enough to kill someone stupid enough to stand in my way.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #86895 /* ~It's not that I want to stop you. That's just my job, y'see—what I get paid to do. Now, speaking hypothetically, if someone wanted me to do a job for them, say, let 'em pass when they don't know the password...~ */
  IF ~~ THEN REPLY #86896 /* ~Yes?~ */ GOTO 30
END

IF ~~ THEN BEGIN 21 // from: 19.3
  SAY #86897 /* ~Wrong answer, friend.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 16.1
  SAY #78986 /* ~That doesn't make any sense...~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #78987 /* ~No, it really doesn't. You're doing such a fantastic job, after all; why would they need anyone else?~ */ GOTO 24
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #78987 /* ~No, it really doesn't. You're doing such a fantastic job, after all; why would they need anyone else?~ */ GOTO 25
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78988 /* ~I know it's weird, but a job's a job.~ */ GOTO 26
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78988 /* ~I know it's weird, but a job's a job.~ */ GOTO 23
  IF ~~ THEN REPLY #78989 /* ~How is it someone whose skull has never known the moist, warm touch of a brain can remember to breathe?~ */ GOTO 31
END

IF ~~ THEN BEGIN 23 // from: 16.2 22.3 25.0
  SAY #78990 /* ~Naw, naw, you're yanking my leg.~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78991 /* ~You got me! But admit it, I had you going for a second there, didn't I?~ */ GOTO 26
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78991 /* ~You got me! But admit it, I had you going for a second there, didn't I?~ */ GOTO 27
END

IF ~~ THEN BEGIN 24 // from: 22.0
  SAY #78992 /* ~Well, thank you for that.~ */
  IF ~~ THEN REPLY #78993 /* ~Not at all. I firmly believe in giving credit where it's due. Now, if you'd be so good to let me pass?~ */ GOTO 35
END

IF ~~ THEN BEGIN 25 // from: 22.1
  SAY #78994 /* ~Well, I mean, I'm only good for eight, maybe ten hours at a stretch, but Hornung— Wait a second. This doesn't add up.~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 26 // from: 22.2 23.0
  SAY #78995 /* ~Hah! You got me good, <PRO_RACE>. ~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #78996 /* ~It's good to laugh, isn't it? Now if you'll excuse me, I have business in the temple.~ */ GOTO 35
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #78996 /* ~It's good to laugh, isn't it? Now if you'll excuse me, I have business in the temple.~ */ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 23.1 26.1
  SAY #78997 /* ~You think you're funny, <PRO_RACE>? Keep laughing—maybe you'll find out how funny you are with a knee in your gut.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #78998 /* ~Humor really is a cultural thing, isn't it? Moving on: I am here to join the Twofold Trust. I'd be grateful if you'd let me pass.~ */ GOTO 29
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #78998 /* ~Humor really is a cultural thing, isn't it? Moving on: I am here to join the Twofold Trust. I'd be grateful if you'd let me pass.~ */ GOTO 34
  IF ~~ THEN REPLY #78999 /* ~Speaking as someone whose seen a fair share of swords in guts, I can tell you with some certainty that the comedy potential in that premise is limited, at best.~ */ GOTO 28
  IF ~~ THEN REPLY #79000 /* ~I gather that was a threat. I guarantee it was a mistake. Your final one, in fact.~ */ GOTO 13
END

IF ~~ THEN BEGIN 28 // from: 0.1 27.2
  SAY #79001 /* ~Huh?~ */
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79002 /* ~I seek to join the Twofold Trust. Please stand aside so I can be about my business.~ */ GOTO 35
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79002 /* ~I seek to join the Twofold Trust. Please stand aside so I can be about my business.~ */ GOTO 17
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79003 /* ~Look, let's cut through the brush here. I want to cross the bridge. What's it going to take to make that happen?~ */ GOTO 30
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79003 /* ~Look, let's cut through the brush here. I want to cross the bridge. What's it going to take to make that happen?~ */ GOTO 17
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #79004 /* ~What's the best way to put this...? Ah, I've got it: Get out of my way or die, worm.~ */ GOTO 35
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #79004 /* ~What's the best way to put this...? Ah, I've got it: Get out of my way or die, worm.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 3.4 27.0 28.5
  SAY #79005 /* ~Aye, all right. Go ahead.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BRIDGE_PASS","LOCALS",1)
AddJournalEntry(85039,INFO)
MoveToPointNoInterrupt([1655.3069])
Face(SW)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 3.1 19.0 20.0 28.2 34.1
  SAY #79006 /* ~I think 200 gold should get you across the bridge safe and sound.~ */
  IF ~  PartyGoldGT(199)
~ THEN REPLY #79007 /* ~I'm glad we could come to an agreement.~ */ DO ~TakePartyGold(200)
SetGlobal("OHR_OH4100_BRIBE","GLOBAL",1)
~ GOTO 35
  IF ~~ THEN REPLY #79008 /* ~During the excruciating agony you're about to endure, I want you to keep this uppermost in your mind: Your life is worth less than 200 gold pieces.~ */ GOTO 17
END

IF ~~ THEN BEGIN 31 // from: 22.4
  SAY #79009 /* ~What're you getting at?~ */
  IF ~~ THEN REPLY #79010 /* ~You're not very smart, are you? Quite the opposite, in fact. You're stupid. A dunderheaded moron. An idiot. A cretin. An oaf of such staggering thick-headedness that even other oafs look at you and say, "Wow, what a dimwitted simpleton he is." You're an imbecile, a dolt, a lackwit so lacking in wits that I can feel my mind growing more sluggish and dull each passing second I talk with you. You're senseless, obtuse, laughably thick: a clodpate. In short, what I'm saying, you lethargic dullard, is that you're a brainless lout too stupid to live. Therefore, and I say this with absolutely no regret whatsoever, I am going to kill you.~ */ GOTO 32
  IF ~~ THEN REPLY #79011 /* ~You know I'll never get the last minute of my life back. For that, you must pay the ultimate price.~ */ GOTO 17
  IF ~~ THEN REPLY #79012 /* ~This conversation is over. Which is something it shares in common with your life.~ */ GOTO 33
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #79013 /* ~Huh?~ */
  IF ~~ THEN REPLY #79014 /* ~Just draw your sword and die, already.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 3.5 31.2 32.0
  SAY #79015 /* ~You think I'm stupid, <PRO_RACE>? I'll show you stupid!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 297
END

IF ~~ THEN BEGIN 34 // from: 27.1
  SAY #79016 /* ~Sorry, <PRO_RACE>. Letting you cross is more than my life's worth.~ */
  IF ~~ THEN REPLY #79017 /* ~Oh well. You can't say I didn't try.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79018 /* ~This bush has been beaten to death and back again, so let's get down to business. I want to cross the bridge. What's it going to take to make that happen?~ */ GOTO 30
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79018 /* ~This bush has been beaten to death and back again, so let's get down to business. I want to cross the bridge. What's it going to take to make that happen?~ */ GOTO 17
  IF ~~ THEN REPLY #79019 /* ~I couldn't agree more.~ */ GOTO 17
END

IF ~~ THEN BEGIN 35 // from: 2.2 8.0 9.2 15.0 19.2 24.0 26.0 28.0 28.4 30.0
  SAY #79020 /* ~You may pass.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BRIDGE_PASS","LOCALS",1)
AddJournalEntry(85039,INFO)
MoveToPointNoInterrupt([1655.3069])
Face(SW)
~ EXIT
END

IF ~  Global("OHR_BRIDGE_PASS","LOCALS",1)
~ THEN BEGIN 36 // from:
  SAY #79021 /* ~I have already allowed you to cross, so cross!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from:
  SAY #96259 /* ~There! That's <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("OHR_BRIDGE_PASS","LOCALS",0)
~ THEN BEGIN 38 // from:
  SAY #86901 /* ~You again?~ */
  IF ~~ THEN REPLY #86902 /* ~Indeed, it is me again. I fear we've gotten off on the wrong foot.~ */ GOTO 43
  IF ~~ THEN REPLY #86903 /* ~Funny, I was about to say the same thing of you. When does your shift end?~ */ GOTO 39
  IF ~~ THEN REPLY #86904 /* ~Fear not, this is the last time you'll see me. Or indeed anything else, ever again.~ */ GOTO 41
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #86905 /* ~As far as you're concerned, it never ends. Now be off with you.~ */
  IF ~~ THEN REPLY #86906 /* ~I'll do that.~ */ GOTO 40
  IF ~~ THEN REPLY #86907 /* ~Okay, let's cut the crap. I can see you're a serious man. What's it going to take for you to let me cross this bridge?~ */ GOTO 42
  IF ~~ THEN REPLY #86908 /* ~As far as I'm concerned, your shift ends now, and your life along with it.~ */ GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 39.0 44.0
  SAY #86909 /* ~Don't think you'll be able to get past just because I'm not here, either. The other guys've been warned.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 38.2 39.2 42.1 43.2 46.1
  SAY #86910 /* ~HELP! HELP! WE ARE ATTACKED!~ */
  IF ~~ THEN DO ~CreateCreature("OHRHGUA3",[2597.2344],SW)
CreateCreature("OHRHGUA3",[2732.2424],SW)
CreateCreature("OHRHGUA3",[2692.2339],SW)
MoveToPointNoInterrupt([2600.2429])
Face(SW)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 39.1 44.1 47.0
  SAY #86911 /* ~I think 200 gold should see you across the bridge safe and sound.~ */
  IF ~  PartyGoldGT(199)
~ THEN REPLY #86912 /* ~I'm glad we could come to an agreement.~ */ DO ~TakePartyGold(200)
SetGlobal("OHR_OH4100_BRIBE","GLOBAL",1)
~ GOTO 48
  IF ~~ THEN REPLY #86913 /* ~During the excruciating agony you're about to endure, I want you to keep this uppermost in your mind: Your life is worth less than 200 gold pieces.~ */ GOTO 41
END

IF ~~ THEN BEGIN 43 // from: 38.0
  SAY #86914 /* ~Nah, our feet are all fine. I'm not letting you cross the bridge, 'cuz that's my job. But it's nothing personal, you understand.~ */
  IF ~~ THEN REPLY #86915 /* ~I do. The thing is, I really need to cross this bridge.~ */ GOTO 46
  IF ~~ THEN REPLY #86916 /* ~Well, I appreciate that. Almost as much as I'd appreciate you getting the hell out of my way.~ */ GOTO 44
  IF ~~ THEN REPLY #86917 /* ~Unfortunately, I'm taking it very personally. And that's going to be a problem for you, albeit a short-lived one.~ */ GOTO 41
END

IF ~~ THEN BEGIN 44 // from: 43.1
  SAY #86918 /* ~Sorry, friend. Can't do it.~ */
  IF ~~ THEN REPLY #86919 /* ~Very well. I guess I'll just be on my way, then.~ */ GOTO 40
  IF ~~ THEN REPLY #86920 /* ~Okay, let's cut the crap. I can see you're a serious man. What's it going to take for you to let me cross this bridge?~ */ GOTO 42
  IF ~~ THEN REPLY #86921 /* ~Stand aside or be walked over. What's it going to be?~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.2
  SAY #86922 /* ~You're challenging me? You didn't look the suicidal type, but I guess there really is no telling, is there?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 43.0
  SAY #86923 /* ~Seems to me you've got yourself a problem, then.~ */
  IF ~~ THEN REPLY #86924 /* ~Perhaps you can help me solve it. How much is letting me cross worth to you?~ */ GOTO 47
  IF ~~ THEN REPLY #86925 /* ~Not as big as the one you're about to have.~ */ GOTO 41
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #86926 /* ~Let me give that one a little thought...~ */
  IF ~~ THEN GOTO 42
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 298
END

IF ~~ THEN BEGIN 48 // from: 42.0
  SAY #86928 /* ~Pass, friend.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_BRIDGE_PASS","LOCALS",1)
AddJournalEntry(85039,INFO)
MoveToPointNoInterrupt([1655.3069])
Face(SW)
~ EXIT
END
