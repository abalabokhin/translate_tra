// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BIMOEN25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BIMOEN25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #68312 /* ~I certainly hope not. I... I've been thinking more and more lately about that myself, though.~ [IMOE2515] */
  IF ~~ THEN EXTERN ~BAERIE25~ 45
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68317 /* ~Yeah... <PRO_HESHE>'s been living with it longer too. Sometimes, when it's quiet... I can hear the taint in my heart whispering to me. It says awful things, and I almost want to scream to shut them out.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 46
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68320 /* ~Well... other than that time I got up in the middle of the night to snatch a bag full of cinnamon cookies, heck no.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 47
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68324 /* ~Ha ha! Oh, come on, Aerie! Lighten up, will ya? I'll tell ya what... if I have any desires to murder you in the middle of the night, you'll be the first to know, okay?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 48
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68331 /* ~Well, excuse me, <PRO_LADYLORD> Serious Pants. I'll just trot on down to the end of the line, then, and wait for my head to explode. Sheesh.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ImoenGiveSoul","GLOBAL",2)
Global("ExpBImoen1","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #68335 /* ~So... Sarevok. You've had an itty-bitty piece of my soul in there for quite a while now. What's it been like?~ [IMOE2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen1","LOCALS",1)
~ EXTERN ~BSAREV25~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68342 /* ~No, I'm serious. Does the fact that you've got a piece of me inside you make any difference at all? Tell me... you owe me that much.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68345 /* ~All—all right, stop... I wasn't really serious...~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 3
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68348 /* ~Stop! Enough... I won't bother you, Sarevok, just—~ */
  IF ~  Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~BSAREV25~ 5
  IF ~  !Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~BSAREV25~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68350 /* ~I... I was enough to help kill you once, Sarevok! And I'll stand by <CHARNAME> to the end, just you wait. It was... obviously a mistake to talk to you. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68352 /* ~I... thanks, Sarevok. I guess. Um... excuse me...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Global("ExpBImoen2","LOCALS",0)
~ THEN BEGIN 11 // from:
  SAY #68353 /* ~What... what was it like to die, Sarevok? Seeing as you've been through the experience repeatedly, I can't help but wonder if you've developed some... perspective on it?~ [IMOE2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen2","LOCALS",1)
~ EXTERN ~BSAREV25~ 7
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68356 /* ~Yeah, but that's different. That's just some blackness and it's like, "Oops, here you go!" I don't think I've ever been really, really dead like you have.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 8
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68357 /* ~Oh, you don't fool me. I'm an archmage, after all... and you're nothing but bluster. Tell me what I want to know!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 9
END

IF WEIGHT #2 ~  InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("ExpBImoen3","LOCALS",0)
~ THEN BEGIN 14 // from:
  SAY #68437 /* ~So. You're part of that Order of the Radiant Heart, right, Anomen? The paladins and clerics that run around Amn getting outraged at everything?~ [IMOE2504] */
  IF ~  !Alignment("Anomen",CHAOTIC_NEUTRAL)
~ THEN DO ~SetGlobal("ExpBImoen3","LOCALS",1)
~ EXTERN ~BANOME25~ 45
  IF ~  Alignment("Anomen",CHAOTIC_NEUTRAL)
~ THEN DO ~SetGlobal("ExpBImoen3","LOCALS",1)
~ EXTERN ~BANOME25~ 46
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68445 /* ~Well, a full hundred of them marched all solemn-like up to Candlekeep about ten years ago, all to donate a single book to the monks. Did you know about that?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 47
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68449 /* ~It was a big book, as I recall. I stole into the archive to look at it... did you know it had all sorts of pictures of naked men and women? Total filth! I'm surprised the Order even had something like that.~ */
  IF ~  !Alignment("Anomen",CHAOTIC_NEUTRAL)
~ THEN EXTERN ~BANOME25~ 48
  IF ~  Alignment("Anomen",CHAOTIC_NEUTRAL)
~ THEN EXTERN ~BANOME25~ 49
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68455 /* ~Well, I don't know about that. Winthrop caught me peeking and gave me hell like you wouldn't believe... but I noticed he kept the book in his room after that point.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 50
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68460 /* ~Oh, they're not so bad, I guess. Better them than some of the evil I've seen... they can just be kinda pompous, as I remember. You're not as bad as I figured you might be, though, Anomen.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 51
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68465 /* ~Cernd, what is it? You've been looking at me funny for days now.~ [IMOE2516] */
  IF ~~ THEN EXTERN ~BCERND25~ 29
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68468 /* ~I see. You are worried about my being a child of Bhaal. Is that it? Well, I'm sure I'll let you know if I'm going to change into some monstrous killing machine.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 30
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68471 /* ~But I just might, is that it? Cernd, I like you, but don't treat me like I don't know myself. I'm fine, really.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 31
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68475 /* ~Besides, I'm hoping for bird. Heh. Kidding.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
Global("ExpBImoen4","LOCALS",0)
~ THEN BEGIN 23 // from:
  SAY #68477 /* ~You look a little down, Edwin. You're not upset, are you?~ [IMOE2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen4","LOCALS",1)
~ EXTERN ~BEDWIN25~ 12
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68479 /* ~You've become less blustery, I think. Maybe... maybe you're mad everyone else is finding destinies and prophecies and generally surpassing you in every way?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 13
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68481 /* ~I mean, even me, little frail Imoen, is a big scary child of Bhaal now! That's got to be frustrating.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 14
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68483 /* ~Hey Edwin! BOO!~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 15
END

IF ~~ THEN BEGIN 27 // from:
  SAY #68485 /* ~He flinched! The big bad mage flinched! HAHA! Oooh, look, I'm Bhaal. I'm big and scary, ooohh.~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 16
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68487 /* ~Oooooh, don't worry, the big bad Imoen won't scare you no more. Heeheehee... "Boo," I says, and he jumped out of his skin... *snicker*~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 17
END

IF ~~ THEN BEGIN 29 // from:
  SAY #68490 /* ~I suppose, Jaheira. What is it you want?~ [IMOE2518] */
  IF ~~ THEN EXTERN ~BJAHEI25~ 2
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68492 /* ~I don't... I'm not... Well, actually, I have been a little nervous around you because of... well...~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 3
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68494 /* ~I don't mean to be a stranger, but... people will see me differently now. I just know.~ */
  IF ~~ THEN EXTERN ~BJAHEI25~ 4
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68496 /* ~I know. Thanks though.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  InParty("Minsc")
See("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("ExpBImoen5","LOCALS",0)
~ THEN BEGIN 33 // from:
  SAY #68497 /* ~Minsc, I want a hamster.~ [IMOE2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen5","LOCALS",1)
~ EXTERN ~BMINSC25~ 28
END

IF ~~ THEN BEGIN 34 // from:
  SAY #68499 /* ~Not Boo, you goof. My own hamster. I just see how calming he is for you, and as a pet, he seems very easy to maintain. I just thought...~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 29
END

IF ~~ THEN BEGIN 35 // from:
  SAY #68501 /* ~Well, I don't want one right away. I doubt I could manage one on the road as well as you, but once this is done, maybe then.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 30
END

IF ~~ THEN BEGIN 36 // from:
  SAY #68503 /* ~Yes, you have, Minsc. Yes, you have.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  InParty("Cernd")
See("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("ExpBImoen6","LOCALS",0)
~ THEN BEGIN 37 // from:
  SAY #68531 /* ~Why, hullo, Cernd. You're a druid, right? Maybe you can answer a question for me.~ [IMOE2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen6","LOCALS",1)
~ EXTERN ~BCERND25~ 32
END

IF ~~ THEN BEGIN 38 // from:
  SAY #68537 /* ~I would never make fun of you, Cernd. Although you do look cute when you're frustrated.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 33
END

IF ~~ THEN BEGIN 39 // from:
  SAY #68542 /* ~Well... how does someone become a druid? You don't just wake up one day and decide you want to go kiss a tree, do you?~ */
  IF ~~ THEN EXTERN ~BCERND25~ 34
END

IF ~~ THEN BEGIN 40 // from:
  SAY #68545 /* ~Actually, yes. I was eight years old, and Winthrop had this big gold chain hanging out of the back pocket of his robes all day, staring me in the face. I just couldn't help myself.~ */
  IF ~~ THEN EXTERN ~BCERND25~ 35
END

IF ~~ THEN BEGIN 41 // from:
  SAY #68548 /* ~Well, I suppose I could be all angsty and mope around, but I leave that to <CHARNAME>. Oh, wait... I think <PRO_HESHE> heard us. Let's go over here...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #68639 /* ~Yup. I was climbing the walls and driving the monks up them since I was a little girl. Why?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 72
END

IF ~~ THEN BEGIN 43 // from:
  SAY #68641 /* ~Sure did. We were both Gorion's wards, and it wasn't like there were lots of us kids around, you know.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 73
END

IF ~~ THEN BEGIN 44 // from:
  SAY #68646 /* ~Heck, I don't mind. Um... <CHARNAME> might, though. You think <PRO_HESHE> can hear us?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 74
END

IF ~~ THEN BEGIN 45 // from:
  SAY #68650 /* ~Hee hee. Yeah, okay, whatever. I don't know about my grace, but I'm not all that innocent, Haer'Dalis. I can smell a cheesy come-on from a mile away.~ [IMOE2517] */
  IF ~~ THEN EXTERN ~BHAERD25~ 28
END

IF ~~ THEN BEGIN 46 // from:
  SAY #68652 /* ~Uh-huh.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 29
END

IF ~~ THEN BEGIN 47 // from:
  SAY #68655 /* ~I...~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 31
END

IF ~~ THEN BEGIN 48 // from:
  SAY #68657 /* ~Whew. Gosh, you're good.~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 32
END

IF ~~ THEN BEGIN 49 // from:
  SAY #68659 /* ~Write a book. I'll buy it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #68662 /* ~Oh! Well... no, I... I just thought... uh...~ [IMOE2519] */
  IF ~~ THEN EXTERN ~BKELDO25~ 38
END

IF ~~ THEN BEGIN 51 // from:
  SAY #68665 /* ~No, no, that's not it! I... I was just... I was just trying to find out if you're as muscular under your armor as you look.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 39
END

IF ~~ THEN BEGIN 52 // from:
  SAY #68667 /* ~Oh, I know that you're married and all that, Keldorn... but do you have *any* idea how good you look? I... I can't help myself, I just want to touch you all the time!~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 40
END

IF ~~ THEN BEGIN 53 // from:
  SAY #68671 /* ~Oh, get over yourself already, Keldorn! Sheesh. *giggle* Here's your ring back. I won't take it again, I promise.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #68672 /* ~I don't know what it is, Keldorn... maybe it's the Bhaal essence in me. I just want to run my fingers through your hair and nibble on your ears! Oh, Keldorn, you drive me so wild!~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 41
END

IF WEIGHT #6 ~  InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("ExpBImoen7","LOCALS",0)
~ THEN BEGIN 55 // from:
  SAY #68673 /* ~So, Valygar... word on the street is that ya killed your parents. Is that true? Sounds pretty horrid, if ya ask me.~ [IMOE2508] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen7","LOCALS",1)
~ EXTERN ~BVALYG25~ 30
END

IF ~~ THEN BEGIN 56 // from:
  SAY #68679 /* ~Would you prefer to let the rumor mill have its way?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 31
END

IF ~~ THEN BEGIN 57 // from:
  SAY #68681 /* ~Well, that's a pretty sour attitude. You know, they say your face freezes like that.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 32
END

IF ~~ THEN BEGIN 58 // from:
  SAY #68686 /* ~Ooo! Funny! That's good!~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 33
END

IF ~~ THEN BEGIN 59 // from:
  SAY #68699 /* ~Ill effects? What kind of ill effects? Irritableness? Nausea, tone deafness, sudden cravings for pasta in the middle of the night? That sort of thing?~ [IMOE2521] */
  IF ~~ THEN EXTERN ~BMAZZY25~ 24
END

IF ~~ THEN BEGIN 60 // from:
  SAY #68701 /* ~There's no guarantee that I'll do anything like <CHARNAME>, Mazzy. It may be too early to tell, even, for me... and even then I may not gain any of the powers <CHARNAME> has.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 25
END

IF ~~ THEN BEGIN 61 // from:
  SAY #68703 /* ~Well... a little, maybe. I won't say it's been easy, but I don't know how you can help me, Mazzy.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 26
END

IF ~~ THEN BEGIN 62 // from:
  SAY #68706 /* ~I suppose you're right. Thanks.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~  InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("ExpBImoen8","LOCALS",0)
~ THEN BEGIN 63 // from:
  SAY #68708 /* ~You know, Jan... I was listening to a story you were telling a little earlier. I thought it was quite fascinating.~ [IMOE2509] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen8","LOCALS",1)
~ EXTERN ~BJAN25~ 54
END

IF ~~ THEN BEGIN 64 // from:
  SAY #68711 /* ~And neither will <CHARNAME>, the way <PRO_HESHE> was groaning. Your story did remind me of a tale I heard back in Candlekeep, though.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 55
END

IF ~~ THEN BEGIN 65 // from:
  SAY #68714 /* ~Well, it just reminded me of the bowl of goat's milk that old Winthrop used to put outside his door every evening for the dust demons. He said the dust demons could never resist goat's milk, and that they would always drink themselves into a stupor and then be too tired to enter his room... that way he would never have to spend any of his time dusting because his room was always clean.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 56
END

IF ~~ THEN BEGIN 66 // from:
  SAY #68716 /* ~It turned out that dust demons gossip a lot, and their tale of Winthrop's nightly goat milk had spread. So along comes this three-armed balor (there's a longer story about why the balor had only three arms, and besides the fact that he was nicknamed "Smart Mouth" by the greater powers in the Abyss, I won't go into it any more than that) who flies into Candlekeep in the middle of the night and storms his way over to Winthrop's cell and drinks the milk. The balor, however, had misheard the gossip and thought that he was drinking the milk of a pregnant glabrezu. Don't ask me why.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 57
END

IF ~~ THEN BEGIN 67 // from:
  SAY #68718 /* ~Indeed he was. He put up such a fuss and racket, pounding on the door to Winthrop's cell, that he woke up just about everyone in the keep. Including Gorion, who usually slept pretty soundly and didn't wake up very well anyway. Well, Gorion was all groggy and thought the keep was under attack and just about blew the roof off with a series of fireballs and lightning bolts. <CHARNAME> was so scared <PRO_HESHE> cried like a baby.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 58
END

IF ~~ THEN BEGIN 68 // from:
  SAY #68721 /* ~Gorion was terribly angry. He was grumbling, and <CHARNAME> was bawling; people were running around everywhere... it was quite a scene. They banned goat's milk from the keep, which meant that Winthrop had to dust his own room after that point and taught him a lesson about trying to get out of work, as well.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 59
END

IF ~~ THEN BEGIN 69 // from:
  SAY #68724 /* ~Oh. The monks bought him off with a tome of jokes about baatezu. I hear he's been touring the Abyss ever since. Gets heckled a lot, but what do you expect for a comedian in Hell?~ */
  IF ~~ THEN EXTERN ~BJAN25~ 60
END

IF ~~ THEN BEGIN 70 // from:
  SAY #68728 /* ~*giggle* I'll keep that in mind.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 71 // from:
  SAY #68732 /* ~The last time I saw you exert yourself over anything was the last slab of pork at an inn. If you could keep up with me with that beer gut of yours, I'd be amazed.~ [IMOE2520] */
  IF ~~ THEN EXTERN ~BKORGA25~ 23
END

IF ~~ THEN BEGIN 72 // from:
  SAY #68734 /* ~I'd be startled if a drunk dwarven oaf like yourself could hit the broad side of a barn with your axe. And while we're talking about stench, let's talk about the last time you passed out in your own vomit.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 24
END

IF ~~ THEN BEGIN 73 // from:
  SAY #68736 /* ~Brutish pig! You're nothing but a boil needing lancing!~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 25
END

IF ~~ THEN BEGIN 74 // from:
  SAY #68738 /* ~You cantankerous, foul-mouthed excuse for a gully dwarf!~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 26
END

IF ~~ THEN BEGIN 75 // from:
  SAY #68740 /* ~Aw, gee. Thanks, Korgan!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 126 112 122 even though they appear after this state */
~  InParty("Nalia")
See("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
Global("ExpBImoen9","LOCALS",0)
~ THEN BEGIN 76 // from:
  SAY #68743 /* ~Nalia, do you intend to go back to your castle once all of this is over?~ [IMOE2510] */
  IF ~~ THEN DO ~SetGlobal("ExpBImoen9","LOCALS",1)
~ EXTERN ~BNALIA25~ 9
END

IF ~~ THEN BEGIN 77 // from:
  SAY #68745 /* ~Different in what way?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 10
END

IF ~~ THEN BEGIN 78 // from:
  SAY #68747 /* ~Wow. Sounds like you've given this some serious thought.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 11
END

IF ~~ THEN BEGIN 79 // from:
  SAY #68749 /* ~That'd be a neat trick, bringing change to all of Amn. Wouldn't those Roenalls still be a thorn for you, though? And what about the Cowled Wizards?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 12
END

IF ~~ THEN BEGIN 80 // from:
  SAY #68753 /* ~Okay, somebody's getting a little scary...~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 13
END

IF WEIGHT #12 /* Triggers after states #: 126 112 122 even though they appear after this state */
~  See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("ExpBImoen10","LOCALS",0)
~ THEN BEGIN 81 // from:
  SAY #68756 /* ~I... I've been having some nightmares. Really strange ones, like sailing on rivers of blood. So *real*. You... you used to dream a lot. Right before Gorion died. Was it... was it like that?~ [IMOE2511] */
  IF ~~ THEN REPLY #68759 /* ~Yes, it was. Worse, sometimes.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",1)
~ GOTO 82
  IF ~~ THEN REPLY #68760 /* ~No, you're imagining things, Imoen.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",1)
~ GOTO 83
  IF ~~ THEN REPLY #68761 /* ~Don't worry, Imoen. It'll be okay.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",1)
~ GOTO 83
  IF ~~ THEN REPLY #68762 /* ~I don't want to talk about it.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",1)
~ GOTO 83
  IF ~~ THEN REPLY #68763 /* ~Buck up and deal with it, Imoen.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",1)
~ GOTO 84
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #68764 /* ~Worse? Then I... I don't know how much longer I can go on like this. The images... they keep coming to my mind when I sleep no matter how hard I try to block them out.~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 83 // from: 81.1 81.2 81.3
  SAY #68765 /* ~I... I don't know how much longer I can go on like this. The images... they keep coming to my mind when I sleep no matter how hard I try to block them out. And the whispering is driving me mad!~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 84 // from: 81.4
  SAY #68766 /* ~I... I don't know if I *can* deal with this, <CHARNAME>. The images... they keep coming to my mind when I sleep no matter how hard I try to block them out. And the whispering is driving me mad!~ */
  IF ~~ THEN GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 82.0 83.0 84.0
  SAY #68767 /* ~And I've started to... develop powers. Powers that reach down into the taint within me and have nothing to do with my magic.~ */
  IF ~~ THEN REPLY #68768 /* ~What sort of powers?~ */ GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #68769 /* ~Minor spells... like what you developed after you left Candlekeep. Healing... curing poison, things like that. But that means... that means I'm following the same path as you!~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.0
  SAY #68771 /* ~That means that... that things could get worse. It means that I could become the Slayer...~ */
  IF ~~ THEN REPLY #68772 /* ~Being the Slayer isn't that bad.~ */ GOTO 90
  IF ~~ THEN REPLY #68773 /* ~Everything will be all right, Imoen.~ */ GOTO 88
  IF ~~ THEN REPLY #68774 /* ~Quit your whining!~ */ GOTO 89
  IF ~~ THEN REPLY #68775 /* ~I'm sure it won't come to that.~ */ GOTO 88
  IF ~~ THEN REPLY #68776 /* ~Let's just see how it goes. We can help each other.~ */ GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.1 87.3 87.4
  SAY #68777 /* ~I... I hope you're right. The more I discover about this taint, the more I don't want it. I don't know how you ever dealt with it.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL1)
~ EXIT
END

IF ~~ THEN BEGIN 89 // from: 87.2
  SAY #68778 /* ~Whining, is it? Fine lot of help you are. Just leave me alone, then.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL1)
~ EXIT
END

IF ~~ THEN BEGIN 90 // from: 87.0
  SAY #68779 /* ~Not that bad?! I... I could kill someone! I could kill you! I... I just don't want this taint inside me. The more I learn about it, the more I want it out. Just... just leave me alone for a while.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL1)
~ EXIT
END

IF WEIGHT #13 /* Triggers after states #: 126 112 122 even though they appear after this state */
~  See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("ExpBImoen10","LOCALS",1)
~ THEN BEGIN 91 // from:
  SAY #68800 /* ~I've, um... been developing some more abilities. Bhaal abilities, like your own. I don't mean to; they just come... although I don't think they're very strong.~ [IMOE2512] */
  IF ~~ THEN REPLY #68802 /* ~What kind of abilities?~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",2)
~ GOTO 92
  IF ~~ THEN REPLY #68803 /* ~If they're not strong, then they're of no use to me.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",2)
~ GOTO 94
  IF ~~ THEN REPLY #68804 /* ~I don't need to hear about it right now, Imoen.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",2)
~ GOTO 95
  IF ~~ THEN REPLY #68805 /* ~Don't worry. This will all be over soon.~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",2)
~ GOTO 96
END

IF ~~ THEN BEGIN 92 // from: 91.0 95.1
  SAY #68806 /* ~Just some... minor spell-like powers. Although they're nothing I could do normally with my own magic... I think they're spells only priests could cast, usually.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #68807 /* ~Plus I've been going through some... physical changes as well. I notice I'm getting stronger and faster, for instance. But they aren't natural changes.~ */
  IF ~~ THEN REPLY #68814 /* ~But these are good things, aren't they?~ */ GOTO 97
  IF ~~ THEN REPLY #68815 /* ~All that's important is that you're more useful now.~ */ GOTO 94
  IF ~~ THEN REPLY #68816 /* ~Don't worry, Imoen... this will all be over soon.~ */ GOTO 96
END

IF ~~ THEN BEGIN 94 // from: 91.1 93.1
  SAY #68808 /* ~Oh. I thought maybe I meant more to you, <CHARNAME>, than just how useful I could be. My mistake. I'll... talk to someone else about it, I guess.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL2)
~ EXIT
END

IF ~~ THEN BEGIN 95 // from: 91.2
  SAY #68809 /* ~Well, sorry to *bother* you. You're the only person who can possibly understand what I'm going through, but I guess if it's too much trouble I'll just keep it to myself.~ */
  IF ~~ THEN REPLY #68810 /* ~Don't get mad at me, I'm just busy.~ */ GOTO 98
  IF ~~ THEN REPLY #68811 /* ~Fine, fine. What kind of abilities are you talking about?~ */ GOTO 92
  IF ~~ THEN REPLY #68812 /* ~Good. Now get lost.~ */ GOTO 98
END

IF ~~ THEN BEGIN 96 // from: 91.3 93.2
  SAY #68813 /* ~I hope so. I suppose this has to be resolved one way or another. Heh... I guess until then we're kinda stuck with one another, huh?~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL2)
~ EXIT
END

IF ~~ THEN BEGIN 97 // from: 93.0
  SAY #68817 /* ~I... I suppose. Maybe. But they come with such bad dreams. And I have these thoughts all the time... they cloud my mind and make me angry. I don't like it. It's not me.~ */
  IF ~~ THEN GOTO 99
END

IF ~~ THEN BEGIN 98 // from: 95.0 95.2
  SAY #68819 /* ~*Fine.* Sometimes you're not much of a <PRO_BROTHERSISTER>, you know that? Ya big jerk.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL2)
~ EXIT
END

IF ~~ THEN BEGIN 99 // from: 97.0
  SAY #68820 /* ~I guess I shouldn't whine so much, though. You've gone through all this and worse. I'll... try to keep up with ya, okay? With luck, this will be over soon anyway.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,IMOEN_BHAAL2)
~ EXIT
END

IF WEIGHT #14 /* Triggers after states #: 126 112 122 even though they appear after this state */
~  See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("ExpBImoen10","LOCALS",2)
~ THEN BEGIN 100 // from:
  SAY #68834 /* ~You know... I've been thinking a little about the last fight we were in.~ [IMOE2513] */
  IF ~~ THEN REPLY #68837 /* ~What about it?~ */ DO ~SetGlobal("ExpBImoen10","LOCALS",3)
~ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.0
  SAY #68838 /* ~I felt something come over me, <CHARNAME>. A... viciousness I've never felt before. I just wanted to tear someone's throat out with my bare hands.~ [IMOE2514] */
  IF ~~ THEN GOTO 102
END

IF ~~ THEN BEGIN 102 // from: 101.0
  SAY #68840 /* ~And when the fight was over, I was disappointed. Angry, even. For a moment, I found myself *this* close to snarling and jumping on your back. It was all a bit unsettling.~ */
  IF ~~ THEN REPLY #68842 /* ~You get used to it.~ */ GOTO 103
  IF ~~ THEN REPLY #68843 /* ~Relax. You'll be fine.~ */ GOTO 103
  IF ~~ THEN REPLY #68845 /* ~That's not good. The Slayer may be next.~ */ GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0 102.1 102.2
  SAY #68846 /* ~*shudder* Yeesh. I don't know... I'm starting to forget what I used to be like. That's almost worse.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 103.0
  SAY #68849 /* ~Oh, but don't mind me. I guess I'll just have to handle it until all this ends. It's not like I'm sprouting four extra arms and wailing like a banshee, right? Heh heh.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 105 // from:
  SAY #69197 /* ~Proper gratitude? I'd hate to think what your idea of proper gratitude would be, Viconia.~ [IMOE2522] */
  IF ~~ THEN EXTERN ~BVICON25~ 26
END

IF ~~ THEN BEGIN 106 // from:
  SAY #69199 /* ~<CHARNAME> is my half-<PRO_BROTHERSISTER>, you know! I owe <PRO_HIMHER> my life, but let's not take it that far!~ */
  IF ~~ THEN EXTERN ~BVICON25~ 27
END

IF ~~ THEN BEGIN 107 // from:
  SAY #69201 /* ~<CHARNAME> and I grew up together. I love <PRO_HIMHER> just as I loved Gorion. <CHARNAME> might feel differently, I don't know... but it doesn't matter.~ */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 107.0
  SAY #69202 /* ~Come what may, no matter how bad things get or whatever <CHARNAME> does, I'll stick by <PRO_HISHER> side. I would die for <PRO_HIMHER>, Viconia. I would give up the soul that <PRO_HESHE> saved for <PRO_HIMHER>.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 28
END

IF ~~ THEN BEGIN 109 // from:
  SAY #69204 /* ~What about you, Viconia? How many times has <CHARNAME> saved *your* life? Would you do the same for <PRO_HIMHER>? Would you put *your* life on the line?~ */
  IF ~  Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BVICON25~ 29
  IF ~  !Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~BVICON25~ 30
END

IF ~~ THEN BEGIN 110 // from:
  SAY #69909 /* ~Oh... he's so precious. Hey, since <CHARNAME> and I are brother and sister, I guess this makes me an aunt!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 158
  IF ~  InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
~ THEN EXTERN ~BJAN25~ 96
  IF ~  InParty("Korgan")
See("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
~ THEN EXTERN ~BKORGA25~ 73
END

IF ~~ THEN BEGIN 111 // from:
  SAY #70160 /* ~Gosh. Ya just, um, get right to it in the middle of everything, huh?~ */
  IF ~~ THEN EXTERN ~BVICON25~ 154
END

IF WEIGHT #9 /* Triggers after states #: 122 even though they appear after this state */
~  IsValidForPartyDialogue("Imoen2")
IsValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_imoen25","GLOBAL",0)
~ THEN BEGIN 112 // from:
  SAY #101937 /* ~What do you think?~ */
  IF ~~ THEN DO ~SetGlobal("OHR_imoen25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 20
END

IF ~~ THEN BEGIN 113 // from:
  SAY #101939 /* ~My hair, dummy. What do you think?~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 21
END

IF ~~ THEN BEGIN 114 // from:
  SAY #101941 /* ~YES! Look at it. Does it LOOK the same?~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 22
END

IF ~~ THEN BEGIN 115 // from:
  SAY #101943 /* ~You could at least TRY lying convincingly.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 23
END

IF ~~ THEN BEGIN 116 // from:
  SAY #101945 /* ~Forget it. Don't worry about it.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 24
END

IF ~~ THEN BEGIN 117 // from:
  SAY #101947 /* ~If you have to ask, then yeah, you probably have.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 118 // from:
  SAY #102050 /* ~Oh, really?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 36
END

IF ~~ THEN BEGIN 119 // from:
  SAY #102052 /* ~Fighting the evil within me takes more strength than you will ever know, Dorn Il-Khan.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 37
END

IF ~~ THEN BEGIN 120 // from:
  SAY #102054 /* ~I'm not like you. I don't want to be like you. I've seen what happens when a person gives in—it won't happen to me.~ */
  IF ~~ THEN GOTO 121
  IF ~  OR(2)
Global("OHD_urgothoz_patron","GLOBAL",1)
Global("OHD_azothet_patron","GLOBAL",1)
~ THEN EXTERN ~BDORN25~ 38
END

IF ~~ THEN BEGIN 121 // from: 120.0
  SAY #102056 /* ~I'm me. Imoen. And I'd like to stay that way.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  IsValidForPartyDialogue("Imoen2")
IsValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
Global("OHH_imoen25","GLOBAL",0)
~ THEN BEGIN 122 // from:
  SAY #102174 /* ~Would you like a donut, Hexxat?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_imoen25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 21
END

IF ~~ THEN BEGIN 123 // from:
  SAY #102176 /* ~You don't like donuts?~ */
  IF ~~ THEN GOTO 124
END

IF ~~ THEN BEGIN 124 // from: 123.0
  SAY #102177 /* ~OH. Right. Vampire. Can't eat normal-people food.~ */
  IF ~~ THEN GOTO 125
END

IF ~~ THEN BEGIN 125 // from: 124.0
  SAY #102178 /* ~It's just so easy to forget sometimes. You seem so... normal.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 22
END

IF WEIGHT #10 ~  IsValidForPartyDialogue("Imoen2")
IsValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
OR(2)
Global("OHH_cabkorkleave","GLOBAL",1)
Global("OHH_finaljournal","GLOBAL",1)
Global("OHH_imoen25_2","GLOBAL",0)
~ THEN BEGIN 126 // from:
  SAY #102180 /* ~Can I ask you something, Hexxat?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_imoen25_2","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 23
END

IF ~~ THEN BEGIN 127 // from:
  SAY #102182 /* ~Do you hate yourself?~ */
  IF ~~ THEN GOTO 128
END

IF ~~ THEN BEGIN 128 // from: 127.0
  SAY #102183 /* ~Er. That came out wrong. What I meant to say was—~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 24
END

IF ~~ THEN BEGIN 129 // from:
  SAY #102185 /* ~Well...?~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 25
END

IF ~~ THEN BEGIN 130 // from:
  SAY #102187 /* ~No. I don't think I would. But there's more to it than that, isn't there?~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 26
END

IF ~~ THEN BEGIN 131 // from:
  SAY #88609 /* ~I really don't think "green" should be a part of it, even if it is the opposite of red.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 11
END

IF ~~ THEN BEGIN 132 // from:
  SAY #88611 /* ~The Witches of What?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 12
END

IF ~~ THEN BEGIN 133 // from:
  SAY #88613 /* ~Ooh! The Sorcerers of Surge.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 13
END

IF ~~ THEN BEGIN 134 // from:
  SAY #88615 /* ~I give up! We've spent hours working on this and have nothing.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 14
END
