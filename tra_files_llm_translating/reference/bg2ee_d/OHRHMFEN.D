// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHMFEN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHMFEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #77971 /* ~Well, well, well. Yet another seeker of truth in darkness and the light. ~ [OH77971] */
  IF ~~ THEN REPLY #77972 /* ~Good evening to you, sir. My name is <CHARNAME>.~ */ GOTO 1
  IF ~~ THEN REPLY #77973 /* ~Less a seeker of truth and more a seeker of Collus Darathon.~ */ GOTO 15
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77974 /* ~You have a problem with that?~ */ EXTERN ~VICONIJ~ 220
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77974 /* ~You have a problem with that?~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #77975 /* ~Tell me, <CHARNAME>—what makes you think you're worthy to serve the Twofold?~ [OH77975] */
  IF ~~ THEN REPLY #77976 /* ~What makes you think you're worthy to judge me?~ */ GOTO 2
  IF ~~ THEN REPLY #77977 /* ~I figured, being a new goddess and all, she'd be willing to take what followers she could get.~ */ GOTO 21
  IF ~~ THEN REPLY #77978 /* ~What makes you think I'm here to serve the Twofold?~ */ GOTO 10
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #77979 /* ~I am Fenuku. I was among the first to receive the Truth from Collus.~ [OH77979] */
  IF ~~ THEN REPLY #77980 /* ~I am honored to meet you, Fenuku.~ */ GOTO 3
  IF ~~ THEN REPLY #77981 /* ~Oh. I guess you are worthy to judge me.~ */ GOTO 8
  IF ~~ THEN REPLY #77982 /* ~You adopted the new and untested beliefs of a heretic. Am I supposed to be impressed?~ */ GOTO 20
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #77983 /* ~Yes. Yes, you are.~ [OH77983] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77984 /* ~You are clearly a man of high standing within Collus's organization. Could you tell me a little about him?~ */ GOTO 15
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77984 /* ~You are clearly a man of high standing within Collus's organization. Could you tell me a little about him?~ */ GOTO 4
  IF ~~ THEN REPLY #77985 /* ~Please, don't let me keep you from your important business of shoving and bullying those who seek to learn the Twofold Truth.~ */ GOTO 6
  IF ~~ THEN REPLY #77986 /* ~I am slightly less honored, though substantially more entertained, to kill you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 4 // from: 3.1 6.1 20.0
  SAY #77987 /* ~Everything you need to know you'll be told shortly. I'll not be wasting my time with the likes of you.~ [OH77987] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.3
  SAY #77988 /* ~I'll waste no more time on the likes of you.~ [OH77988] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 221
END

IF ~~ THEN BEGIN 6 // from: 3.2 9.1 30.1 33.1 35.1 36.2
  SAY #77989 /* ~You'll want to watch your tone, <PRO_RACE>.~ [OH77989] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #77990 /* ~Forgive my impertinence. I have a tendency to fall back on sarcasm when I'm nervous. You clearly know much of Collus and his organization. Could you tell me a little about it?~ */ GOTO 15
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #77990 /* ~Forgive my impertinence. I have a tendency to fall back on sarcasm when I'm nervous. You clearly know much of Collus and his organization. Could you tell me a little about it?~ */ GOTO 4
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #77991 /* ~I'd rather watch your back as you walk away.~ */ GOTO 7
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #77991 /* ~I'd rather watch your back as you walk away.~ */ GOTO 11
  IF ~~ THEN REPLY #77992 /* ~And you'll want to watch your step, you thundering oaf.~ */ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #96105 /* ~Pray we don't meet again. You'll not like what happens if we do.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #77993 /* ~I've a problem with ignorant gawkers who would ride Collus's cloak.~ [OH77993] */
  IF ~~ THEN REPLY #77994 /* ~Believe me, all I want is to understand the truth of the Twofold. Please tell me about your experiences with Collus.~ */ GOTO 15
  IF ~~ THEN REPLY #77995 /* ~Who'd want to ride that cloak? As far as I can tell, the only place it's going is straight into the jaws of the Sharrans or the Sun Soul order.~ */ GOTO 9
  IF ~~ THEN REPLY #77996 /* ~I've a problem with overbearing louts putting on airs.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #77997 /* ~Those faded cults will choke on the Twofold Truth!~ [OH77997] */
  IF ~~ THEN REPLY #77998 /* ~You seem very confident of the rightness of Collus's beliefs.~ */ GOTO 19
  IF ~~ THEN REPLY #77999 /* ~I doubt they're overly concerned about the beliefs of a motley collection of heretics.~ */ GOTO 6
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78000 /* ~And you will choke on your own blood.~ */ EXTERN ~VICONIJ~ 222
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78000 /* ~And you will choke on your own blood.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 1.2
  SAY #78001 /* ~If not that, then why are you here?~ [OH78001] */
  IF ~~ THEN REPLY #78002 /* ~To learn more of the Twofold. Not to serve, but to learn.~ */ GOTO 13
  IF ~~ THEN REPLY #78003 /* ~To learn more of this Collus Darathon.~ */ GOTO 15
  IF ~~ THEN REPLY #78004 /* ~To spill blood. Yours will do for a start.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 3.3 6.3 6.4 8.2 10.2 12.0 30.2 36.3 37.0
  SAY #78005 /* ~You arrogant dog! Die!~ [OH78005] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.3 20.2
  SAY #78006 /* ~You threaten me?~ [OH78006] */
  IF ~~ THEN GOTO 11
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 13 // from: 10.0
  SAY #86527 /* ~What would you know, <PRO_RACE>?~ [OH86527] */
  IF ~~ THEN REPLY #86528 /* ~Everything. How did Collus Darathon come to discover the Twofold Truth? Why would you follow him and his new goddess?~ */ GOTO 21
  IF ~~ THEN REPLY #86529 /* ~I would know everything, but I'd know it from the lips of Collus Darathon. Where can I find him?~ */ GOTO 17
  IF ~~ THEN REPLY #86530 /* ~I'm eager to learn exactly how much blood your body holds.~ */ GOTO 37
END

IF ~~ THEN BEGIN 14 // from: 35.0
  SAY #86531 /* ~I admire your ambition, if not your judgment. Only those who would join the Twofold Trust are told his location.~ [OH86531] */
  IF ~~ THEN REPLY #86532 /* ~Then I would join the Trust.~ */ GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 0.1 3.0 6.0 8.0 10.1
  SAY #78007 /* ~What would you know of him?~ [OH78007] */
  IF ~~ THEN REPLY #78008 /* ~Everything. How did he come to discover the Twofold Truth? Why would you follow him and his new goddess?~ */ GOTO 24
  IF ~~ THEN REPLY #78009 /* ~Where can I find him?~ */ GOTO 17
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78010 /* ~His weaknesses, primarily. Anything that'll make it easier to kill him.~ */ EXTERN ~VICONIJ~ 223
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78010 /* ~His weaknesses, primarily. Anything that'll make it easier to kill him.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.3
  SAY #78011 /* ~They seek to harm Collus! Kill them!~ [OH78011] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.1 15.1
  SAY #78012 /* ~You can't. Only those who seek to join the Twofold Trust are told his location.~ [OH78012] */
  IF ~~ THEN REPLY #78013 /* ~I seek to join the Twofold Trust.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 14.0 17.0 30.0
  SAY #78014 /* ~Better than you have tried.~ [OH78014] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 19 // from: 9.0
  SAY #78015 /* ~The Trust has more than beliefs, <PRO_RACE>. We have evidence...~ [OH78015] */
  IF ~~ THEN GOTO 24
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 224
END

IF ~~ THEN BEGIN 20 // from: 2.2
  SAY #78016 /* ~New and untested beliefs, <PRO_RACE>? You know nothing of our history.~ [OH78016] */
  IF ~~ THEN REPLY #78017 /* ~I am here to learn.~ */ GOTO 4
  IF ~~ THEN REPLY #78018 /* ~You can't blame me for that—your history only goes back, what, a couple weeks?~ */ GOTO 21
  IF ~~ THEN REPLY #78019 /* ~I know how it ends, fool.~ */ GOTO 12
END

IF ~~ THEN BEGIN 21 // from: 1.1 13.0 20.1
  SAY #78020 /* ~The Trust is new, I'll give you that. But the goddess is older than Sun Soul or Dark Moon.~ [OH78020] */
  IF ~~ THEN REPLY #78021 /* ~So says Darathon.~ */ GOTO 22
  IF ~~ THEN REPLY #78022 /* ~And yet the Selûnites and Sharrans have gone about their business for centuries without the truth coming to light. You find nothing suspicious in that?~ */ GOTO 23
  IF ~~ THEN REPLY #78023 /* ~A shame you'll not live to see your Trust grow and thrive. Not that I'll allow that to happen.~ */ GOTO 37
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #78024 /* ~He's not making baseless claims! We have the evidence!~ [OH78024] */
  IF ~~ THEN GOTO 24
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 225
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #78025 /* ~The false servants of Shar and Selûne have worked ceaselessly to suppress the truth of the Twofold. We have the proof.~ [OH78025] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 15.0 19.0 22.0 23.0
  SAY #78026 /* ~Collus was a servant of Shar for many years. He was placed in charge of the Order's library in Purskul. It was while he recopied an ancient manuscript about to crumble to dust that he found the first reference to the great lie of the schism 'twixt Shar and Selûne.~ [OH78026] */
  IF ~~ THEN REPLY #78027 /* ~Convenient that someone saw fit to make a record of the deception.~ */ DO ~AddJournalEntry(85019,INFO)
~ GOTO 25
  IF ~~ THEN REPLY #77551 /* ~Go on.~ */ DO ~AddJournalEntry(85019,INFO)
~ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #78028 /* ~Hardly convenient, <PRO_RACE>. Collus had found a single loose thread, which would ultimately unravel the Dark Moon's lies.~ [OH78028] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.1 25.0
  SAY #78029 /* ~His interest piqued, he began to research the topic, bringing in more than a dozen other Dark Moon monks to aid him.~ [OH78029] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #78030 /* ~When they had sufficient proof of Shar's true nature, Collus presented it to his superiors.~ [OH78030] */
  IF ~~ THEN REPLY #78031 /* ~This may not have been the wisest of courses.~ */ GOTO 29
  IF ~~ THEN REPLY #78032 /* ~I'm guessing they welcomed this revelation with open arms?~ */ GOTO 28
  IF ~~ THEN REPLY #78033 /* ~And they declared it the heresy that it so obviously is.~ */ GOTO 36
END

IF ~~ THEN BEGIN 28 // from: 27.1
  SAY #78034 /* ~If that were the case, there would be no need for us to meet in secret like this.~ [OH78034] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 27.0 28.0 36.0 36.1
  SAY #78035 /* ~Rather than accepting the truth, they ordered Collus and his fellow researchers put to death.~ [OH78035] */
  IF ~~ THEN GOTO 30
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 226
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #78036 /* ~All but Collus were slain fleeing from their masters. He alone remained to bring the truth to Shar and Selûne's followers alike—that there is truth in light and darkness.~ [OH78036] */
  IF ~~ THEN REPLY #78037 /* ~A compelling story. Where do I sign up to join your Twofold tribe?~ */ GOTO 18
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #78038 /* ~That's as entertaining a yarn as I've heard all week. You have my thanks.~ */ GOTO 6
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #78038 /* ~That's as entertaining a yarn as I've heard all week. You have my thanks.~ */ GOTO 11
  IF ~~ THEN REPLY #78039 /* ~So Collus has no one to back up his account.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 18.0 32.0 34.0
  SAY #78040 /* ~After the meeting is finished, you will be invited to answer a few questions. Depending on your answers, you may be asked to join the Trust.~ [OH78040] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78041 /* ~I look forward to the opportunity.~ */ EXTERN ~VICONIJ~ 227
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78041 /* ~I look forward to the opportunity.~ */ EXIT
  IF ~~ THEN REPLY #78042 /* ~Great! There's nothing I like better than a good pop quiz!~ */ EXIT
  IF ~~ THEN REPLY #78043 /* ~The only answer I will have is to invite the questioner to join the dead.~ */ GOTO 37
END

IF ~~ THEN BEGIN 32 // from: 30.3
  SAY #78044 /* ~He has the documents.~ [OH78044] */
  IF ~~ THEN REPLY #78045 /* ~Oh. Well, in that case, I'm convinced. Where do I sign up?~ */ GOTO 31
  IF ~~ THEN REPLY #78046 /* ~And documents have never been forged.~ */ GOTO 33
  IF ~~ THEN REPLY #78047 /* ~We'll be shown these documents?~ */ GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 32.1
  SAY #78048 /* ~Are you calling Collus a liar?~ [OH78048] */
  IF ~~ THEN REPLY #78049 /* ~Not at all. I look forward to hearing more of his discovery.~ */ EXIT
  IF ~~ THEN REPLY #78050 /* ~I'm not calling him anything. I just find the circumstances of his supposed discovery... dubious.~ */ GOTO 6
  IF ~~ THEN REPLY #78051 /* ~I'm calling him a liar and you a soon-to-be-dead fool.~ */ GOTO 37
END

IF ~~ THEN BEGIN 34 // from: 32.2
  SAY #78052 /* ~They are kept safe with Collus, in the secret temple of the Twofold Goddess.~ [OH78052] */
  IF ~~ THEN REPLY #78053 /* ~I would see these documents and talk to this Darathon.~ */ GOTO 31
  IF ~~ THEN REPLY #78054 /* ~Safe from prying eyes, you mean.~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #78055 /* ~I don't like what you're implying, <PRO_RACE>...~ [OH78055] */
  IF ~~ THEN REPLY #78056 /* ~Forgive me, my friend. Every day I battle my cynical nature, but on this day, at least, it seems to have the best of me. I am here in the spirit of honest inquiry.~ */ GOTO 14
  IF ~~ THEN REPLY #78057 /* ~Then do yourself a favor and stop inferring it. You'll sleep better.~ */ GOTO 6
  IF ~~ THEN REPLY #78058 /* ~If you don't like my implication, you're really not going to like my actions.~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 27.2
  SAY #78059 /* ~It's not a heresy! It's the truth—the truth of the Twofold Goddess!~ [OH78059] */
  IF ~~ THEN REPLY #78060 /* ~I meant that Darathon's masters would obviously see it as heresy, not that I do. Please, continue.~ */ GOTO 29
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #78061 /* ~Did I say heresy? Sorry, I meant self-evident truth. Please, go on.~ */ GOTO 29
  IF ~  !CheckStatGT(Player1,12,CHR)
~ THEN REPLY #78061 /* ~Did I say heresy? Sorry, I meant self-evident truth. Please, go on.~ */ GOTO 6
  IF ~~ THEN REPLY #78062 /* ~The Twofold Goddess is a manifold lie. Darathon has deceived you, you fool.~ */ GOTO 11
END

IF ~~ THEN BEGIN 37 // from: 13.2 21.2 31.3 33.2 35.2
  SAY #78065 /* ~You threaten me?~ [OH78065] */
  IF ~~ THEN REPLY #78066 /* ~You noticed. Good for you.~ */ GOTO 11
END

IF ~  RandomNum(4,1)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 38 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 39 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 40 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 41 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN EXIT
END
