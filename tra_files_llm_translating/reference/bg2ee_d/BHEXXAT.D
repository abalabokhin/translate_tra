// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHEXXAT.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHEXXAT~

IF ~~ THEN BEGIN 0 // from:
  SAY #98733 /* ~It is curious, wizard. You keep your hood up more than I do, and with less cause.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 20
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BEDWIN~ 107
END

IF ~~ THEN BEGIN 1 // from:
  SAY #98736 /* ~It's no fashion choice—at least no modern fashion. Most every Thayan I've met has been too happy to display his shaven head.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 21
END

IF ~~ THEN BEGIN 2 // from:
  SAY #98946 /* ~It's never too late to start.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 88
END

IF ~~ THEN BEGIN 3 // from:
  SAY #98948 /* ~I couldn't help but notice you were... less than eager to speak with me before now.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 89
END

IF ~~ THEN BEGIN 4 // from:
  SAY #98950 /* ~I know what you did not want, Rasaad. The question is what you do want.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 90
END

IF ~~ THEN BEGIN 5 // from:
  SAY #98952 /* ~Considering a walk on the dark side?~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 91
END

IF ~~ THEN BEGIN 6 // from:
  SAY #98955 /* ~A little bit. I am curious as to why you ask.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 93
END

IF ~~ THEN BEGIN 7 // from:
  SAY #98957 /* ~I heard. I am truly sorry for your loss.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 94
END

IF ~~ THEN BEGIN 8 // from:
  SAY #98959 /* ~You would see him returned? As an undead, perhaps?~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 95
END

IF ~~ THEN BEGIN 9 // from:
  SAY #100272 /* ~This is good. Let me tell you what it is to be unliving, Rasaad.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #98966 /* ~It's cold. And dark, and hard. But mostly, it's cold.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #98967 /* ~If you want my advice, it is this: Let your brother lie. You'll both be happier that way.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 96
END

IF ~~ THEN BEGIN 12 // from:
  SAY #98969 /* ~It was my pleasure. If there's anything else I can do for you, you know where to find me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #99793 /* ~Just one? I hope it isn't "die."~ */
  IF ~~ THEN EXTERN ~BDORN~ 87
END

IF ~~ THEN BEGIN 14 // from:
  SAY #99795 /* ~Please? I was led to believe that Dorn Il-Khan takes what he wants.~ */
  IF ~~ THEN EXTERN ~BDORN~ 88
END

IF ~~ THEN BEGIN 15 // from:
  SAY #99797 /* ~A surprising admission, coming from someone of your background.~ */
  IF ~~ THEN EXTERN ~BDORN~ 89
END

IF ~~ THEN BEGIN 16 // from:
  SAY #99799 /* ~An amusing notion, but no.~ */
  IF ~~ THEN EXTERN ~BDORN~ 90
END

IF ~~ THEN BEGIN 17 // from:
  SAY #99801 /* ~To become a vampire? Simple. Find one who's willing to turn you.~ */
  IF ~~ THEN EXTERN ~BDORN~ 91
END

IF ~~ THEN BEGIN 18 // from:
  SAY #99803 /* ~You, and all who would willingly submit to this accursed existence.~ */
  IF ~~ THEN EXTERN ~BDORN~ 92
END

IF ~~ THEN BEGIN 19 // from:
  SAY #99805 /* ~You've nothing I want.~ */
  IF ~~ THEN EXTERN ~BDORN~ 93
END

IF ~~ THEN BEGIN 20 // from:
  SAY #99807 /* ~If I do, I will. But I won't.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Aerie")
!AreaType(DUNGEON)
Global("OHH_aerie","GLOBAL",0)
~ THEN BEGIN 21 // from:
  SAY #98330 /* ~Can I help you, Aerie?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_aerie","GLOBAL",1)
~ EXTERN ~BAERIE~ 459
END

IF ~~ THEN BEGIN 22 // from:
  SAY #98332 /* ~Forgive me. You look like you've something on your mind. Something you'd like to say to me, perhaps?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 460
END

IF ~~ THEN BEGIN 23 // from:
  SAY #98334 /* ~For what?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 461
END

IF ~~ THEN BEGIN 24 // from:
  SAY #98336 /* ~What are you apologizing for? You've done nothing wrong.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 462
END

IF ~~ THEN BEGIN 25 // from:
  SAY #98338 /* ~Feel sorry.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 463
END

IF ~~ THEN BEGIN 26 // from:
  SAY #98340 /* ~You're my friend, Aerie. I don't want you to be sorry. I want you to be happy.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 464
END

IF ~~ THEN BEGIN 27 // from:
  SAY #98342 /* ~Aren't we?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 465
END

IF ~~ THEN BEGIN 28 // from:
  SAY #98344 /* ~There's not much I can do about that.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 466
END

IF ~~ THEN BEGIN 29 // from:
  SAY #98346 /* ~That's a shame—I'm better qualified to talk about it than most. I see I'm making you nervous—now I'm the one who must apologize.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 467
END

IF ~~ THEN BEGIN 30 // from:
  SAY #98348 /* ~I'll go now. If you stop being sorry and want to talk to me about—anything, really—by all means, let me know.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 468
END

IF ~  IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Aerie")
!AreaType(DUNGEON)
Global("OHH_aerie","GLOBAL",1)
~ THEN BEGIN 31 // from:
  SAY #99071 /* ~I believe I make Aerie uncomfortable, <CHARNAME>.~ */
  IF ~~ THEN REPLY #99072 /* ~I believe you're right.~ */ DO ~SetGlobal("OHH_aerie","GLOBAL",2)
~ GOTO 32
  IF ~~ THEN REPLY #99073 /* ~You make a lot of people uncomfortable, Hexxat.~ */ DO ~SetGlobal("OHH_aerie","GLOBAL",2)
~ GOTO 32
  IF ~~ THEN REPLY #99074 /* ~Few things don't. Ignore her—she needs to toughen up.~ */ DO ~SetGlobal("OHH_aerie","GLOBAL",2)
~ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.0 31.1
  SAY #99075 /* ~Is there anything I could do to make her more at ease with me?~ */
  IF ~~ THEN REPLY #99076 /* ~I fear not. Her prejudice is a wall no undead will ever breach.~ */ GOTO 37
  IF ~~ THEN REPLY #99077 /* ~Yes. You could die.~ */ GOTO 33
  IF ~~ THEN REPLY #99078 /* ~Not much. Keep your distance and I'm sure she'll do the same.~ */ GOTO 38
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #99079 /* ~I don't value her comfort quite that much—at least not at the moment. But I'll bear it in mind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #99080 /* ~She's tougher than you think. If she gets any tougher, I might have a problem.~ */
  IF ~~ THEN REPLY #99081 /* ~You can handle it.~ */ GOTO 35
  IF ~~ THEN REPLY #99082 /* ~We'll deal with that when the time comes.~ */ GOTO 35
  IF ~~ THEN REPLY #99083 /* ~If Aerie poses you a problem, you're in serious trouble.~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 34.0 34.1 37.0 37.1 38.0
  SAY #99084 /* ~As you say.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.2
  SAY #99085 /* ~You may be right.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 32.0
  SAY #99086 /* ~This could pose a problem.~ */
  IF ~~ THEN REPLY #99087 /* ~I'm sure you can handle it.~ */ GOTO 35
  IF ~~ THEN REPLY #99088 /* ~You've had worse problems.~ */ GOTO 35
  IF ~~ THEN REPLY #99089 /* ~If Aerie poses you a problem, you're in serious trouble.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 32.2 37.2
  SAY #99090 /* ~She's tougher than you think, <CHARNAME>—tougher than she thinks. If she ever realizes what she's capable of, I might find myself on the wrong end of a stake.~ */
  IF ~~ THEN REPLY #99091 /* ~You're a resourceful woman. I'm sure you can handle it.~ */ GOTO 35
  IF ~~ THEN REPLY #99092 /* ~If that happens, do what you must.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.1
  SAY #99093 /* ~I always do.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from:
  SAY #99099 /* ~I'm glad you think so.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 606
END

IF ~~ THEN BEGIN 41 // from:
  SAY #99101 /* ~There is no darkness within me, Anomen. I am just a woman making her way in the world.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 607
END

IF ~~ THEN BEGIN 42 // from:
  SAY #99103 /* ~I'd rather you didn't.~ */
  IF ~~ THEN REPLY #99104 /* ~I'd also rather you didn't.~ */ EXTERN ~BANOMEN~ 608
  IF ~~ THEN REPLY #99105 /* ~Keep your sword in your sheath, Anomen. Hexxat's a friend.~ */ EXTERN ~BANOMEN~ 609
  IF ~~ THEN REPLY #99106 /* ~I'd like to see him try.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.2
  SAY #99111 /* ~I'll not fight for your entertainment.~ */
  IF ~~ THEN REPLY #99112 /* ~A shame. Be off with you, then.~ */ GOTO 44
  IF ~~ THEN REPLY #99113 /* ~Aww. Are you sure?~ */ GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 43.0 46.0
  SAY #99114 /* ~As you wish. If you change your mind, you know where to find me.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",0)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 45 // from:
  SAY #99116 /* ~Give me a chance to change that, Anomen. I promise you won't regret it.~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 610
END

IF ~~ THEN BEGIN 46 // from: 43.1
  SAY #99121 /* ~Quite.~ */
  IF ~~ THEN REPLY #99122 /* ~If you don't value my company enough to fight for it, then I guess we're finished.~ */ GOTO 44
  IF ~~ THEN REPLY #99123 /* ~Hexxat makes better company than you, Anomen. I'm afraid this is where we part ways.~ */ EXTERN ~BANOMEN~ 611
END

IF ~~ THEN BEGIN 47 // from:
  SAY #99138 /* ~I couldn't help but overhear.~ */
  IF ~~ THEN REPLY #99139 /* ~You have sharp ears.~ */ GOTO 54
  IF ~~ THEN REPLY #99140 /* ~A common complaint of those who eavesdrop.~ */ GOTO 48
  IF ~~ THEN REPLY #99141 /* ~And then you couldn't help but interject.~ */ GOTO 55
END

IF ~~ THEN BEGIN 48 // from: 47.1
  SAY #99142 /* ~Old habits die hard.~ */
  IF ~~ THEN REPLY #99143 /* ~They aren't the only thing.~ */ GOTO 49
  IF ~~ THEN REPLY #99144 /* ~Especially when no effort's been made to kill them.~ */ GOTO 49
  IF ~~ THEN REPLY #99145 /* ~No bad thing when they're useful ones.~ */ GOTO 56
END

IF ~~ THEN BEGIN 49 // from: 48.0 48.1 54.0 55.0 56.0
  SAY #99146 /* ~I gather my presence concerns you, Cernd?~ */
  IF ~~ THEN EXTERN ~BCERND~ 110
END

IF ~~ THEN BEGIN 50 // from:
  SAY #99148 /* ~Few things do anymore. Tell me of this natural order I am an affront to.~ */
  IF ~~ THEN EXTERN ~BCERND~ 111
END

IF ~~ THEN BEGIN 51 // from:
  SAY #99150 /* ~And yet I do live.~ */
  IF ~~ THEN EXTERN ~BCERND~ 112
END

IF ~~ THEN BEGIN 52 // from:
  SAY #99152 /* ~Surely my existence is proof that your understanding of the natural order is flawed.~ */
  IF ~~ THEN EXTERN ~BCERND~ 113
END

IF ~~ THEN BEGIN 53 // from:
  SAY #99154 /* ~Nature encompasses all. To go against it is to become a part of it. If I were truly unnatural, I could not be.~ */
  IF ~~ THEN EXTERN ~BCERND~ 114
END

IF ~~ THEN BEGIN 54 // from: 47.0
  SAY #99156 /* ~You have to, in my line of work.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 55 // from: 47.2
  SAY #99157 /* ~It seemed fair, seeing as I was the topic under discussion.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 56 // from: 48.2
  SAY #99159 /* ~As perceptive as always, <CHARNAME>.~ */
  IF ~~ THEN GOTO 49
END

IF ~~ THEN BEGIN 57 // from:
  SAY #99161 /* ~This rag?~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 122
END

IF ~~ THEN BEGIN 58 // from:
  SAY #99163 /* ~You're seeing it now.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 123
END

IF ~~ THEN BEGIN 59 // from:
  SAY #99165 /* ~I'd rather you didn't.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 124
END

IF ~~ THEN BEGIN 60 // from:
  SAY #99169 /* ~What would you know?~ */
  IF ~~ THEN EXTERN ~BHAERDA~ 175
END

IF ~~ THEN BEGIN 61 // from:
  SAY #99171 /* ~I took a boat.~ */
  IF ~~ THEN EXTERN ~BHAERDA~ 176
END

IF ~~ THEN BEGIN 62 // from:
  SAY #99173 /* ~Ill winds. I prefer not to speak of them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #99175 /* ~Of course, Imoen. What can I do for you?~ */
  IF ~~ THEN EXTERN ~BIMOEN2~ 23
END

IF ~~ THEN BEGIN 64 // from:
  SAY #99177 /* ~With what?~ */
  IF ~~ THEN EXTERN ~BIMOEN2~ 24
END

IF ~~ THEN BEGIN 65 // from:
  SAY #99179 /* ~I think I know what you thought.~ */
  IF ~~ THEN EXTERN ~BIMOEN2~ 25
END

IF ~~ THEN BEGIN 66 // from:
  SAY #99181 /* ~I wish I had more to offer, Imoen. I sympathize with your plight—how could I not? But though I've been undead for centuries, it's still largely a new experience for me, thanks to the circumstances of my turning.~ */
  IF ~~ THEN EXTERN ~BIMOEN2~ 26
END

IF ~~ THEN BEGIN 67 // from:
  SAY #99183 /* ~Yes. It does.~ */
  IF ~~ THEN EXTERN ~BIMOEN2~ 27
END

IF ~~ THEN BEGIN 68 // from:
  SAY #99185 /* ~My pleasure.~ */
  IF ~~ THEN REPLY #99186 /* ~Was that true, Hexxat? Does it get easier?~ */ GOTO 69
  IF ~~ THEN REPLY #99187 /* ~It was good of you to say that.~ */ GOTO 70
  IF ~~ THEN REPLY #99188 /* ~Why did you lie to Imoen, Hexxat?~ */ GOTO 71
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #99189 /* ~It's what she needed to hear. With luck, she'll never have to find out.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 68.1
  SAY #99190 /* ~I can be a good person when the occasion calls for it. Unfortunately, such occasions are few and far between.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from: 68.2
  SAY #99191 /* ~She'd find little solace in the truth. I told her what she needed to hear.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #99193 /* ~I'd have been happier simply suspecting as much.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 480
END

IF ~~ THEN BEGIN 73 // from:
  SAY #99195 /* ~As do I.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 481
END

IF ~~ THEN BEGIN 74 // from:
  SAY #99197 /* ~Thank you, Jaheira. I shall try to prove myself worthy of your respect.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 75 // from:
  SAY #99204 /* ~What can I do for you, Master Jansen?~ */
  IF ~~ THEN EXTERN ~BJAN~ 136
END

IF ~~ THEN BEGIN 76 // from:
  SAY #99206 /* ~Forgive me. I don't understand what you're talking about.~ */
  IF ~~ THEN EXTERN ~BJAN~ 137
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~BKORGAN~ 149
END

IF ~~ THEN BEGIN 77 // from:
  SAY #99211 /* ~Ah. I think I know this story.~ */
  IF ~~ THEN REPLY #99212 /* ~I don't.~ */ EXTERN ~BJAN~ 139
  IF ~~ THEN REPLY #99213 /* ~Would anyone care to tell it to me?~ */ EXTERN ~BJAN~ 139
  IF ~~ THEN REPLY #99214 /* ~I couldn't care less about this story.~ */ EXTERN ~BJAN~ 142
END

IF ~~ THEN BEGIN 78 // from:
  SAY #99222 /* ~I am deeply sorry for your loss.~ */
  IF ~~ THEN EXTERN ~BJAN~ 143
END

IF ~~ THEN BEGIN 79 // from:
  SAY #99224 /* ~There was nothing personal in what I did. I sought only to survive.~ */
  IF ~~ THEN REPLY #99225 /* ~We all do what we must to survive, Jan.~ */ EXTERN ~BJAN~ 144
  IF ~~ THEN REPLY #99226 /* ~We all do things we regret from time to time.~ */ EXTERN ~BJAN~ 149
  IF ~~ THEN REPLY #99227 /* ~Perfectly understandable.~ */ EXTERN ~BJAN~ 148
END

IF ~~ THEN BEGIN 80 // from:
  SAY #99236 /* ~A situation with which I'm all too familiar.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 151
END

IF ~~ THEN BEGIN 81 // from:
  SAY #99238 /* ~And what is that?~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 152
END

IF ~~ THEN BEGIN 82 // from:
  SAY #99240 /* ~Hmm. Perhaps we could come to an arrangement.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 153
END

IF ~~ THEN BEGIN 83 // from:
  SAY #99242 /* ~I am also craving something.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 154
END

IF ~~ THEN BEGIN 84 // from:
  SAY #99244 /* ~And when I crave something... I lose control. I can't get enough of it.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 155
END

IF ~~ THEN BEGIN 85 // from:
  SAY #99246 /* ~I'm unstoppable. I drink and I drink until my cup is empty.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 156
END

IF ~~ THEN BEGIN 86 // from:
  SAY #99248 /* ~Or tankard. Whatever I'm drinking out of. How much do you weigh?~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 157
END

IF ~~ THEN BEGIN 87 // from:
  SAY #99250 /* ~I've never tasted dwarf blood before. I'm used to... larger meals. I wonder how much blood you could spare? And if it's as delicious as you make it seem, whether I could stop myself before you were drained dry.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 158
END

IF ~~ THEN BEGIN 88 // from:
  SAY #99252 /* ~Still want a taste of dark meat?~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 159
END

IF ~~ THEN BEGIN 89 // from:
  SAY #99255 /* ~You do that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #99266 /* ~You have some issue with my presence?~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 144
END

IF ~~ THEN BEGIN 91 // from:
  SAY #99268 /* ~You are too quick to judge—~ */
  IF ~~ THEN EXTERN ~BMAZZY~ 145
END

IF ~~ THEN BEGIN 92 // from:
  SAY #99274 /* ~You won't be so happy when this is done, halfling.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_mazzyfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 93 // from:
  SAY #99278 /* ~Farewell, Mazzy. I am sorry it came to this.~ */
  IF ~~ THEN GOTO 94
END

IF ~~ THEN BEGIN 94 // from: 93.0
  SAY #99279 /* ~I really am sorry, <CHARNAME>. I wish there were something I could do to make people like her see me as who I am rather than what they believe me to be.~ */
  IF ~~ THEN REPLY #99280 /* ~The day may come when such bigotry is no longer accepted.~ */ GOTO 95
  IF ~~ THEN REPLY #99281 /* ~Nobody said being an undead creature of the night would be easy.~ */ GOTO 97
  IF ~~ THEN REPLY #99282 /* ~Forget the halfling. We are stronger without her.~ */ GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 94.0
  SAY #99283 /* ~It can't come soon enough.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from: 94.2
  SAY #99284 /* ~Would that I could ignore such unthinking hatred as easily as you, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 97 // from: 94.1
  SAY #99285 /* ~Would that I could be so casual in the face of such unthinking hatred as you, <CHARNAME>.~ */
  IF ~~ THEN REPLY #99286 /* ~What can I say? It's a gift.~ */ EXIT
  IF ~~ THEN REPLY #99287 /* ~You know what they say, Hexxat: practice, practice, practice.~ */ EXIT
  IF ~~ THEN REPLY #99288 /* ~Casual? Nay. The hatred of others inspires me to greater and greater feats—to stymie those who would see me fall is the greatest pleasure.~ */ GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.2
  SAY #99289 /* ~An intriguing philosophy. I'll reflect upon it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from:
  SAY #99298 /* ~My ears are burning.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 111
END

IF ~~ THEN BEGIN 100 // from:
  SAY #99300 /* ~You mentioned a vampire.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 112
END

IF ~~ THEN BEGIN 101 // from:
  SAY #99302 /* ~Ah. I see. And what did Boo say?~ */
  IF ~~ THEN EXTERN ~BMINSC~ 113
END

IF ~~ THEN BEGIN 102 // from:
  SAY #99304 /* ~Few people are. Your miniaturized giant space hamster is wise.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 114
END

IF ~~ THEN BEGIN 103 // from:
  SAY #99306 /* ~Of course.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 115
END

IF ~~ THEN BEGIN 104 // from:
  SAY #99308 /* ~I try not to be. They're rather unpleasant creatures, as a rule.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 116
END

IF ~~ THEN BEGIN 105 // from:
  SAY #99310 /* ~You thought otherwise?~ */
  IF ~~ THEN EXTERN ~BMINSC~ 117
END

IF ~~ THEN BEGIN 106 // from:
  SAY #99312 /* ~I understand. And what does Boo think?~ */
  IF ~~ THEN EXTERN ~BMINSC~ 118
END

IF ~~ THEN BEGIN 107 // from:
  SAY #99314 /* ~Has Boo steered you wrong yet?~ */
  IF ~~ THEN EXTERN ~BMINSC~ 119
END

IF ~~ THEN BEGIN 108 // from:
  SAY #99316 /* ~Perhaps you should listen to him now, then.~ */
  IF ~~ THEN EXTERN ~BMINSC~ 120
END

IF ~~ THEN BEGIN 109 // from:
  SAY #99318 /* ~Thank you for telling me about the madman's hamster, <CHARNAME>.~ */
  IF ~~ THEN REPLY #99319 /* ~I didn't realize you'd use the information to take advantage of him.~ */ GOTO 111
  IF ~~ THEN REPLY #99320 /* ~Minsc? Mad? He's as sane as you or I!~ */ GOTO 110
  IF ~~ THEN REPLY #99321 /* ~Anything to keep the peace.~ */ EXIT
END

IF ~~ THEN BEGIN 110 // from: 109.1
  SAY #99322 /* ~I hope you're joking.~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 111 // from: 109.0
  SAY #99323 /* ~Take advantage of him? Not at all. I merely seek to ensure relations between me and your friends don't turn sour. Some have... issues with my nature. I'd rather Minsc not be one of them.~ */
  IF ~~ THEN REPLY #99324 /* ~Just make sure he doesn't find out you can't tell a giant space hamster from a dormouse.~ */ GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0
  SAY #99325 /* ~But I can.~ */
  IF ~~ THEN REPLY #99326 /* ~You can?~ */ GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #99327 /* ~A dormouse can't speak.~ */
  IF ~~ THEN REPLY #99328 /* ~...~ */ EXIT
END

IF ~~ THEN BEGIN 114 // from: 110.0
  SAY #99329 /* ~<CHARNAME>? You are joking, aren't you?~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Nalia")
!AreaType(DUNGEON)
Global("OHH_nalia","GLOBAL",0)
~ THEN BEGIN 115 // from:
  SAY #99330 /* ~May I have a word, Nalia?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_nalia","GLOBAL",1)
~ EXTERN ~BNALIA~ 59
END

IF ~~ THEN BEGIN 116 // from:
  SAY #99332 /* ~You can stop looking through my things when you think I'm too preoccupied to notice.~ */
  IF ~~ THEN EXTERN ~BNALIA~ 60
END

IF ~~ THEN BEGIN 117 // from:
  SAY #99334 /* ~Did you know vampires have a highly developed sense of smell?~ */
  IF ~~ THEN EXTERN ~BNALIA~ 61
END

IF ~~ THEN BEGIN 118 // from:
  SAY #99336 /* ~Is there something you'd like to say to me?~ */
  IF ~~ THEN EXTERN ~BNALIA~ 62
END

IF ~~ THEN BEGIN 119 // from:
  SAY #99339 /* ~What did you hope to find? You must know I'd keep anything of true value on my person.~ */
  IF ~~ THEN EXTERN ~BNALIA~ 64
END

IF ~~ THEN BEGIN 120 // from:
  SAY #99341 /* ~You weren't?~ */
  IF ~~ THEN EXTERN ~BNALIA~ 65
END

IF ~~ THEN BEGIN 121 // from:
  SAY #99343 /* ~And?~ */
  IF ~~ THEN EXTERN ~BNALIA~ 66
END

IF ~~ THEN BEGIN 122 // from:
  SAY #99345 /* ~I'm sorry to have disappointed you.~ */
  IF ~~ THEN GOTO 123
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #99346 /* ~Next time you would know something of me—of anyone, really—just ask. To do otherwise is just... rude.~ */
  IF ~~ THEN EXTERN ~BNALIA~ 67
END

IF ~~ THEN BEGIN 124 // from:
  SAY #99349 /* ~Good.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 125 // from:
  SAY #99351 /* ~I am. What of it?~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 159
END

IF ~~ THEN BEGIN 126 // from:
  SAY #99353 /* ~Since you started speaking to me, I honestly cannot recall.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 160
END

IF ~~ THEN BEGIN 127 // from:
  SAY #99355 /* ~You do me a disservice.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 161
END

IF ~~ THEN BEGIN 128 // from:
  SAY #99357 /* ~Ah, I see now. You are looking for someone to blame for Lavok's fall.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 162
END

IF ~~ THEN BEGIN 129 // from:
  SAY #99359 /* ~What would you have done in my place, Valygar? Would you have submitted to your fate, laid silent with the worms for all eternity? Aware of time passing above you but unwilling to take action for fear some innocent naif might be hurt?~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #99360 /* ~If so, I prithee forgive me. You are far more noble than I. I wanted to live.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 163
END

IF ~~ THEN BEGIN 131 // from:
  SAY #99363 /* ~Come and try it, then.~ */
  IF ~~ THEN REPLY #99364 /* ~Enough! I'll not tolerate this discord.~ */ EXTERN ~BVALYGA~ 165
  IF ~~ THEN REPLY #99365 /* ~Sheathe your claws, both of you. Save your venom for our enemies.~ */ EXTERN ~BVALYGA~ 169
  IF ~~ THEN REPLY #99366 /* ~Take your best shot, Valygar. My money's on the vampire.~ */ EXTERN ~BVALYGA~ 168
END

IF ~~ THEN BEGIN 132 // from:
  SAY #99376 /* ~It was nice talking to you, Valygar. We must do it again some <DAYNIGHTALL>.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Viconia")
!AreaType(DUNGEON)
Global("OHH_viconia","GLOBAL",0)
~ THEN BEGIN 133 // from:
  SAY #99397 /* ~You carry yourself well, Viconia.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viconia","GLOBAL",1)
~ EXTERN ~BVICONI~ 592
END

IF ~~ THEN BEGIN 134 // from:
  SAY #99399 /* ~A woman must work doubly hard to prove herself in this world.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 593
END

IF ~~ THEN BEGIN 135 // from:
  SAY #99401 /* ~But you do so, with grace and poise.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 594
END

IF ~~ THEN BEGIN 136 // from:
  SAY #99403 /* ~When it comes to battle, my skills are passable. There are other places where I positively excel.~ */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 136.0
  SAY #99404 /* ~Perhaps I could show you some time.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 595
END

IF ~~ THEN BEGIN 138 // from:
  SAY #99406 /* ~Sometimes a woman needs the company of another woman.~ */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #99407 /* ~The feel of another woman's flesh upon her own.~ */
  IF ~~ THEN GOTO 140
END

IF ~~ THEN BEGIN 140 // from: 139.0
  SAY #99408 /* ~Is that clear enough for you?~ */
  IF ~~ THEN EXTERN ~BVICONI~ 596
END

IF ~~ THEN BEGIN 141 // from:
  SAY #99410 /* ~Consider the possibilities, Viconia. You'd have no regrets come the morning, I promise you.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 597
END

IF ~~ THEN BEGIN 142 // from:
  SAY #99413 /* ~I am disappointed, Master Firecam. I thought you a more chivalrous spirit.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 154
END

IF ~~ THEN BEGIN 143 // from:
  SAY #99415 /* ~But, through no desire of my own, I am not.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 155
END

IF ~~ THEN BEGIN 144 // from:
  SAY #99421 /* ~You are too quick to judge me, paladin. Give me time. I'll prove my worth.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 157
END

IF ~~ THEN BEGIN 145 // from:
  SAY #99423 /* ~Your close-mindedness blinds you to a valuable ally. A pity. I thought better of you, Firecam.~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 158
END

IF ~~ THEN BEGIN 146 // from:
  SAY #99425 /* ~You talk to him, <CHARNAME>. I can see there's nothing I can say to change his mind.~ */
  IF ~~ THEN REPLY #99426 /* ~I'm afraid he's right, Hexxat. I know you mean me no harm, but your very nature poses a grave threat to me and mine. You should go.~ */ GOTO 148
  IF ~~ THEN REPLY #99427 /* ~Yes. I believe he sees intractability as a noble quality.~ */ EXTERN ~BKELDOR~ 175
  IF ~~ THEN REPLY #99428 /* ~There's clearly but one way to resolve this. I think it's time for a fight to the death.~ */ GOTO 147
END

IF ~~ THEN BEGIN 147 // from: 146.2 152.2
  SAY #99429 /* ~Come now. We are civilized people here. We can—~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 159
END

IF ~~ THEN BEGIN 148 // from: 146.0 151.0
  SAY #99431 /* ~A mistake. One you'll come to regret, I promise you.~ */
  IF ~~ THEN GOTO 149
END

IF ~~ THEN BEGIN 149 // from: 148.0
  SAY #99432 /* ~But if it is your wish, very well. I shall go.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",0)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXTERN ~BKELDOR~ 160
END

IF ~~ THEN BEGIN 150 // from:
  SAY #99443 /* ~I am very glad to hear it.~ */
  IF ~~ THEN REPLY #99444 /* ~But Keldorn is right. I cannot risk allowing a vampire in our midst.~ */ GOTO 151
  IF ~~ THEN REPLY #99445 /* ~If you will not accept Hexxat as one of our number, Keldorn, then you will have to leave.~ */ EXTERN ~BKELDOR~ 164
  IF ~~ THEN REPLY #99446 /* ~But I'll not stand in Keldorn's way. It's apparent the two of you cannot coexist. I see only one way to resolve the issue.~ */ GOTO 153
END

IF ~~ THEN BEGIN 151 // from: 150.0 152.1
  SAY #99447 /* ~You would have me leave?~ */
  IF ~~ THEN GOTO 148
END

IF ~~ THEN BEGIN 152 // from:
  SAY #99448 /* ~There is no sin in it if your cause is righteous.~ */
  IF ~~ THEN REPLY #99449 /* ~Your close-mindedness will be the death of you, Keldorn. But it'll not be the death of me. Leave us.~ */ EXTERN ~BKELDOR~ 164
  IF ~~ THEN REPLY #99450 /* ~Your version of righteousness and mine bear little resemblance to one another, I fear. But you are right. We are better off without Hexxat.~ */ GOTO 151
  IF ~~ THEN REPLY #99451 /* ~If your cause is righteous, then you have no choice but to strike her down.~ */ GOTO 147
END

IF ~~ THEN BEGIN 153 // from: 150.2
  SAY #99474 /* ~Your perspective is too limited, <CHARNAME>. I see a multitude of options—~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 159
END

IF ~~ THEN BEGIN 154 // from:
  SAY #102132 /* ~Should I care?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 470
END

IF ~~ THEN BEGIN 155 // from:
  SAY #102134 /* ~Occasionally. If I have to.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 471
END

IF ~~ THEN BEGIN 156 // from:
  SAY #102136 /* ~I'm sorry you feel that way.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 472
END

IF ~~ THEN BEGIN 157 // from:
  SAY #102138 /* ~I would like to be your friend, Aerie. But I am what I am. When you are ready to accept that, please, come speak to me again. For now, I bid you good <DAYNIGHTALL>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 158 // from:
  SAY #102150 /* ~It is.~ */
  IF ~~ THEN EXTERN ~BDORN~ 109
END

IF ~~ THEN BEGIN 159 // from:
  SAY #102152 /* ~Get to the point, Dorn.~ */
  IF ~~ THEN EXTERN ~BDORN~ 110
END

IF ~~ THEN BEGIN 160 // from:
  SAY #102154 /* ~No.~ */
  IF ~~ THEN EXTERN ~BDORN~ 111
END

IF ~~ THEN BEGIN 161 // from:
  SAY #102156 /* ~I think I just did.~ */
  IF ~~ THEN EXTERN ~BDORN~ 112
END

IF ~~ THEN BEGIN 162 // from:
  SAY #102158 /* ~Somehow, I shall find the strength to carry on.~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Nalia")
!AreaType(DUNGEON)
Global("OHH_nalia2","GLOBAL",0)
~ THEN BEGIN 163 // from:
  SAY #102220 /* ~You remind me of an old friend. She was much like you... naive, optimistic. Altruistic.~ */
  IF ~~ THEN GOTO 164
END

IF ~~ THEN BEGIN 164 // from: 163.0
  SAY #102221 /* ~It did her no good in the end.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_nalia2","GLOBAL",1)
~ EXTERN ~BNALIA~ 69
END

IF ~~ THEN BEGIN 165 // from:
  SAY #102223 /* ~Not evil, Nalia. Just realistic.~ */
  IF ~~ THEN EXTERN ~BNALIA~ 70
END

IF ~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Viconia")
!AreaType(DUNGEON)
Global("OHH_viconia2","GLOBAL",0)
~ THEN BEGIN 166 // from:
  SAY #102245 /* ~You intrigue me, drow.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viconia2","GLOBAL",1)
~ EXTERN ~BVICONI~ 598
END

IF ~~ THEN BEGIN 167 // from:
  SAY #102247 /* ~Few things about me could be called typical.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 599
END

IF ~~ THEN BEGIN 168 // from:
  SAY #102250 /* ~Not just your neck.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 601
END

IF ~~ THEN BEGIN 169 // from:
  SAY #102253 /* ~If you wish. But I can think of other, more stimulating ways to occupy our time.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 603
END

IF ~~ THEN BEGIN 170 // from:
  SAY #102255 /* ~Ah. That is regrettable, but not wholly unexpected.~ */
  IF ~~ THEN EXTERN ~BVICONI~ 604
END

IF ~~ THEN BEGIN 171 // from:
  SAY #102257 /* ~You flatter yourself, drow. I've endured worse hurts than this in my time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 172 // from:
  SAY #102265 /* ~None that I would care to tell.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 88
END

IF ~~ THEN BEGIN 173 // from:
  SAY #102267 /* ~Times and people long since dead.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 89
END

IF ~~ THEN BEGIN 174 // from:
  SAY #102269 /* ~Who says I wish to remember them?~ */
  IF ~~ THEN EXIT
END

IF ~  IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Yoshimo")
!AreaType(DUNGEON)
TimeOfDay(DAY)
Global("OHH_yoshimo2","GLOBAL",0)
~ THEN BEGIN 175 // from:
  SAY #102270 /* ~Describe it to me.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_yoshimo2","GLOBAL",1)
~ EXTERN ~BYOSHIM~ 90
END

IF ~~ THEN BEGIN 176 // from:
  SAY #102272 /* ~Stop. I've changed my mind.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 91
END

IF ~~ THEN BEGIN 177 // from:
  SAY #88755 /* ~Lean in, Anomen. Blood and sugar are surprisingly complementary.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 178 // from:
  SAY #91763 /* ~Have you ever sucked on your own wound or had a cut in your mouth? It tastes like that.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 158
END

IF ~~ THEN BEGIN 179 // from:
  SAY #91765 /* ~You get used to it.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 159
END

IF ~~ THEN BEGIN 180 // from:
  SAY #91767 /* ~No. We're not like cats.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 160
END

IF ~~ THEN BEGIN 181 // from:
  SAY #91769 /* ~I could share it with you.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 161
END

IF ~~ THEN BEGIN 182 // from:
  SAY #91771 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END
