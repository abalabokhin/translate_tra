// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHCABRI.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHCABRI~

IF ~  Global("OHH_cabrina","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #82033 /* ~Hello, Hexxat. It's been a while.~ [OH82033] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrina","GLOBAL",3)
SetGlobal("OHH_shoureminder","GLOBAL",3)
SetGlobalTimer("OHH_shouremindertimer","GLOBAL",THREE_DAYS)
~ EXTERN ~HEXXATJ~ 347
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82036 /* ~Not so kind as they've been to you. Undeath suits you.~ [OH82036] */
  IF ~~ THEN REPLY #82038 /* ~Hexxat, who is this?~ */ GOTO 4
  IF ~~ THEN REPLY #82040 /* ~Watch your tongue, woman.~ */ GOTO 3
  IF ~~ THEN REPLY #82041 /* ~Let's find out how death suits you, cow!~ */ EXTERN ~HEXXATJ~ 348
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82043 /* ~A friend, though I long to be so much more...~ [OH82043] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 349
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #82044 /* ~I like you, <PRO_GIRLBOY>. You have sass.~ [OH82044] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 349
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #82045 /* ~I am Cabrina.~ [OH82045] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 349
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82055 /* ~L would. He was disappointed to learn of your return—disappointed, that is, because he didn't hear it from you.~ [OH82055] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 351
END

IF ~~ THEN BEGIN 6 // from:
  SAY #83911 /* ~I assume you have Dragomir's Casque? Let me see it.~ [OH83911] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 352
END

IF ~~ THEN BEGIN 7 // from:
  SAY #83913 /* ~Ensuring it does what L needs it to do, and nothing more.~ [OH83913] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #82057 /* ~He was also less than thrilled to hear of your vampire turn.~ [OH82057] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #82058 /* ~L would. He wasn't pleased to learn of your vampire turn, Hexxat.~ [OH82058] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 10 // from:
  SAY #82060 /* ~You'll try to, anyway. L wasn't pleased to learn of your turning.~ [OH82060] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 354
END

IF ~~ THEN BEGIN 11 // from:
  SAY #82061 /* ~L wasn't pleased to learn of your vampire turn, Hexxat.~ [OH82061] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 8.0 9.0 11.0
  SAY #82063 /* ~He believes you were of more use to him alive.~ [OH82063] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 355
END

IF ~~ THEN BEGIN 13 // from:
  SAY #82065 /* ~If I were you, I'd be careful to make sure this next mission goes smoothly. You wouldn't want to disappoint him.~ [OH82065] */
  IF ~~ THEN REPLY #82066 /* ~What is the mission?~ */ GOTO 16
  IF ~~ THEN REPLY #82067 /* ~Oh yes, heavens forfend you should disappoint L, after he nearly got you killed in Dragomir's Tomb.~ */ GOTO 15
  IF ~~ THEN REPLY #82068 /* ~I believe I detect a threat there.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #82069 /* ~Just an observation. I'd hate to see anything happen to Hexxat. Anything more, I mean.~ [OH82069] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 356
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #82071 /* ~Hexxat's a professional. She knew the risks when she took the job.~ [OH82071] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 356
END

IF ~~ THEN BEGIN 16 // from: 13.0
  SAY #82072 /* ~He requires a scepter once possessed by Nan Kung Chi, first high priest to the Cult of the Black Leopard.~ [OH82072] */
  IF ~~ THEN REPLY #82073 /* ~Where is this scepter?~ */ GOTO 17
  IF ~~ THEN REPLY #82074 /* ~Who possesses it now?~ */ GOTO 24
  IF ~~ THEN REPLY #82075 /* ~If he requires it, he should go get it. Now begone.~ */ EXTERN ~HEXXATJ~ 361
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #82076 /* ~The crypts of Durkon.~ [OH82076] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 357
END

IF ~~ THEN BEGIN 18 // from: 26.0
  SAY #82083 /* ~Durkon's crypts are but a step away from Amn's graveyard for she who holds the Casque of Dragomir. It allows its user to tombwalk—one house of the dead is connected to all others by threads that the Casque can expand and allow travel through. I don't imagine I need to tell you not to don the helm? No. Good. Then go and get L the Claw of the Black Leopard. Report back as soon as you've done so.~ [OH82083] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 358
END

IF ~~ THEN BEGIN 19 // from:
  SAY #83914 /* ~One other thing...~ [OH83914] */
  IF ~~ THEN REPLY #102525 /* ~What are you doing?~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #95302 /* ~Making preparations in case you're tempted to leave the job unfinished. Until you have what L wants in your hand, the Casque is a one-way ticket. You won't be allowed to return until you've achieved your objective.~ [OH95302] */
  IF ~~ THEN REPLY #83915 /* ~That hardly seems fair.~ */ GOTO 21
  IF ~~ THEN REPLY #83916 /* ~Closing off an avenue of retreat makes no sense. Why not give Hexxat the option to tombwalk if she's faced with unbeatable odds? She can retreat, recover, regroup—go back with whatever's needed to deal with the problem.~ */ GOTO 23
  IF ~~ THEN REPLY #83917 /* ~We'll have no reason to leave until the mission is accomplished.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #83918 /* ~Fair? Well, aren't you the cutest thing...?~ [OH83918] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 20.2 21.0
  SAY #83919 /* ~I'd tell you to take care, Hexxat, but I know you always do.~ [OH83919] */
  IF ~~ THEN DO ~EraseJournalEntry(84964)
AddJournalEntry(84967,QUEST)
EscapeArea()
~ JOURNAL #84966 /* ~It seems I will be taking a trip to Shou Lung in the near future—though not to a part of it any sane person would wish to see.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 20.1
  SAY #83920 /* ~That would make sense, wouldn't it? I'll discuss it with L and let you know.~ [OH83920] */
  IF ~~ THEN DO ~SetGlobal("ohh_cabrina_discuss_line","GLOBAL",1)
ActionOverride("OHHCABRI",EscapeAreaDestroy(3))
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 16.1
  SAY #82085 /* ~What matters is that L possess it, and soon. You can find the Claw—that's what the scepter is called, the Claw of the Black Leopard—in the crypts of Durkon.~ [OH82085] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 357
END

IF ~~ THEN BEGIN 25 // from:
  SAY #82086 /* ~Oh, yes. Do make me pay.~ [OH82086] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 360
END

IF ~~ THEN BEGIN 26 // from:
  SAY #82088 /* ~Enjoy something too much? Is that even possible?~ [OH82088] */
  IF ~~ THEN GOTO 18
END

IF ~  Global("OHH_cabrina","GLOBAL",6)
~ THEN BEGIN 27 // from:
  SAY #83623 /* ~Hello, friends. Hexxat, good evening. May I say you look fantastic? Good enough to eat, if only my teeth weren't so sensitive to cold...~ [OH83623] */
  IF ~~ THEN DO ~TakePartyItem("OHHCLAW")
SetGlobal("OHH_cabrina","GLOBAL",7)
SetGlobalTimer("OHH_alqadimremindertimer","GLOBAL",SEVEN_DAYS)
SetGlobal("OHH_alqadimreminder","GLOBAL",3)
EraseJournalEntry(103116)
~ EXTERN ~HEXXATJ~ 484
END

IF ~~ THEN BEGIN 28 // from:
  SAY #83632 /* ~Really, <CHARNAME>? Is that any way to greet an old friend?~ [OH83632] */
  IF ~~ THEN REPLY #83633 /* ~It's as pleasant a welcome as you're going to get from me.~ */ GOTO 30
  IF ~~ THEN REPLY #83638 /* ~No. Is one present?~ */ GOTO 29
  IF ~~ THEN REPLY #83640 /* ~It's a more pleasant welcome than you deserve, Cabrina. What does L want now?~ */ GOTO 35
END

IF ~~ THEN BEGIN 29 // from: 28.1
  SAY #83643 /* ~Come, come. Are you telling me you don't have time for a little small talk, some innuendo, vaguely implied threats, perhaps a double-entendre or two?~ [OH83643] */
  IF ~~ THEN REPLY #83644 /* ~I always got the impression that L was all business.~ */ GOTO 33
  IF ~~ THEN REPLY #83645 /* ~Something tells me we're getting those things whether we've time or not.~ */ GOTO 31
  IF ~~ THEN REPLY #83650 /* ~I've got the time, but I'm rapidly running out of patience.~ */ EXTERN ~HEXXATJ~ 486
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #83657 /* ~Well, I never! Actually, that's not true. I did once, with a lovely elf maid under a starry sky. It was an eye-opening experience. What do you say, Hexxat? Would you like your eyes opened?~ [OH83657] */
  IF ~~ THEN REPLY #83663 /* ~Is there a point to this tale?~ */ GOTO 32
  IF ~~ THEN REPLY #83666 /* ~I doubt L would want his employees fraternizing.~ */ GOTO 34
  IF ~~ THEN REPLY #83667 /* ~Your eyes are going to get blackened if you don't get to the point.~ */ EXTERN ~HEXXATJ~ 489
END

IF ~~ THEN BEGIN 31 // from: 29.1
  SAY #83668 /* ~You're very perceptive.~ [OH83668] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 486
END

IF ~~ THEN BEGIN 32 // from: 30.0
  SAY #83670 /* ~Oh, there was a point, all right...~ [OH83670] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 486
END

IF ~~ THEN BEGIN 33 // from: 29.0
  SAY #83671 /* ~He is. What can I say? I'm a naughty girl. Care to find out how naughty?~ [OH83671] */
  IF ~~ THEN REPLY #83672 /* ~It'll take more than words to win me over, Cabrina. Or Hexxat, for that matter.~ */ EXTERN ~HEXXATJ~ 486
  IF ~~ THEN REPLY #83673 /* ~You're a kitten in a den of lions, Cabrina. You don't know what naughty is, which is just as well because honestly? You couldn't handle it.~ */ EXTERN ~HEXXATJ~ 487
  IF ~~ THEN REPLY #83674 /* ~Tell us what L wants. Leave. Die. Pick one.~ */ EXTERN ~HEXXATJ~ 489
END

IF ~~ THEN BEGIN 34 // from: 30.1
  SAY #83676 /* ~You'd like to keep Hexxat for yourself, <CHARNAME>? I can't say I blame you.~ [OH83676] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 488
END

IF ~~ THEN BEGIN 35 // from: 28.2
  SAY #83679 /* ~Very well then, business before pleasure. Hexxat, L was very pleased to hear you'd successfully collected the Claw of the Black Leopard—and without taking decades this time. Good show.~ [OH83679] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 490
END

IF ~~ THEN BEGIN 36 // from:
  SAY #83690 /* ~The Shroud of the Unproved. It lies in a tomb buried in the sands of the Zakharan deserts.~ [OH83690] */
  IF ~~ THEN REPLY #83692 /* ~What sort of guardians does the Shroud have?~ */ GOTO 37
  IF ~~ THEN REPLY #83694 /* ~How did it get there?~ */ GOTO 42
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #83696 /* ~Formidable ones, I imagine. No reason to send Hexxat otherwise. You appreciate a challenge, don't you, darling?~ [OH83696] */
  IF ~~ THEN REPLY #83714 /* ~Hexxat's more than capable of dealing with whatever obstacles block her path.~ */ EXTERN ~HEXXATJ~ 491
  IF ~~ THEN REPLY #83715 /* ~Call her darling one more time and you'll face a challenge of your own, Cabrina.~ */ EXTERN ~HEXXATJ~ 492
  IF ~~ THEN REPLY #83717 /* ~If that's all you can tell us about the assignment, we'll be going now.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 38 // from:
  SAY #83722 /* ~You're trying to hurt my feelings, Hexxat. Keep it up.~ [OH83722] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 493
END

IF ~~ THEN BEGIN 39 // from:
  SAY #83766 /* ~That's all L wants. Let's go somewhere private and cozy where we can talk about what I want.~ [OH83766] */
  IF ~~ THEN REPLY #83767 /* ~No one cares what you want.~ */ EXTERN ~HEXXATJ~ 494
  IF ~~ THEN REPLY #83768 /* ~Hah! Good luck finding someplace private with that piercing squeal you call a voice.~ */ EXTERN ~HEXXATJ~ 494
  IF ~~ THEN REPLY #83769 /* ~A coffin's nice and cozy.~ */ GOTO 41
END

IF ~~ THEN BEGIN 40 // from:
  SAY #83789 /* ~I'll hold you to that, my dear.~ [OH83789] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.2
  SAY #83790 /* ~With Hexxat in it to keep me company? I imagine it would be.~ [OH83790] */
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~HEXXATJ~ 495
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 20
END

IF ~~ THEN BEGIN 42 // from: 36.1
  SAY #83800 /* ~In the tomb or under the sands?~ [OH83800] */
  IF ~~ THEN REPLY #83801 /* ~Under the sands.~ */ GOTO 43
  IF ~~ THEN REPLY #83803 /* ~In the tomb.~ */ GOTO 45
  IF ~~ THEN REPLY #83804 /* ~Either.~ */ GOTO 48
  IF ~~ THEN REPLY #83806 /* ~Both.~ */ GOTO 48
  IF ~~ THEN REPLY #83807 /* ~Stop trying to be cute and answer the question.~ */ GOTO 45
END

IF ~~ THEN BEGIN 43 // from: 42.0
  SAY #83809 /* ~Well, it's a desert and the tomb is quite old. In Zakhara, the sands devour everything eventually.~ [OH83809] */
  IF ~~ THEN REPLY #83811 /* ~And as for the Shroud's history?~ */ GOTO 45
  IF ~~ THEN REPLY #83812 /* ~Thank you, Cabrina. You've been the exact opposite of helpful.~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #83813 /* ~Fair enough.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.2
  SAY #83814 /* ~As to how the Shroud came to be in the tomb, well...~ [OH83814] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 42.1 42.4 43.0 44.0 48.0
  SAY #83815 /* ~It's a long story. Surely we can find something better to discuss than the provenance of a moldy old rag?~ [OH83815] */
  IF ~~ THEN REPLY #83816 /* ~We've got time.~ */ GOTO 47
  IF ~~ THEN REPLY #83817 /* ~This is a business meeting. The Shroud is our business. We'll talk about it, or nothing.~ */ GOTO 46
  IF ~~ THEN REPLY #83818 /* ~I'd rather spend as little time with you as possible.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 46 // from: 45.1 51.1
  SAY #83819 /* ~Very well. If you absolutely must know the story, then here it is.~ [OH83819] */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 47 // from: 45.0
  SAY #83820 /* ~I was afraid you'd say that. Very well, if you absolutely must know the story, here it is.~ [OH83820] */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 48 // from: 42.2 42.3
  SAY #83821 /* ~Well, it's a desert and the tomb is quite old. In Zakhara, the sands devour everything eventually. As to how the Shroud came to be in the tomb, well... ~ [OH83821] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 49 // from:
  SAY #83822 /* ~I expect it looks like a shroud. Unfortunately, L didn't see fit to make an illustration to accompany your orders.~ [OH83822] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #83823 /* ~As for what it is—it's a long story.~ [OH83823] */
  IF ~~ THEN REPLY #83824 /* ~We've got time.~ */ GOTO 51
  IF ~~ THEN REPLY #83825 /* ~Then talk quickly.~ */ GOTO 53
  IF ~~ THEN REPLY #83826 /* ~Then save it for another time.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #83827 /* ~I was afraid you'd say that. Surely there are more entertaining ways to spend time together than discussing the provenance of a moldy old rag?~ [OH83827] */
  IF ~~ THEN REPLY #83828 /* ~I wish to be informed, not entertained.~ */ GOTO 52
  IF ~~ THEN REPLY #83829 /* ~This is a business meeting. The Shroud is our business. We'll talk about it, or nothing.~ */ GOTO 46
  IF ~~ THEN REPLY #83830 /* ~I'd rather spend as little time with you as possible.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #83831 /* ~You are the wettest of blankets. How Hexxat can stand to be around you for more than a minute at a time, I'll never understand.~ [OH83831] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 496
END

IF ~~ THEN BEGIN 53 // from: 46.0 47.0 50.1
  SAY #83833 /* ~Ages ago, in the desert of Zakhara, four hakima belonging to the caliph of Halwa predicted the birth of a prophet who would lead their people into an age of greatness. ~ [OH83833] */
  IF ~~ THEN REPLY #83834 /* ~Hakima?~ */ EXTERN ~HEXXATJ~ 497
  IF ~~ THEN REPLY #83835 /* ~Is this going to take much longer?~ */ GOTO 55
  IF ~~ THEN REPLY #83836 /* ~I've heard enough.~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from:
  SAY #83838 /* ~Beautiful and intelligent. You are the ideal package, Hexxat. Perhaps someday I'll get to unwrap you.~ [OH83838] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 498
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #83840 /* ~I said it was a long story, <CHARNAME>. It'll go faster without you interrupting.~ [OH83840] */
  IF ~~ THEN REPLY #83841 /* ~Sorry. Proceed.~ */ GOTO 59
  IF ~~ THEN REPLY #83842 /* ~You said it was long. You never mentioned it was also boring.~ */ GOTO 56
  IF ~~ THEN REPLY #83843 /* ~It'll go fastest of all if I leave now.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 56 // from: 53.2 55.1
  SAY #83845 /* ~Would you have me tell the story or not?~ [OH83845] */
  IF ~~ THEN REPLY #83846 /* ~Go on, then.~ */ GOTO 57
  IF ~~ THEN REPLY #83847 /* ~Tell it if you wish, but not to me.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 57 // from: 56.0
  SAY #83848 /* ~I'll thank you not to interrupt again. Where was I?~ [OH83848] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 499
END

IF ~~ THEN BEGIN 58 // from:
  SAY #83850 /* ~Right, right.~ [OH83850] */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 55.0 58.0
  SAY #83851 /* ~The hakima identified this auspicious child's mother-to-be as one Badiat, a woman who didn't even know she was pregnant by her husband, Muharr. He had recently departed to fight bandits at his caliph's behest. When he didn't return, Badiat accepted the hakima's invitation to live under their caliph's protection.~ [OH83851] */
  IF ~~ THEN REPLY #83852 /* ~I can't fault her for that. She had to ensure her child's safety.~ */ EXTERN ~HEXXATJ~ 501
  IF ~~ THEN REPLY #83853 /* ~I don't like this Badiat. She's passive where she should be active, weak when strength is called for.~ */ EXTERN ~HEXXATJ~ 500
  IF ~~ THEN REPLY #83854 /* ~Claiming she did it for her child, no doubt.~ */ GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.2
  SAY #83855 /* ~Probably. If so, she made a terrible mistake.~ [OH83855] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 61 // from:
  SAY #83858 /* ~Let me finish the story and you'll find out.~ [OH83858] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 60.0 61.0
  SAY #83859 /* ~Badiat impressed the caliph with her talent for weaving beautiful abas and caftans. He placed Badiat in his harem and supplied her with the finest silk. The caliph's first wife grew jealous of Badiat. ~ [OH83859] */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.0
  SAY #83860 /* ~Finding an ally in the fourth hakima, she conspired to have Badiat poisoned. Their scheme succeeded. Mother and child were both slain, leaving the unborn as "a prophet unproved."~ [OH83860] */
  IF ~~ THEN REPLY #83861 /* ~A grim tale, though I fear not as grim as the task before us.~ */ EXTERN ~HEXXATJ~ 517
  IF ~~ THEN REPLY #83862 /* ~Which just goes to show you should never trust your husband's other wife.~ */ EXTERN ~HEXXATJ~ 502
  IF ~~ THEN REPLY #83863 /* ~So L wants us to steal a baby's shroud. An unborn baby's, no less.~ */ EXTERN ~HEXXATJ~ 517
END

IF ~~ THEN BEGIN 64 // from:
  SAY #83873 /* ~You may be undead, Hexxat, but your blood runs red hot compared to theirs.~ [OH83873] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 65 // from:
  SAY #83875 /* ~Aha. The plot thickens.~ [OH83875] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 508
END

IF ~~ THEN BEGIN 66 // from:
  SAY #83878 /* ~Farewell, Hexxat, and I mean that. I'd hate to lose you.~ [OH83878] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 67 // from:
  SAY #83880 /* ~Perhaps it's only this particular target she has feelings for.~ [OH83880] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 508
END

IF ~~ THEN BEGIN 68 // from:
  SAY #83885 /* ~And if I choose to stay?~ [OH83885] */
  IF ~~ THEN REPLY #83886 /* ~Whatever welcome you had here is long worn out.~ */ EXTERN ~HEXXATJ~ 509
  IF ~~ THEN REPLY #83887 /* ~Then I'll be forced to do something unpleasant.~ */ EXTERN ~HEXXATJ~ 509
  IF ~~ THEN REPLY #83888 /* ~Then we shall leave.~ */ EXTERN ~HEXXATJ~ 507
END

IF ~~ THEN BEGIN 69 // from:
  SAY #83890 /* ~Fare you well, Hexxat. And I mean that.~ [OH83890] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 70 // from:
  SAY #83910 /* ~Someday, perhaps. But no day soon, I promise you that.~ [OH83910] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 507
END

IF ~  Global("OHH_cabrina","GLOBAL",9)
~ THEN BEGIN 71 // from:
  SAY #84462 /* ~Hello, Hexxat. You're looking well, especially for someone who's just come from the Tomb of the Unproved. Have you got the Shroud?~ [OH84462] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrina","GLOBAL",10)
TakePartyItem("OHHSHROU")
TakePartyItem("ohhcasq")
~ EXTERN ~HEXXATJ~ 568
END

IF ~~ THEN BEGIN 72 // from:
  SAY #84466 /* ~For the time being.~ [OH84466] */
  IF ~~ THEN REPLY #84467 /* ~So L is satisfied to just let Hexxat go?~ */ EXTERN ~HEXXATJ~ 571
  IF ~~ THEN REPLY #84470 /* ~No waffling. Hexxat owes your master nothing.~ */ GOTO 75
  IF ~~ THEN REPLY #84471 /* ~She's done with your master, Cabrina. I don't want to see you again.~ */ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.2
  SAY #84472 /* ~Like I care what you want. It's what Hexxat wants to see again—or for the first time—that interests me.~ [OH84472] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 569
END

IF ~~ THEN BEGIN 74 // from:
  SAY #84474 /* ~I'll hold you to that, darling.~ [OH84474] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 75 // from: 72.1
  SAY #84475 /* ~Her current obligations have been met, it's true. But there is much L could offer a young vampire adrift in the world—and we all know this particular vampire has much to offer him. All I'm saying is that there are no bridges burnt here. If Hexxat needs something from L, she only has to ask.~ [OH84475] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 570
END

IF ~~ THEN BEGIN 76 // from:
  SAY #84478 /* ~All the way around this time, I hope. Farewell, Hexxat. <CHARNAME>.~ [OH84478] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #84485 /* ~Hexxat has done what L asked of her, if not quite as promptly as he might have hoped in the case of Dragomir's Casque. But there is much L could offer a young vampire adrift in the world—and we all know this particular vampire has much to offer him. There are no bridges burnt here. If Hexxat needs something from L, she only has to ask.~ [OH84485] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 570
END
