// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHRAFFI.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHRAFFI~

IF ~  Global("OHH_raffiyah","OH7200",1)
~ THEN BEGIN 0 // from:
  SAY #84258 /* ~What? Flies in my web? No, no, this will not do!~ [OH84258] */
  IF ~~ THEN EXTERN ~OHHSPI01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #84263 /* ~Fly away, you. Go, get out.~ [OH84263] */
  IF ~~ THEN REPLY #84264 /* ~I am <CHARNAME>. I have come for the Shroud of the Prophet Unproved.~ */ DO ~SetGlobal("OHH_raffiyah","OH7200",2)
~ GOTO 4
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84265 /* ~Yeah, that sounds like a good idea.~ */ DO ~SetGlobal("OHH_raffiyah","OH7200",2)
~ EXTERN ~HEXXATJ~ 545
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84265 /* ~Yeah, that sounds like a good idea.~ */ DO ~SetGlobal("OHH_raffiyah","OH7200",2)
~ EXIT
  IF ~~ THEN REPLY #84266 /* ~I will, in my own time.~ */ DO ~SetGlobal("OHH_raffiyah","OH7200",2)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84268 /* ~The Shroud of the Unproved?~ [OH84268] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.3
  SAY #84269 /* ~You will leave now or never again.~ [OH84269] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 545
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #84270 /* ~Tattered and old and ragged thing. What do you want with it?~ [OH84270] */
  IF ~~ THEN REPLY #84271 /* ~I seek it for a friend.~ */ GOTO 5
  IF ~~ THEN REPLY #84272 /* ~I really just want to see it. I've heard it's marvelous.~ */ GOTO 11
  IF ~~ THEN REPLY #84274 /* ~Just hand it over, and we'll take our leave of you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #84275 /* ~You'll not be friends long if you present them with that shabby cloth.~ [OH84275] */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84279 /* ~Will you give us the Shroud?~ */ GOTO 6
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #96111 /* ~There's really no talking to the guy.~ */ GOTO 6
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #84282 /* ~Give it to us and we'll have no quarrel.~ */ GOTO 6
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 546
END

IF ~~ THEN BEGIN 6 // from: 4.2 5.0 5.1 5.2
  SAY #84288 /* ~What?~ [OH84288] */
  IF ~~ THEN EXTERN ~OHHSPI01~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84291 /* ~I should kill you for such presumptuousness.~ [OH84291] */
  IF ~~ THEN REPLY #84292 /* ~I meant no offense. I only meant to say that you've lived with the Shroud so long, you're probably sick of it by now. Fresh eyes might see things differently.~ */ GOTO 12
  IF ~~ THEN REPLY #84293 /* ~Please don't.~ */ GOTO 9
  IF ~~ THEN REPLY #84294 /* ~You could try. But you wouldn't like the outcome.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2 9.0 9.2 10.0 10.1 11.3 13.0
  SAY #84295 /* ~Die, insect!~ [OH84295] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #84296 /* ~If you would live, then go.~ [OH84296] */
  IF ~~ THEN REPLY #84297 /* ~I'm afraid I can't leave without the Shroud.~ */ GOTO 8
  IF ~~ THEN REPLY #84298 /* ~Is there any wiggle room on the going part? Could I stay just for a little bit and still live?~ */ GOTO 10
  IF ~~ THEN REPLY #84299 /* ~I would live. But I will not go.~ */ GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 9.1
  SAY #84300 /* ~I said go!~ [OH84300] */
  IF ~~ THEN REPLY #84301 /* ~Can't. Sorry.~ */ GOTO 8
  IF ~~ THEN REPLY #84302 /* ~When I've got the Shroud, and not a moment sooner.~ */ GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 4.1
  SAY #84303 /* ~Oh really? You heard that? What else?~ [OH84303] */
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #84305 /* ~I heard that it was a work of exquisite beauty. That even now, centuries after its creation, the skill of its creator radiates from the piece, stunning all who set eyes upon it.~ */ GOTO 35
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #84305 /* ~I heard that it was a work of exquisite beauty. That even now, centuries after its creation, the skill of its creator radiates from the piece, stunning all who set eyes upon it.~ */ GOTO 12
  IF ~~ THEN REPLY #84306 /* ~That's all, really. It's supposed to be really good.~ */ GOTO 12
  IF ~~ THEN REPLY #84307 /* ~I heard that it's here. I want it to be somewhere else. Hand it over.~ */ GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 7.0 11.1 11.2
  SAY #84309 /* ~It was... acceptable. Tolerable work, at the time. I've learned much since then. It would embarrass me to look upon it again.~ [OH84309] */
  IF ~~ THEN REPLY #84311 /* ~You say you made the Shroud?~ */ EXTERN ~OHHSPI01~ 2
  IF ~~ THEN REPLY #84315 /* ~You're too hard on yourself. Let me see it for myself, please. I'm begging you here.~ */ EXTERN ~OHHSPI01~ 3
  IF ~~ THEN REPLY #84319 /* ~You'll feel no embarrassment, I promise you. You'll feel nothing at all when I'm finished with you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2 15.3
  SAY #84322 /* ~Are you threatening me, fly? ME?~ [OH84322] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 14 // from:
  SAY #84342 /* ~Even now, my work is ignored in favor of the wretched never-was prophet! Die! Die like Badiat and her unborn whelp! ~ [OH84342] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #84345 /* ~No longer. Now I am but a weaver.~ [OH84345] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84347 /* ~One of unsurpassed skill. Please, gentle weaver, grant my wish. Let me look upon the Shroud of the Unproved, I beg you.~ */ GOTO 35
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84347 /* ~One of unsurpassed skill. Please, gentle weaver, grant my wish. Let me look upon the Shroud of the Unproved, I beg you.~ */ EXTERN ~OHHSPI01~ 3
  IF ~~ THEN REPLY #84349 /* ~You are clearly much more, milady.~ */ GOTO 35
  IF ~~ THEN REPLY #84350 /* ~Soon you won't even be that.~ */ GOTO 13
END

IF ~~ THEN BEGIN 16 // from:
  SAY #84356 /* ~You forget your place, Jabira! It is my work to show, and they clearly want to see it.~ [OH84356] */
  IF ~~ THEN REPLY #84358 /* ~I do. I truly do.~ */ GOTO 19
  IF ~~ THEN REPLY #84360 /* ~Remember your place, Jabira.~ */ EXTERN ~OHHSPI02~ 4
  IF ~~ THEN REPLY #84362 /* ~Show me the Shroud, Raffiyah.~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from:
  SAY #84366 /* ~Jabira and Sundus belong to me, little one. They must remember their place—clearly, you must be taught yours. ~ [OH84366] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 18 // from:
  SAY #84367 /* ~Ignore my assistants. They regard themselves a little too highly. Come in, come in if you would see the shroud. Oh, this is wonderful. It's been so long since anyone expressed an interest.~ [OH84367] */
  IF ~~ THEN EXTERN ~OHHSPI01~ 5
END

IF ~~ THEN BEGIN 19 // from: 16.0 16.2
  SAY #84855 /* ~Jabira! Fetch the Shroud. Be gentle with it... it has not seen the light in many years.~ [OH84855] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhcut06")
~ EXIT
END

IF ~  Global("ohh_raffiyah_shroud","OH7200",1)
~ THEN BEGIN 20 // from:
  SAY #84375 /* ~Here it is. As I say, it's quite old and it is not my best work, but perhaps it's not as bad as I remembered...?~ [OH84375] */
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #84378 /* ~It is everything I had heard, and more. A marvelous piece of work.~ */ DO ~AddJournalEntry(85190,INFO)
GiveItem("ohhshrou",Player1)
SetGlobal("OHH_raffiyah_shroud","OH7200",2)
~ GOTO 35
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #84378 /* ~It is everything I had heard, and more. A marvelous piece of work.~ */ DO ~AddJournalEntry(85190,INFO)
GiveItem("ohhshrou",Player1)
SetGlobal("OHH_raffiyah_shroud","OH7200",2)
~ GOTO 22
  IF ~~ THEN REPLY #84380 /* ~It must have been a thing of true beauty when you first made it. But you were right: It's old now, ragged. Hardly worthy to touch the body of the prophet.~ */ DO ~GiveItem("ohhshrou",Player1)
SetGlobal("OHH_raffiyah_shroud","OH7200",2)
~ EXTERN ~OHHSPI01~ 6
  IF ~~ THEN REPLY #84381 /* ~It is all that I require. Farewell.~ */ DO ~AddJournalEntry(85190,INFO)
GiveItem("ohhshrou",Player1)
SetGlobal("OHH_raffiyah_shroud","OH7200",2)
~ GOTO 34
END

IF ~~ THEN BEGIN 21 // from:
  SAY #84395 /* ~You dare criticize my work? MINE? You despicable vermin? That shroud will be the last thing you ever see!~ [OH84395] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #84396 /* ~You flatter me.~ [OH84396] */
  IF ~~ THEN REPLY #84398 /* ~May I keep it?~ */ GOTO 29
  IF ~~ THEN REPLY #84400 /* ~None of that, now. You are truly the greatest weaver I've ever encountered.~ */ GOTO 24
  IF ~~ THEN REPLY #84402 /* ~I've not come to praise you, spider-thing.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.2
  SAY #84404 /* ~Then join the Unproved!~ [OH84404] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #84406 /* ~It's been too long since I had the chance to talk to someone of such refined taste. You provide a welcome respite from my servants' chattering.~ [OH84406] */
  IF ~~ THEN REPLY #84407 /* ~This shroud is wonderful. Is there anything, anything at all, I could offer in exchange for it?~ */ GOTO 34
  IF ~~ THEN REPLY #84409 /* ~Your patience is admirable, as is everything about you.~ */ GOTO 36
  IF ~~ THEN REPLY #84411 /* ~I'll provide you a respite from all that vexes you, monster.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.2
  SAY #84412 /* ~All your flattering words are as smoke. Die!~ [OH84412] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #84415 /* ~Stop your chattering, you two! They are right. The work is old. Though I have no love for the prophet, even he deserves better than this tattered rag.~ [OH84415] */
  IF ~~ THEN REPLY #84416 /* ~Perhaps you could weave a new shroud? With all that you've learned over the years, I'm sure that what you make now would be vastly superior to the old one, even when it were new.~ */ GOTO 27
  IF ~~ THEN REPLY #84418 /* ~I'd be willing to take this tattered rag off your hands. Legs. You know what I mean.~ */ GOTO 34
  IF ~~ THEN REPLY #84419 /* ~I'm glad you think so, as it means you'll not be disappointed when I take it.~ */ GOTO 32
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #84421 /* ~Yes... Yes! A new shroud! A veil of such beauty that all shall forget who lies beneath! Jabira! Sundus! We shall commence work immediately.~ [OH84421] */
  IF ~~ THEN REPLY #84423 /* ~I cannot express the gratitude I feel having been allowed to gaze upon your work, Raffiyah. I shall treasure this memory.~ */ DO ~AddJournalEntry(85190,INFO)
~ GOTO 28
  IF ~~ THEN REPLY #84425 /* ~You are as wise as you are beautiful. I'll get rid of the old shroud for you.~ */ GOTO 33
  IF ~~ THEN REPLY #84426 /* ~I'll leave you to your labors.~ */ DO ~AddJournalEntry(85190,INFO)
~ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.2
  SAY #84428 /* ~Yes, yes. Go away now. There's much to be done.~ [OH84428] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 548
END

IF ~~ THEN BEGIN 29 // from: 22.0
  SAY #84430 /* ~...What?~ [OH84430] */
  IF ~~ THEN REPLY #84431 /* ~Forgive my coarse manners, I beg you. The stunning quality of your work affected me deeply. I should not have been so vulgar.~ */ GOTO 30
  IF ~~ THEN REPLY #84433 /* ~The Shroud. I would have it for my own.~ */ GOTO 33
  IF ~~ THEN REPLY #84435 /* ~I'm taking the Shroud, weaver.~ */ GOTO 34
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #84437 /* ~Liar!~ [OH84437] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 34.2
  SAY #84438 /* ~Wicked thing! My work is the last thing your living eyes will see!~ [OH84438] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 26.2
  SAY #84440 /* ~What? What is this you tell me now?~ [OH84440] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 33 // from: 27.1 29.1
  SAY #84442 /* ~You would take the Shroud...? No, no no no...~ [OH84442] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 20.3 24.0 26.1 29.2 32.0 33.0
  SAY #84444 /* ~You care nothing for my work, beyond possessing it!~ [OH84444] */
  IF ~~ THEN REPLY #84445 /* ~Not at all. I did not lie; your weaving skills are unparalleled. It's only the Shroud that I would take.~ */ GOTO 36
  IF ~~ THEN REPLY #84446 /* ~Dear lady, you wound me! I wish only to have a memento, a reminder of my time here.~ */ GOTO 35
  IF ~~ THEN REPLY #84447 /* ~In truth, I wish only to possess the Shroud. The rest of your work is technically proficient at best. Hardly worth looking at.~ */ GOTO 31
END

IF ~~ THEN BEGIN 35 // from: 11.0 15.0 15.2 20.0 34.1
  SAY #84449 /* ~So sweet you are, so charming. ~ [OH84449] */
  IF ~~ THEN EXTERN ~OHHSPI01~ 7
END

IF ~~ THEN BEGIN 36 // from: 24.1 34.0
  SAY #84455 /* ~Flatterer. Your words are kind, but I know what your words are worth. They slide like venom off your serpent's tongue. Die! Die like Badiat and her cursed monster!~ [OH84455] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("OHHSPI01",Enemy())
ActionOverride("OHHSPI02",Enemy())
~ EXIT
END
