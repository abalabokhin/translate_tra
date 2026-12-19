// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRLEMZE.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRLEMZE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #79290 /* ~Eh? Who're you?~ */
  IF ~~ THEN REPLY #79291 /* ~I am <CHARNAME>. And you are?~ */ GOTO 36
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79292 /* ~I am Collus Darathon. Don't you recognize me?~ */ GOTO 57
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79292 /* ~I am Collus Darathon. Don't you recognize me?~ */ GOTO 2
  IF ~~ THEN REPLY #79293 /* ~Come now. You're saying you don't recognize me?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 2.3 3.1
  SAY #79294 /* ~Pull the other one, <PRO_RACE>.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 2 // from: 0.2 0.3
  SAY #79295 /* ~No. Should I?~ */
  IF ~~ THEN REPLY #79296 /* ~I am <CHARNAME>. Who are you?~ */ GOTO 46
  IF ~~ THEN REPLY #79297 /* ~Not really, but I dare to hope.~ */ GOTO 36
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #79298 /* ~Collus Darathon? Founder of this temple you're lurking outside of? You seriously don't know me?~ */ GOTO 57
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #79298 /* ~Collus Darathon? Founder of this temple you're lurking outside of? You seriously don't know me?~ */ GOTO 1
  IF ~~ THEN REPLY #79299 /* ~I am Alorgoth.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.4
  SAY #79300 /* ~You malign the Order of the Dark Moon?~ */
  IF ~~ THEN REPLY #79301 /* ~The Dark Moon order is a false religion.~ */ GOTO 4
  IF ~~ THEN REPLY #79302 /* ~No, not at all. I'm Alorgoth.~ */ GOTO 1
  IF ~~ THEN REPLY #79303 /* ~You have a problem with that?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #79304 /* ~Yes. Of course it is.~ */
  IF ~~ THEN REPLY #79305 /* ~Because you believe in the Twofold Truth.~ */ GOTO 6
  IF ~~ THEN REPLY #79306 /* ~You don't really believe that, do you?~ */ GOTO 6
  IF ~~ THEN REPLY #79307 /* ~Because you're one of the Sun Soul order.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #79308 /* ~I—no. No, of course not.~ */
  IF ~~ THEN REPLY #79309 /* ~Because you believe in the Twofold Truth.~ */ GOTO 6
  IF ~~ THEN REPLY #79310 /* ~Because you're one of the Sun Soul order.~ */ GOTO 7
  IF ~~ THEN REPLY #79311 /* ~You don't really believe that, do you?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 5.0 5.2
  SAY #79312 /* ~Of course.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 7 // from: 4.2 5.1
  SAY #79313 /* ~The Sun Soul order? Pious bootlickers. I wouldn't waste my spit on the likes of them.~ */
  IF ~~ THEN REPLY #79314 /* ~Because you're one of the Dark Moon cult.~ */ GOTO 9
  IF ~~ THEN REPLY #79315 /* ~So you are of the Twofold Trust.~ */ GOTO 34
  IF ~~ THEN REPLY #79316 /* ~Hey, some of those pious bootlickers are my friends.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #79317 /* ~Is that so? Then die as all Selûne's puppets must die!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #79318 /* ~It's not a cult.~ */
  IF ~~ THEN REPLY #79319 /* ~So you ARE a servant of Shar.~ */ DO ~SetGlobal("OHR_LEMZENN_EXPOSED","GLOBAL",1)
AddXPObject(Player1,1000)
AddXPObject(Player2,1000)
AddXPObject(Player3,1000)
AddXPObject(Player4,1000)
AddXPObject(Player5,1000)
AddXPObject(Player6,1000)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #79320 /* ~Knowledge you'll take to your grave, <PRO_RACE>!~ */
  IF ~~ THEN REPLY #79321 /* ~Can we talk about this?~ */ GOTO 12
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79322 /* ~Stay your hand. I am with you.~ */ GOTO 13
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79322 /* ~Stay your hand. I am with you.~ */ GOTO 11
  IF ~~ THEN REPLY #79323 /* ~Not before you, scum.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.2 10.3 12.0 13.2 13.3
  SAY #79324 /* ~Die, <PRO_RACE>!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #79325 /* ~No.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 13 // from: 10.1
  SAY #79326 /* ~What, you say you're of the Dark Moon?~ */
  IF ~~ THEN REPLY #79327 /* ~I am.~ */ GOTO 15
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79328 /* ~Aren't you?~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79328 /* ~Aren't you?~ */ GOTO 11
  IF ~~ THEN REPLY #79329 /* ~Why would I have anything to do with that cult of malcontents?~ */ GOTO 11
END

IF ~~ THEN BEGIN 14 // from: 13.1
  SAY #79330 /* ~If you're of the Order, you know the words.~ */
  IF ~~ THEN REPLY #79331 /* ~The words?~ */ GOTO 16
  IF ~~ THEN REPLY #79332 /* ~Sure I know the words. Solipsistic. Endearing. Mind flayer. Oats. What else, what else...? ~ */ GOTO 16
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79333 /* ~Those with eyes see clearly in the blackest night.~ */ GOTO 17
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79333 /* ~Those with eyes see clearly in the blackest night.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 13.0
  SAY #79334 /* ~Then say the words, <PRO_RACE>.~ */
  IF ~~ THEN REPLY #79335 /* ~The words?~ */ GOTO 16
  IF ~~ THEN REPLY #79336 /* ~Gladly! Pernicious. Serendipity. Mind flayer. Coal. Shall I go on?~ */ GOTO 16
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #79337 /* ~Those with eyes see clearly in the blackest night.~ */ GOTO 17
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #79337 /* ~Those with eyes see clearly in the blackest night.~ */ GOTO 16
  IF ~~ THEN REPLY #79338 /* ~I have just two words for you: Die. Now.~ */ GOTO 58
END

IF ~~ THEN BEGIN 16 // from: 14.0 14.1 14.3 15.0 15.1 15.3 19.1 19.3 19.4 32.0 32.1 32.2 32.3 33.0 33.1 33.2 33.3
  SAY #79339 /* ~Nice try, <PRO_RACE>.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.2 15.2
  SAY #79340 /* ~What?~ */
  IF ~~ THEN REPLY #79341 /* ~"Those with eyes see clearly in the blackest night." Now you go. ~ */ GOTO 19
  IF ~~ THEN REPLY #79342 /* ~The brightest light casts the darkest shadow.~ */ GOTO 19
  IF ~~ THEN REPLY #79343 /* ~Can I be honest here? I don't know what I'm supposed to say, so I'll settle for, "Die, dog!"~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.2
  SAY #79344 /* ~On your guard, <PRO_RACE>!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.0 17.1
  SAY #79345 /* ~Those aren't the words, <PRO_RACE>.~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79346 /* ~They were what I was told to say. ~ */ GOTO 20
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79346 /* ~They were what I was told to say. ~ */ GOTO 16
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #79347 /* ~Seriously? Damn it! Alorgoth will hear of this blunder, believe me!~ */ GOTO 23
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #79347 /* ~Seriously? Damn it! Alorgoth will hear of this blunder, believe me!~ */ GOTO 16
  IF ~~ THEN REPLY #79348 /* ~Well, I gave it a shot.~ */ GOTO 16
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #79349 /* ~Get out of here, <PRO_RACE>. Tell Enneth to get her people in order.~ */
  IF ~~ THEN REPLY #79350 /* ~I'll do that.~ */ GOTO 21
  IF ~~ THEN REPLY #79351 /* ~I'm afraid I can't do that. I know no Enneth, and you're still alive.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #79352 /* ~Wait. You just made your last mistake, <PRO_RACE>.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #79353 /* ~More than can be said for you!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.2
  SAY #79354 /* ~You know Alorgoth?~ */
  IF ~~ THEN GOTO 24
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 512
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #79356 /* ~He sent you here?~ */
  IF ~~ THEN REPLY #79357 /* ~Indeed.~ */ GOTO 28
  IF ~~ THEN REPLY #79358 /* ~In a sense.~ */ GOTO 25
  IF ~~ THEN REPLY #79359 /* ~Not exactly. We're here to kill him.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #79364 /* ~What sense is that?~ */
  IF ~~ THEN REPLY #79365 /* ~The literal sense. He sent us here.~ */ GOTO 28
  IF ~~ THEN REPLY #79366 /* ~Kind of an abstract sense? Like, it's not so much he sent us here so much as this is like we're, you know, meant to be?~ */ GOTO 27
  IF ~~ THEN REPLY #79367 /* ~It's the sense that we're here to kill him.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 24.2 25.2 40.0
  SAY #79368 /* ~Die, infidels!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #79369 /* ~You speak in nonsense riddles.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 24.0 25.0 27.0
  SAY #79370 /* ~Does Enneth know you're here?~ */
  IF ~~ THEN REPLY #79371 /* ~He does indeed.~ */ GOTO 31
  IF ~~ THEN REPLY #79372 /* ~She does indeed.~ */ GOTO 31
  IF ~~ THEN REPLY #79373 /* ~Enneth? I don't know any Enneth.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.2
  SAY #79374 /* ~You don't know the commander of the Dark Moon strike force?~ */
  IF ~~ THEN REPLY #79375 /* ~Oh, THAT Enneth. Yes. Fully aware of my presence.~ */ GOTO 30
  IF ~~ THEN REPLY #79376 /* ~Enneth doesn't command the strike force.~ */ GOTO 32
  IF ~~ THEN REPLY #79377 /* ~Of course I do.~ */ GOTO 33
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #79378 /* ~Nice try, <PRO_RACE>. Eldorin commands the force.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 28.0 28.1
  SAY #79379 /* ~Interesting. Especially interesting because I just made Enneth up.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.1
  SAY #79380 /* ~Oh? Then tell me, who does?~ */
  IF ~~ THEN REPLY #79381 /* ~Alorgoth. Who else?~ */ GOTO 16
  IF ~~ THEN REPLY #79382 /* ~I do. And I order you to stand down now.~ */ GOTO 16
  IF ~~ THEN REPLY #79383 /* ~Er... Collus Darathon?~ */ GOTO 16
  IF ~~ THEN REPLY #79384 /* ~You don't know who commands your own strike force?~ */ GOTO 16
END

IF ~~ THEN BEGIN 33 // from: 29.2
  SAY #79385 /* ~Their name, <PRO_RACE>. Tell me their name.~ */
  IF ~~ THEN REPLY #79386 /* ~Alorgoth. Who else?~ */ GOTO 16
  IF ~~ THEN REPLY #79387 /* ~I do. And I order you to stand down now.~ */ GOTO 16
  IF ~~ THEN REPLY #79388 /* ~Er... Collus Darathon?~ */ GOTO 16
  IF ~~ THEN REPLY #79389 /* ~You don't know who commands your own strike force?~ */ GOTO 16
END

IF ~~ THEN BEGIN 34 // from: 7.1
  SAY #79390 /* ~Of course.~ */
  IF ~~ THEN REPLY #79391 /* ~All right then. As you were.~ */ GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #79392 /* ~Wait.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 0.0 1.0 2.1 6.0 35.0
  SAY #79393 /* ~What's your business here?~ */
  IF ~~ THEN REPLY #79394 /* ~I have come to join the Twofold Trust. And your name is?~ */ GOTO 46
  IF ~~ THEN REPLY #79395 /* ~I heard there was good fishing in these parts. You know anything about that?~ */ GOTO 37
  IF ~~ THEN REPLY #79396 /* ~I've come to slay Alorgoth.~ */ GOTO 39
END

IF ~~ THEN BEGIN 37 // from: 36.1
  SAY #79397 /* ~There's a lake a mile yonder. Good fishing there. Best of luck.~ */
  IF ~~ THEN REPLY #79398 /* ~My thanks... What was your name again?~ */ GOTO 46
  IF ~~ THEN REPLY #79399 /* ~I'll have to check that out. Good day to you, sir.~ */ DO ~AddJournalEntry(85052,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79400 /* ~I've changed my mind. Now I'm thinking I'd rather go hunting...~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.2
  SAY #79401 /* ~Speak clearly, <PRO_RACE>.~ */
  IF ~~ THEN REPLY #79402 /* ~Very well: I am going to kill you.~ */ GOTO 58
END

IF ~~ THEN BEGIN 39 // from: 36.2
  SAY #79403 /* ~You what—? What has Alorgoth to do with the Twofold Heresy? They—we seek the Dark Moon order's destruction.~ */
  IF ~~ THEN REPLY #79404 /* ~We believe Alorgoth is secretly behind the heresy.~ */ GOTO 40
  IF ~~ THEN REPLY #79405 /* ~So it would seem.~ */ GOTO 41
  IF ~~ THEN REPLY #79406 /* ~You call the Twofold Truth a heresy and stumble over your allegiance. You are no member of the Trust.~ */ GOTO 57
END

IF ~~ THEN BEGIN 40 // from: 39.0 41.0
  SAY #79407 /* ~What you say is—it's nonsense.~ */
  IF ~~ THEN REPLY #79408 /* ~Perhaps. It is, nevertheless, what we believe. ~ */ GOTO 26
  IF ~~ THEN REPLY #79409 /* ~You seem very certain.~ */ GOTO 42
  IF ~~ THEN REPLY #79410 /* ~We'll see.~ */ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 39.1
  SAY #79411 /* ~Explain why the leader of the Dark Moon order would side with heretics.~ */
  IF ~~ THEN GOTO 40
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 513
END

IF ~~ THEN BEGIN 42 // from: 40.1 40.2
  SAY #79413 /* ~I am very certain. The Dark Moon want the heretics destroyed.~ */
  IF ~~ THEN REPLY #79414 /* ~Which are you of, the Dark Moon order or the Twofold Trust?~ */ GOTO 46
  IF ~~ THEN REPLY #79415 /* ~You call believers of the Twofold Truth heretics?~ */ GOTO 44
  IF ~~ THEN REPLY #79416 /* ~What makes you so certain? What do you know?~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.2
  SAY #79417 /* ~You'll die never knowing, <PRO_RACE>!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 42.1
  SAY #79418 /* ~Of course not. I am a believer myself.~ */
  IF ~  CheckStatGT(Player1,9,INT)
~ THEN REPLY #79419 /* ~In what, precisely?~ */ GOTO 46
  IF ~  CheckStatLT(Player1,10,INT)
~ THEN REPLY #79419 /* ~In what, precisely?~ */ GOTO 45
  IF ~~ THEN REPLY #79420 /* ~Just as much as I am, I'm sure. What's your name, "believer"?~ */ GOTO 46
  IF ~~ THEN REPLY #79421 /* ~I too am a believer. Right now, I believe I'll kill you.~ */ GOTO 55
END

IF ~~ THEN BEGIN 45 // from: 44.1 47.1
  SAY #79422 /* ~Oh, forget it.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 2.0 36.0 37.0 42.0 44.0 44.2
  SAY #79423 /* ~I am Lemzenn of the Twofold Trust.~ */
  IF ~~ THEN REPLY #79424 /* ~Why is a member of the Trust lurking in the shadows of its temple?~ */ GOTO 49
  IF ~~ THEN REPLY #79425 /* ~And I suppose hiding in the bushes is some kind of trial?~ */ GOTO 47
  IF ~~ THEN REPLY #79426 /* ~Soon you will be Lemzenn the carrion feast.~ */ GOTO 59
END

IF ~~ THEN BEGIN 47 // from: 46.1 49.0
  SAY #79427 /* ~It is. Now begone; I am forbidden to talk to anyone.~ */
  IF ~~ THEN REPLY #79428 /* ~I wish you good fortune in your efforts, Lemzenn.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79429 /* ~It's a bit late for that now. Are you sure you didn't just make that up to get rid of me?~ */ GOTO 45
  IF ~~ THEN REPLY #79430 /* ~It saddens me that I actually consider this a plausible excuse for you to be rid of me.~ */ GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 47.2 50.1
  SAY #79431 /* ~I'm warning you, <PRO_RACE>. Go now, or...~ */
  IF ~~ THEN REPLY #79432 /* ~No need to finish that sentence. I shall go.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79433 /* ~Or what?~ */ GOTO 56
END

IF ~~ THEN BEGIN 49 // from: 46.0
  SAY #79434 /* ~I am doing Collus Darathon's bidding. That's all you need know.~ */
  IF ~~ THEN REPLY #79435 /* ~But why would he tell you to skulk here in the brush? Is this some sort of trial, testing your devotion?~ */ GOTO 47
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #79436 /* ~He bid you lurk in the shadows of the temple? Are all his biddings so... idiosyncratic?~ */ GOTO 50
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #79436 /* ~He bid you lurk in the shadows of the temple? Are all his biddings so... idiosyncratic?~ */ GOTO 52
  IF ~~ THEN REPLY #79437 /* ~Indeed.~ */ DO ~AddJournalEntry(85052,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 50 // from: 49.1
  SAY #79438 /* ~I'm not one to question the great Collus Darathon.~ */
  IF ~~ THEN REPLY #79439 /* ~Perhaps you should start when he tells you to slink about the temple like a mouse.~ */ GOTO 51
  IF ~~ THEN REPLY #79440 /* ~Not to worry. I'll question him for you.~ */ GOTO 48
  IF ~~ THEN REPLY #79441 /* ~Nor am I. Good day to you.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #79442 /* ~Get out of here, <PRO_RACE>. Leave me to Darathon's work.~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79443 /* ~Darathon's work is a fool's labor. Join me. Together we can turn this cult to more useful ends.~ */ GOTO 52
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79443 /* ~Darathon's work is a fool's labor. Join me. Together we can turn this cult to more useful ends.~ */ GOTO 56
  IF ~~ THEN REPLY #79444 /* ~Yeah, I don't think I'll be doing that.~ */ GOTO 54
  IF ~~ THEN REPLY #79445 /* ~Yeah, all right.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 52 // from: 49.2 51.0 54.1
  SAY #79446 /* ~Would that I could. Begone, <PRO_RACE>. 'Twixt the two of us, the Twofold Heresy is not much longer for the world.~ */
  IF ~~ THEN REPLY #79447 /* ~What are you saying?~ */ GOTO 53
  IF ~~ THEN REPLY #79448 /* ~If you say so. Good day to you, Lemzenn.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79449 /* ~Well, that's intriguing. Tell me more.~ */ GOTO 53
  IF ~~ THEN REPLY #79450 /* ~That's something you and the heresy share in common.~ */ GOTO 59
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.2
  SAY #79451 /* ~I've said all I'll say. Go from this place, lest you share its fate.~ */
  IF ~~ THEN REPLY #79452 /* ~You've convinced me. Farewell, Lemzenn.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79453 /* ~I'm afraid I can't do that.~ */ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 51.2
  SAY #79454 /* ~I said begone.~ */
  IF ~~ THEN REPLY #79455 /* ~And I told you no.~ */ GOTO 55
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79456 /* ~Join me. Together we can bend this cult to our will. Think of the power we would wield.~ */ GOTO 52
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79456 /* ~Join me. Together we can bend this cult to our will. Think of the power we would wield.~ */ GOTO 58
  IF ~~ THEN REPLY #79457 /* ~All right, all right. I can take the hint.~ */ DO ~AddJournalEntry(85053,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #79458 /* ~I'll begone from this place after you've begone from this world.~ */ GOTO 56
END

IF ~~ THEN BEGIN 55 // from: 44.3 53.1 54.0
  SAY #79459 /* ~Then you leave me no choice.~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 56 // from: 48.1 51.1 54.4
  SAY #79460 /* ~You chose your fate, viper!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 0.1 2.2 39.2
  SAY #79461 /* ~Venomous cur! In Shar's name, die!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 15.4 38.0 54.2
  SAY #79462 /* ~I'll open your throat, you treacherous snake!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 46.2 52.3
  SAY #79463 /* ~The crows will gnaw on your bones, <PRO_RACE>!~ */
  IF ~~ THEN DO ~AddJournalEntry(85054,INFO)
Enemy()
~ EXIT
END
