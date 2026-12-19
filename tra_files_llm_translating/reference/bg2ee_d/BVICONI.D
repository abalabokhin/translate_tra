// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BVICONI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BVICONI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #39 /* Triggers after states #: 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("BViconia1","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #2952 /* ~So, sister of light, they tell me you were of the winged folk.~ [VICONI45] */
  IF ~~ THEN DO ~SetGlobal("BViconia1","LOCALS",1)
~ EXTERN ~BAERIE~ 57
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2954 /* ~But you have lost your wings and fallen... What a pity. Perhaps you shall join me below and I shall teach you the ways of the dark goddess.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 58
END

IF ~~ THEN BEGIN 2 // from:
  SAY #7543 /* ~I'm certain there is a condition to your appraisal, Edwin. A Thayvian only has one person in their world: themselves.~ [VICONI65] */
  IF ~~ THEN EXTERN ~BEDWIN~ 32
END

IF ~~ THEN BEGIN 3 // from:
  SAY #7544 /* ~Perhaps, wizard. Perhaps. Unlike yourself, however, I am an outcast from my people. ~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 33
END

IF ~~ THEN BEGIN 4 // from:
  SAY #7545 /* ~Flattery will serve you no purpose, male. I will tell *you* when you may speak to me thus. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #41 /* Triggers after states #: 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Nalia")
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
Global("BViconia2","LOCALS",0)
~ THEN BEGIN 5 // from:
  SAY #8516 /* ~So, Nalia, saved any poor from their impoverished status lately? Your concerns for those in destitute poverty, something you would have little insight into, is rather... charming.~ [VICONI50] */
  IF ~~ THEN DO ~SetGlobal("BViconia2","LOCALS",1)
~ GOTO 523
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8521 /* ~Your egalitarian streak is an affront to determinism. The poor remain poor because they are lacking in the self-will and determination to seek higher stations.~ */
  IF ~~ THEN GOTO 524
END

IF WEIGHT #57 /* Triggers after states #: 126 27 602 26 25 23 22 20 19 600 17 16 14 10 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  InParty("Mazzy")
See("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
Global("CDViconiaMazzyBanter","LOCALS",0)
~ THEN BEGIN 7 // from:
  SAY #8523 /* ~Mazzy, I know little of you. I've the tiniest inkling we've met, or perhaps it was another of your diminutive people. You all look the same to me, I'm afraid.~ */
  IF ~~ THEN DO ~SetGlobal("CDViconiaMazzyBanter","LOCALS",1)
~ EXTERN ~BMAZZY~ 83
END

IF WEIGHT #58 /* Triggers after states #: 126 27 602 26 25 23 22 20 19 600 17 16 14 10 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  InParty("Yoshimo")
See("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
Global("CDViconiaYoshimoBanter","LOCALS",0)
~ THEN BEGIN 8 // from:
  SAY #8531 /* ~Yoshimo, I must admit something to you, and don't think me too brusque, but there's something in your easy banter and casual manner that I find fraudulent.~ */
  IF ~~ THEN DO ~SetGlobal("CDViconiaYoshimoBanter","LOCALS",1)
~ GOTO 525
END

IF ~~ THEN BEGIN 9 // from:
  SAY #8533 /* ~I see. There are matters so solemn that only levity cures their sting.~ */
  IF ~~ THEN GOTO 526
END

IF WEIGHT #43 /* Triggers after states #: 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  Gender(Player1,MALE)
!Global("ViconiaRomanceActive","GLOBAL",2)
See("Anomen")
InParty("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
!Global("AnomenIsKnight","GLOBAL",1)
Global("BViconia3","LOCALS",0)
~ THEN BEGIN 10 // from:
  SAY #8539 /* ~Anomen, tell me, what drew such a handsome, powerful, and charismatic individual like yourself to the dreary, hectic life of adventuring?~ [VICONI51] */
  IF ~~ THEN DO ~SetGlobal("BViconia3","LOCALS",1)
~ EXTERN ~BANOMEN~ 583
END

IF ~~ THEN BEGIN 11 // from:
  SAY #8543 /* ~Well, noble one, it seemed like a good idea at the time. And it seemed to me that all the most muscular and attractive men were doing it, so...~ */
  IF ~~ THEN EXTERN ~BANOMEN~ 47
END

IF ~~ THEN BEGIN 12 // from:
  SAY #8560 /* ~Keep your comments to yourself, <CHARNAME>. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #8562 /* ~Are you jealous, <CHARNAME>? Poor child, there is no reason to be. I've no interest in this glory hound, and he's hardly as handsome as you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #44 /* Triggers after states #: 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Keldorn")
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
Global("BViconia4","LOCALS",0)
~ THEN BEGIN 14 // from:
  SAY #8597 /* ~My mistress of the Gray Wastes is not deserving of her reputation. There are no hatreds too petty, Keldorn, as to compel forgiveness. And as I'm certain you're well aware, all pains are hidden.~ [VICONI52] */
  IF ~~ THEN DO ~SetGlobal("BViconia4","LOCALS",1)
~ GOTO 527
END

IF ~~ THEN BEGIN 15 // from:
  SAY #8599 /* ~Stay your hostility, paladin. I seek no conflict with you or your order. I've witnessed your sargh and streeaka firsthand. My humblest apologies, suliss.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #45 /* Triggers after states #: 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Cernd")
InParty("Cernd")
!StateCheck("Cernd",STATE_SLEEPING)
Global("BViconia5","LOCALS",0)
~ THEN BEGIN 16 // from:
  SAY #8602 /* ~Tree-hugger, I've a question for you: "If a tree falls in the forest, does anybody care?"~ [VICONI53] */
  IF ~~ THEN DO ~SetGlobal("BViconia5","LOCALS",1)
~ EXTERN ~BCERND~ 25
END

IF WEIGHT #46 /* Triggers after states #: 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("HaerDalis")
InParty("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("BViconia6","LOCALS",0)
~ THEN BEGIN 17 // from:
  SAY #8607 /* ~Haer'Dalis, I blame you for this damnably hummable song playing again and again in my head, over and over. You are really quite a marvelous tunesmith, not to mention a clever mimic and talented mime.~ [VICONI54] */
  IF ~~ THEN DO ~SetGlobal("BViconia6","LOCALS",1)
~ GOTO 528
END

IF ~~ THEN BEGIN 18 // from:
  SAY #8609 /* ~Men better than you have walked across lava to kiss a dog who's licked my hand, actor.~ */
  IF ~~ THEN GOTO 522
END

IF WEIGHT #48 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Valygar")
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("BViconia6b","LOCALS",0)
~ THEN BEGIN 19 // from:
  SAY #8610 /* ~Valygar, do you realize you have twigs in your hair? Dirt under your fingernails and mud on your boots? You're a filthy mess. Ha! How can I be discreet? Take a bath.~ [VICONI46] */
  IF ~~ THEN DO ~SetGlobal("BViconia6b","LOCALS",1)
~ EXTERN ~BVALYGA~ 6
END

IF WEIGHT #49 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Aerie")
InParty("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("BViconia7","LOCALS",0)
~ THEN BEGIN 20 // from:
  SAY #8617 /* ~It must be crushing to your flimsy spirit that once you soared with eagles on wings crafted by angels and now you're but a sad urchin, covered in dust of an earth you once rode wind above.~ [VICONI55] */
  IF ~~ THEN DO ~SetGlobal("BViconia7","LOCALS",1)
~ EXTERN ~BAERIE~ 95
END

IF ~~ THEN BEGIN 21 // from:
  SAY #8627 /* ~Stop whining, magpie. Oh, terribly sorry, bird metaphors are forbidden because you can't fly anymore.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #50 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Korgan")
InParty("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
Global("BViconia11","LOCALS",0)
~ THEN BEGIN 22 // from:
  SAY #8647 /* ~Korgan, I'm interested in whether your clan has ever had interaction with House DeVir?~ [VICONI56] */
  IF ~~ THEN DO ~SetGlobal("BViconia11","LOCALS",1)
~ GOTO 529
END

IF WEIGHT #51 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Edwin")
InParty("Edwin")
Gender("Edwin",MALE)
!StateCheck("Edwin",STATE_SLEEPING)
Gender("Edwin",MALE)
Global("BViconia11b","LOCALS",0)
~ THEN BEGIN 23 // from:
  SAY #8649 /* ~Dark alleyways whisper rumors of the prowess of the Thayvian men, Edwin. Would this kind of vulgar tongue-wagging be claptrap or truth?~ [VICONI47] */
  IF ~~ THEN DO ~SetGlobal("BViconia11b","LOCALS",1)
~ EXTERN ~BEDWIN~ 50
END

IF WEIGHT #59 /* Triggers after states #: 126 27 602 26 25 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)
Global("CDViconiaJanBanter","LOCALS",0)
~ THEN BEGIN 24 // from:
  SAY #8651 /* ~You're quite the entertainer, Jansen. 'Tis a shame you're so short, since your bent, sinister humors could sway my affections.~ */
  IF ~~ THEN DO ~SetGlobal("CDViconiaJanBanter","LOCALS",1)
~ EXTERN ~BJAN~ 108
END

IF WEIGHT #52 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Jaheira")
InParty("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
Global("BViconia11c","LOCALS",0)
~ THEN BEGIN 25 // from:
  SAY #8653 /* ~Tell me, Harper, who was who with your parentage? Father the darthiir, mother the rivvil? Or father human, mother elven? It's always confusing with crossbred mongrels.~ [VICONI48] */
  IF ~~ THEN DO ~SetGlobal("BViconia11c","LOCALS",1)
~ EXTERN ~BJAHEIR~ 21
END

IF WEIGHT #53 /* Triggers after states #: 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  See("Minsc")
InParty("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
Global("BViconia11d","LOCALS",0)
~ THEN BEGIN 26 // from:
  SAY #8655 /* ~Minsc, that tattoo on your face. Does it have tribal significance, or did some nursery's fingerpainting class assault you with blue pastels?~ [VICONI49] */
  IF ~~ THEN DO ~SetGlobal("BViconia11d","LOCALS",1)
~ EXTERN ~BMINSC~ 79
END

IF WEIGHT #55 /* Triggers after states #: 602 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 107 106 105 104 103 102 101 100 99 98 97 96 95 94 93 92 82 74 64 63 62 61 48 34 33 32 31 even though they appear after this state */
~  Gender(Player1,FEMALE)
!StateCheck(Player1,STATE_SLEEPING)
Global("BViconia12","LOCALS",0)
~ THEN BEGIN 27 // from:
  SAY #8657 /* ~What brought you to the Life? Surely some measure of madness.~ [VICONI66] */
  IF ~~ THEN REPLY #8658 /* ~I've no desire to discuss my past with you or anyone, Viconia.~ */ DO ~SetGlobal("BViconia12","LOCALS",1)
~ GOTO 28
  IF ~~ THEN REPLY #8659 /* ~I was raised in Candlekeep under Gorion's wise hand, and now here I am.~ */ DO ~SetGlobal("BViconia12","LOCALS",1)
~ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.0 29.0 30.0
  SAY #8660 /* ~Suit yourself. I'm sure that your tall tale would be peppered with lies and half-truths regardless.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.1
  SAY #8661 /* ~Your mundane past interests me no more than the lives of any other passing acquaintance. Tell me of your struggle with your half-brother.~ */
  IF ~~ THEN REPLY #8662 /* ~That subject is off-limits. Sorry.~ */ GOTO 28
  IF ~~ THEN REPLY #8663 /* ~I took his life, and in doing so, I restored peace and stopped a conflict with Amn.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.1
  SAY #8664 /* ~Was the fate of nations your concern, or was the conflict far more personal? Perhaps only one sibling could live to carry on the family name?~ */
  IF ~~ THEN REPLY #8666 /* ~I'd really rather not talk about this right now, Viconia.~ */ GOTO 28
  IF ~~ THEN REPLY #8667 /* ~I doubt the name was meant for either of us, Viconia, but it is in the past now.~ */ GOTO 530
END

IF WEIGHT #0 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",8)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 31 // from:
  SAY #8671 /* ~I have been watching you for a time as we travel. You have a pleasing look about you, I think. The sort of musculature that does make a woman swoon with desire. ~ [VICONI70] */
  IF ~~ THEN REPLY #8673 /* ~Truly? You find me desirable, do you?~ */ GOTO 172
  IF ~~ THEN REPLY #8674 /* ~I don't have time for such talk, Viconia. Keep your eyes to yourself.~ */ GOTO 173
END

IF WEIGHT #1 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",10)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 32 // from:
  SAY #8712 /* ~I have been thinking a little. I've been thinking of the time I've spent with the rivvil... the humans... and I have found nothing redeeming or worthwhile in them.~ [VICONI71] */
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
OR(2)
!Global("AerieRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #8713 /* ~Well, there is hardly anything redeeming or worthwhile in you either, so get used to it.~ */ GOTO 178
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
OR(2)
!Global("AerieRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #8714 /* ~You shouldn't judge all humans by the actions of a few, Viconia.~ */ GOTO 179
  IF ~  Global("JaheiraRomanceActive","GLOBAL",1)
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~BJAHEIR~ 439
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
Global("AerieRomanceActive","GLOBAL",1)
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~BAERIE~ 441
END

IF WEIGHT #2 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",12)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 33 // from:
  SAY #8724 /* ~I have acted... poorly towards you. I... I wish to apologize.~ [VICONI72] */
  IF ~~ THEN REPLY #8727 /* ~You? Apologize? The great and haughty Viconia?~ */ GOTO 184
  IF ~~ THEN REPLY #8728 /* ~*sigh* Is it not enough that I permit you to accompany us that I must put up with your constant drivel?~ */ GOTO 186
END

IF WEIGHT #3 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",2)
~ THEN BEGIN 34 // from:
  SAY #8812 /* ~So... what draws you to this part of Faerûn? Amn? Athkatla? I seem to recall you mentioning something about a mission or some bother.~ [VICONI67] */
  IF ~~ THEN REPLY #8813 /* ~I have to rescue Imoen. She's been my companion since I was young.~ */ GOTO 35
  IF ~~ THEN REPLY #8814 /* ~I need to know who captured me, for what purpose, and what they have in mind for Imoen.~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #8815 /* ~Why would you be so concerned over a prattling and addled teenager?~ */
  IF ~~ THEN REPLY #8816 /* ~Annoying or not, she's the little sister I never had, and I love her like one.~ */ GOTO 36
  IF ~~ THEN REPLY #8817 /* ~Well, she has been my closest friend since childhood and a loyal companion. ~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #8818 /* ~This perception of sibling relations is peculiar to the surface, <CHARNAME>. In the Underdark, <PRO_BROTHERSISTER>ly love can take a far more sinister tenor.~ */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #8819 /* ~Oh, how intriguing. If I didn't know better, it would seem that there is an unsavory attraction between you two. ~ */
  IF ~~ THEN GOTO 144
END

IF ~~ THEN BEGIN 38 // from: 34.1
  SAY #8820 /* ~How are you going to hunt down these culprits who ambushed you? Vermin rarely leave scent or footstep.~ */
  IF ~~ THEN REPLY #8831 /* ~The Cowled Wizards arrested the man responsible for my imprisonment and will know where to find him.~ */ GOTO 39
  IF ~~ THEN REPLY #26428 /* ~I am not sure, Viconia... I have a couple of ideas of where to start looking though, and I must make the effort.~ */ GOTO 160
  IF ~~ THEN REPLY #8833 /* ~I have a plan that's foolproof, Viconia, so don't you worry about anything.~ */ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #8834 /* ~The cowled ones are not to be taken lightly. It's whispered how their power is boundless, and their allegiances are only with the powerful.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.2
  SAY #8835 /* ~Do not patronize me, <CHARNAME>! I don't appreciate your brusque manner or where your eyes are gazing at the moment.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 132.0
  SAY #8836 /* ~Perhaps "his" war died. That does not mean other conflicts won't arise. Perhaps I ramble on; if you wish, I'll stop bothering you.~ */
  IF ~~ THEN REPLY #8837 /* ~No, no. Tell me, what have you been up to since all the trouble with Sarevok happened?~ */ GOTO 43
  IF ~~ THEN REPLY #8838 /* ~Stop bothering me, Viconia. You're right, you do ramble on.~ */ GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.1 131.1 132.1
  SAY #8839 /* ~I see you are no different from these other surface-dwellers. I shall remember this insult, jaluk.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #8840 /* ~I have been a lost soul. When your race is used as a bogeyman, it is an uphill battle to even find a bag of dirt on a stable floor for the night.~ */
  IF ~~ THEN GOTO 133
END

IF ~~ THEN BEGIN 44 // from: 134.0
  SAY #8842 /* ~I made the attempt to purchase land on the outskirts of Beregost. I dropped your good name whenever necessary to remain on steady footing locally.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 45 // from: 162.0
  SAY #8845 /* ~My neighbor was Roran Midfallow, a stout, sunburned farmer. We spoke often, and I allowed the male to bring me supplies that I needed but could not acquire.~ */
  IF ~~ THEN REPLY #8846 /* ~Go on, Viconia. Please.~ */ GOTO 163
  IF ~~ THEN REPLY #8847 /* ~You don't need to continue your story... I think I can see where this is heading. Come, let us go.~ */ GOTO 145
END

IF ~~ THEN BEGIN 46 // from: 136.0
  SAY #8848 /* ~Then he smiled a warm inviting smile. He mentioned that his younger son, Jiscanan, was busy making a feast to burst the first button, and that I was invited.~ */
  IF ~~ THEN GOTO 146
END

IF ~~ THEN BEGIN 47 // from: 137.0
  SAY #8850 /* ~I had grown weak in my trust. They chortled as I lost consciousness, saying how easy it had been and congratulating each other on a fine... a fine catch.~ */
  IF ~~ THEN REPLY #24895 /* ~What happened next, Viconia?~ */ GOTO 164
  IF ~~ THEN REPLY #8852 /* ~Those men are sick and twisted, Viconia. Don't judge all by the actions of a few.~ */ GOTO 164
END

IF WEIGHT #4 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",6)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 48 // from:
  SAY #8855 /* ~I wish to... apologize for attempting to unburden myself upon you before. I was foolish to be so weak in Beregost, and worse yet to speak to you about it.~ [VICONI69] */
  IF ~~ THEN REPLY #8857 /* ~Well, I was barely listening anyway, so don't worry about it. Let's just concentrate on killing the next orc we see.~ */ GOTO 167
  IF ~~ THEN REPLY #8858 /* ~Talking is no weakness, Viconia. You went through a horrid experience.~ */ GOTO 171
END

IF ~~ THEN BEGIN 49 // from:
  SAY #9192 /* ~Speak not to your betters, surface slave. ~ [VICONI62] */
  IF ~~ THEN EXTERN ~BJAN~ 89
END

IF ~~ THEN BEGIN 50 // from:
  SAY #9196 /* ~You do love the sound of your own voice, don't you, gnome?~ */
  IF ~~ THEN EXTERN ~BJAN~ 90
END

IF ~~ THEN BEGIN 51 // from:
  SAY #9198 /* ~Deaf? Truly? In the Underdark, the deaf are killed or used in pain threshold experiments.~ */
  IF ~~ THEN EXTERN ~BJAN~ 91
END

IF ~~ THEN BEGIN 52 // from:
  SAY #9200 /* ~<CHARNAME>, how is it that you travel with such a wee buffoon?~ */
  IF ~~ THEN REPLY #9201 /* ~Hey, don't look at me! You got him started.~ */ EXTERN ~BJAN~ 92
  IF ~~ THEN REPLY #9202 /* ~Truthfully, it all goes back to the time that Jan's cousin, Plooty Paladin-piper, got caught in a nasty flesh-golem-eating contest...~ */ EXTERN ~BJAN~ 93
END

IF ~~ THEN BEGIN 53 // from:
  SAY #9204 /* ~I refuse to listen to this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #9625 /* ~Why are you so withdrawn, <CHARNAME>? You've not said more than three words the last half day.~ */
  IF ~~ THEN REPLY #9626 /* ~I'm not withdrawn... it's just you, Viconia. It's your fault.~ */ GOTO 56
  IF ~~ THEN REPLY #9629 /* ~Bitter experience has taught me not to make fast friends with my companions.~ */ GOTO 57
END

IF ~~ THEN BEGIN 55 // from:
  SAY #9630 /* ~It's troubling to see your brow knit with worry, <CHARNAME>.~ */
  IF ~~ THEN REPLY #9632 /* ~It's not so much worry as it is... uncertainty. I'd just rather leave it alone.~ */ GOTO 58
  IF ~~ THEN REPLY #9633 /* ~I appreciate your concern, Viconia, but not to bother.~ */ GOTO 58
END

IF ~~ THEN BEGIN 56 // from: 54.0 57.1
  SAY #9635 /* ~My fault? Fine then! Consider me silent, strong and insipid one. Feel free and clear to explain this anytime the spirit moves you!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from: 54.1
  SAY #9637 /* ~I've lost trusted allies, lovers, friends... we've all suffered through the grief and loss, <CHARNAME>. All of us here have endured staggering pain.~ */
  IF ~~ THEN REPLY #9638 /* ~That doesn't make it any easier, Viconia. ~ */ GOTO 58
  IF ~~ THEN REPLY #9640 /* ~This confusion and angst I'm feeling here is still your fault, Viconia.~ */ GOTO 56
END

IF ~~ THEN BEGIN 58 // from: 55.0 55.1 57.0
  SAY #9643 /* ~Is there something there inside you that belies more than the cursory social obligations? Something more intimate?~ */
  IF ~~ THEN REPLY #9644 /* ~Perhaps, Viconia. I've got needs past the ones for hearth and home, you know.~ */ GOTO 59
  IF ~~ THEN REPLY #9645 /* ~I don't know about that, Viconia. I've got my doubts.~ */ GOTO 60
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #9650 /* ~The drow have superb tactile sense, <CHARNAME>. We feel blood flowing, rushing through passages and caverns... thrilling with the right company.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from: 58.1
  SAY #9656 /* ~Your shyness is quite charming, <CHARNAME>, but I speak with clarity gleaned from experience. ~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",14)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 61 // from:
  SAY #8705 /* ~So... it must take a very driven man to lead his life always on the road.~ [VICONI73] */
  IF ~~ THEN REPLY #9657 /* ~If you must chatter with small talk, Viconia, do it with our other companions.~ */ GOTO 193
  IF ~~ THEN REPLY #9658 /* ~I had little choice in the beginning, Viconia.~ */ GOTO 194
  IF ~~ THEN REPLY #9663 /* ~That is the type of man I am.~ */ GOTO 195
END

IF WEIGHT #6 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",16)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 62 // from:
  SAY #9717 /* ~I have been thinking, and I think that I may have been exceedingly harsh in my treatment of you once again.~ [VICONI74] */
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
OR(2)
!Global("AerieRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #9718 /* ~You treat everyone else like dirt. Why should I be any different?~ */ GOTO 209
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
OR(2)
!Global("AerieRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #9719 /* ~Don't worry about it, Viconia.~ */ GOTO 209
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
OR(2)
!Global("AerieRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #9720 /* ~May have? Don't make me laugh. You're a bitch, plain and simple. Now get lost.~ */ GOTO 211
  IF ~  Global("JaheiraRomanceActive","GLOBAL",1)
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~BJAHEIR~ 441
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
Global("AerieRomanceActive","GLOBAL",1)
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~BAERIE~ 442
END

IF WEIGHT #7 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",18)
~ THEN BEGIN 63 // from:
  SAY #9758 /* ~Have I ever told you about how I survived when I first fled to the surface?~ [VICONI75] */
  IF ~~ THEN REPLY #9759 /* ~No, you haven't.~ */ GOTO 217
  IF ~~ THEN REPLY #9760 /* ~I'm not interested in another one of your stories, Viconia.~ */ GOTO 221
  IF ~~ THEN REPLY #9732 /* ~Not now... Tell me some other time, perhaps.~ */ GOTO 222
END

IF WEIGHT #8 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",20)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 64 // from:
  SAY #9774 /* ~Tell me... has there ever been anyone special to you? A thief of your heart?~ [VICONI76] */
  IF ~~ THEN REPLY #9775 /* ~If there were, I certainly wouldn't tell you, Viconia.~ */ GOTO 67
  IF ~~ THEN REPLY #9776 /* ~I don't know. Not so far there hasn't been.~ */ GOTO 65
  IF ~~ THEN REPLY #27135 /* ~We don't have time to discuss this now.~ */ GOTO 232
END

IF ~~ THEN BEGIN 65 // from: 64.1
  SAY #9777 /* ~Never a special one who awaited her hero's return? The idea has value. I myself hope to retire to a home that doesn't change by the day.~ */
  IF ~~ THEN REPLY #9778 /* ~I doubt a self-centered drow such as yourself would ever be satisfied with the quiet life.~ */ GOTO 66
  IF ~~ THEN REPLY #9779 /* ~I said that there was nobody, and I meant it.~ */ GOTO 67
  IF ~~ THEN REPLY #27146 /* ~There may be such a woman... it could be that the answer to your question is playing itself out right now.~ */ GOTO 68
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #9780 /* ~I see. So such dreams are the sole property of spent poets like you? A drow cannot aspire to the same? I don't know why I bother with you, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 64.0 65.1
  SAY #9781 /* ~No? Is it not possible then? Could she exist: a woman who makes your pulse quicken by her closeness... who enflames you by a mere glance?~ */
  IF ~~ THEN REPLY #9782 /* ~I suppose I could admit that such a woman could exist, yes.~ */ GOTO 69
  IF ~~ THEN REPLY #9783 /* ~I think the answer to that question is playing itself out as we speak.~ */ GOTO 68
  IF ~~ THEN REPLY #27137 /* ~No, there isn't. And if there were, I can tell you truly it would not be a creature such as you!~ */ GOTO 233
  IF ~~ THEN REPLY #27143 /* ~I've had enough of your head games, Viconia. Leave me be!~ */ GOTO 232
END

IF ~~ THEN BEGIN 68 // from: 65.2 67.1
  SAY #9784 /* ~You think so? I cannot wait for the final act of this play, then... I am sure it will be worth waiting for.~ */
  IF ~~ THEN REPLY #9785 /* ~Oh, it will not disappoint, I'm sure. I've rehearsed the scene in my mind time and time again.~ */ GOTO 69
  IF ~~ THEN REPLY #9786 /* ~When the heart beats true, its song is a delight to hear.~ */ GOTO 69
  IF ~~ THEN REPLY #27152 /* ~Get over yourself, Viconia. Let's just continue on, shall we?~ */ GOTO 232
END

IF ~~ THEN BEGIN 69 // from: 67.0 68.0 68.1
  SAY #9787 /* ~Your heart is heavy with lust and burning desire, and beats proudly and strongly... but shall it be mine, or is it another's?~ */
  IF ~~ THEN REPLY #9788 /* ~It is yours certainly, Viconia. But do be gentle with it.~ */ GOTO 70
  IF ~~ THEN REPLY #27153 /* ~And what would you say if I told you my heart belonged to someone else?~ */ GOTO 234
  IF ~~ THEN REPLY #9789 /* ~*chuckle* All right, my heart is not your plaything just yet, so let's move on, shall we?~ */ GOTO 70
  IF ~~ THEN REPLY #27154 /* ~I've no interest in discussing my heart. Let's move on.~ */ GOTO 232
END

IF ~~ THEN BEGIN 70 // from: 69.0 69.2
  SAY #9790 /* ~Let's continue holding your heart and testing its mettle, but with a measure of restraint then.~ */
  IF ~~ THEN REPLY #9791 /* ~I have little interest in restraint... Only bold and forthright action matter in times such as these.~ */ GOTO 72
  IF ~~ THEN REPLY #9792 /* ~Perfect. I would appreciate seeing some restraint in you for once.~ */ GOTO 71
  IF ~~ THEN REPLY #27156 /* ~I said enough with the wordplay. Let's continue in our travels.~ */ GOTO 235
  IF ~~ THEN REPLY #27157 /* ~The mettle of my heart is not for you to test, Viconia. Enough with your head games.~ */ GOTO 235
END

IF ~~ THEN BEGIN 71 // from: 70.1
  SAY #9794 /* ~I'm surprised, <CHARNAME>. I expected so much more from a dynamic firebrand like yourself.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from: 70.0
  SAY #9795 /* ~There is all manner of mad and chaotic trouble that such unbridled enthusiasm could get us into, <CHARNAME>.~ */
  IF ~~ THEN REPLY #9796 /* ~I would have thought you'd appreciate a little enthusiasm.~ */ GOTO 73
  IF ~~ THEN REPLY #9797 /* ~You are steering this conversation into dangerous territory, Viconia... exactly what do you intend?~ */ GOTO 73
  IF ~~ THEN REPLY #27160 /* ~*chuckle* All right, enough, enough. I lay here defeated by your double entendres. I cannot keep up.~ */ GOTO 236
  IF ~~ THEN REPLY #27161 /* ~Enough with the wordplay for today. Let us move on.~ */ GOTO 235
END

IF ~~ THEN BEGIN 73 // from: 72.0 72.1
  SAY #9798 /* ~I'd be curious to see you navigate truly dangerous territory with your impulsiveness, <CHARNAME>. It would be an enthralling journey, don't you think?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",22)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 74 // from:
  SAY #9804 /* ~What was life like before you were an adventurer? Didn't it seem simpler, less complicated?~ [VICONI77] */
  IF ~~ THEN REPLY #9805 /* ~What do you mean?~ */ GOTO 75
  IF ~~ THEN REPLY #9806 /* ~It did, didn't it?~ */ GOTO 77
  IF ~~ THEN REPLY #27149 /* ~I don't know what you're playing at, Viconia, but I'm not interested.~ */ GOTO 237
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #9808 /* ~Didn't it seem simpler, easier in flavor? There were less entanglements, far less chaos. We weren't always exploring some dank, ruined place.~ */
  IF ~~ THEN REPLY #9809 /* ~I'm not in the mood to discuss such trivialities.~ */ GOTO 76
  IF ~~ THEN REPLY #9810 /* ~I would settle down if I had the choice, yes. ~ */ GOTO 77
  IF ~~ THEN REPLY #27196 /* ~I actually prefer the life of an adventurer.~ */ GOTO 238
END

IF ~~ THEN BEGIN 76 // from: 75.0
  SAY #9811 /* ~When aren't you in a mood of some gravity? I tire of your petty travails.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from: 74.1 75.1 238.2
  SAY #9812 /* ~It would be nice, wouldn't it, <CHARNAME>? To leave the insidious schemes and psychopathic madmen for others to battle and prevail over?~ */
  IF ~~ THEN REPLY #9813 /* ~You could leave this wretched excuse for a life anytime, Viconia. ~ */ GOTO 78
  IF ~~ THEN REPLY #9814 /* ~I suppose that would be something to think about. There are many things about this life I would like to leave behind.~ */ GOTO 78
  IF ~~ THEN REPLY #27209 /* ~I don't think you even know what you're talking about.~ */ GOTO 239
END

IF ~~ THEN BEGIN 78 // from: 77.0 77.1
  SAY #9815 /* ~That is an offer worth bearing witness to. It merits serious consideration, <CHARNAME>.~ */
  IF ~~ THEN REPLY #9816 /* ~But one must think about it carefully, Viconia.~ */ GOTO 79
  IF ~~ THEN REPLY #9817 /* ~I would think so, Viconia. I trust your wisdom more than most.~ */ GOTO 80
  IF ~~ THEN REPLY #27210 /* ~Well, think about it, then. But do so silently... and let us continue our travels.~ */ GOTO 241
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #9818 /* ~But what would we fill the days with? Adventuring is compelling, full of enticing treasures, untold exotica, and raging battles.~ */
  IF ~~ THEN REPLY #9820 /* ~Certainly, but with that comes pain and a rootless existence.~ */ GOTO 81
  IF ~~ THEN REPLY #9821 /* ~True, but I think I could pull back a little on the excitement for the sake of some security.~ */ GOTO 81
  IF ~~ THEN REPLY #27212 /* ~True. It's not worth it, then.~ */ GOTO 242
END

IF ~~ THEN BEGIN 80 // from: 78.1
  SAY #9819 /* ~I will definitely consider its value and place in my life, <CHARNAME>. I appreciate your words of friendship as well... they are not words I am familiar with.~ */
  IF ~~ THEN REPLY #9824 /* ~I wouldn't mind changing the definition of our friendship.~ */ GOTO 243
  IF ~~ THEN REPLY #9825 /* ~I sense that you're a good person, Viconia. Someone not unlike most of us.~ */ GOTO 244
  IF ~~ THEN REPLY #27186 /* ~I meant no friendship by them. Don't confuse my meaning.~ */ GOTO 245
END

IF ~~ THEN BEGIN 81 // from: 79.0 79.1
  SAY #9826 /* ~But doing so would mean never returning to the other path. Something to ponder over, I think.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",24)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 82 // from:
  SAY #9828 /* ~Hmm... I am wondering this: Do you ever entertain the notion of marriage?~ [VICONI78] */
  IF ~~ THEN REPLY #9829 /* ~Of course I have. Who doesn't? ~ */ GOTO 150
  IF ~~ THEN REPLY #9830 /* ~Not really, no. I've got other things to think about.~ */ GOTO 247
  IF ~~ THEN REPLY #27225 /* ~I have no desire to discuss this with you, Viconia.~ */ GOTO 246
END

IF ~~ THEN BEGIN 83 // from: 150.0 247.0
  SAY #9833 /* ~To commit to one person in all manner? It seems a bizarre internment to me, tantamount to slavery.~ */
  IF ~~ THEN REPLY #9834 /* ~You obviously don't understand the nature of marriage.~ */ GOTO 84
  IF ~~ THEN REPLY #9835 /* ~That's not necessarily true, Viconia. Marriage can be a splendid union.~ */ GOTO 86
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #9836 /* ~Variety is the spice of life. The drudgery of having the same partner... it would have to be a unique and special person, indeed.~ */
  IF ~~ THEN REPLY #9837 /* ~You wish marriage redefined to suit your flagrantly wanton ways, I suppose?~ */ GOTO 85
  IF ~~ THEN REPLY #9838 /* ~Marriage can be a wonderful thing, Viconia.~ */ GOTO 86
  IF ~~ THEN REPLY #27247 /* ~Why? How do the drow treat marriage?~ */ GOTO 151
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #9839 /* ~At least my needs are honest and forthright. I do not hide behind shallow affectations and self-deception, <CHARNAME>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 86 // from: 83.1 84.1 153.0
  SAY #9841 /* ~From what I have seen, surface custom is not so different from ours. Of course, drow culture allows for "husbands" to be disposed of and replaced.~ */
  IF ~~ THEN REPLY #9842 /* ~Are you saying that the drow women actually kill their husbands?~ */ GOTO 155
  IF ~~ THEN REPLY #9843 /* ~I take it that you dislike our form of marriage, then?~ */ GOTO 88
END

IF ~~ THEN BEGIN 87 // from: 157.0
  SAY #9844 /* ~I caught them together and bound them where they lay. I soaked them in lamp oil and flammable moss and set them ablaze.~ */
  IF ~~ THEN REPLY #9845 /* ~Certainly you did not have to be so cruel, did you?~ */ GOTO 248
  IF ~~ THEN REPLY #9846 /* ~I assume drow custom dictated that you had to kill your sister and husband.~ */ GOTO 88
  IF ~~ THEN REPLY #27263 /* ~You are a cold and vicious woman, Viconia. ~ */ GOTO 248
END

IF ~~ THEN BEGIN 88 // from: 86.1 87.1 248.1
  SAY #9847 /* ~Perhaps. I haven't devoted much thought to it, though I've noticed that the role of male and female are reversed here on the surface.~ */
  IF ~~ THEN REPLY #9848 /* ~They aren't reversed, Viconia. Men don't murder their wives.~ */ GOTO 89
  IF ~~ THEN REPLY #9849 /* ~Any man who gains your affection is one who would do well to watch his back.~ */ GOTO 250
  IF ~~ THEN REPLY #27271 /* ~Maybe. Let's keep moving, shall we?~ */ GOTO 251
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #9851 /* ~So you say. We should continue now; I am sure you have heard enough of drow customs.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 90 // from:
  SAY #9855 /* ~Don't fluster yourself with lurid daydreams, <CHARNAME>. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 91 // from:
  SAY #9859 /* ~With that attitude, nothing will ever occur to strike your passion, you brash fool.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",26)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 92 // from:
  SAY #9869 /* ~I have been thinking about the divinity that flows through your veins...~ [VICONI79] */
  IF ~~ THEN GOTO 252
END

IF WEIGHT #12 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",28)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 93 // from:
  SAY #9938 /* ~Please, disregard the things I said to you earlier. They were... ill-conceived. You... you are not drow and not worthy of such insults.~ [VICONI80] */
  IF ~~ THEN REPLY #9939 /* ~Why should I? You have crossed the line once too often!~ */ GOTO 256
  IF ~~ THEN REPLY #9940 /* ~Very well. Apology accepted.~ */ GOTO 257
END

IF WEIGHT #13 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",30)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 94 // from:
  SAY #9957 /* ~I have been told a little about this "Bhaal" of yours, but I am unfamiliar with him. Among the drow, we are taught nothing of other gods, and little enough about our own gods beyond Lolth. ~ [VICONI81] */
  IF ~~ THEN REPLY #9960 /* ~Well, I wouldn't call Bhaal "mine," exactly.~ */ GOTO 259
  IF ~~ THEN REPLY #9961 /* ~The drow have other gods besides Lolth?~ */ GOTO 261
  IF ~~ THEN REPLY #9946 /* ~Enough, Viconia. This is a topic I am not interested in pursuing at the moment.~ */ GOTO 262
END

IF WEIGHT #14 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",32)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 95 // from:
  SAY #10099 /* ~Have I ever told you how it is that I came to flee from the Underdark?~ [VICONI82] */
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
~ THEN REPLY #10110 /* ~No, you actually haven't.~ */ GOTO 279
  IF ~  OR(2)
!Global("JaheiraRomanceActive","GLOBAL",1)
!IfValidForPartyDialogue("Jaheira")
~ THEN REPLY #10112 /* ~No... nor am I particularly interested in hearing the tale.~ */ GOTO 282
  IF ~  Global("JaheiraRomanceActive","GLOBAL",1)
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~BJAHEIR~ 444
END

IF WEIGHT #15 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",34)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 96 // from:
  SAY #10261 /* ~I am ready to continue my tale... if you are willing to hear it.~ [VICONI83] */
  IF ~~ THEN REPLY #10274 /* ~Not right now, Viconia. Another time, perhaps.~ */ GOTO 291
  IF ~~ THEN REPLY #10275 /* ~Certainly, Viconia... I'd be interested to hear it.~ */ GOTO 292
END

IF WEIGHT #16 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",36)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 97 // from:
  SAY #10382 /* ~Tell me something... did you have much of a family?~ [VICONI84] */
  IF ~~ THEN REPLY #10384 /* ~Viconia, you're talking again. I've got no desire to do the same.~ */ GOTO 303
  IF ~~ THEN REPLY #10385 /* ~I've always thought of Gorion as a father and often of Imoen as a sister.~ */ GOTO 304
  IF ~~ THEN REPLY #10386 /* ~Why? What brings this on?~ */ GOTO 305
END

IF WEIGHT #17 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",38)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 98 // from:
  SAY #10438 /* ~My brother is what finally made me break my faith fully from the Spider Queen. His actions, I mean... saving me from sacrifice.~ [VICONI85] */
  IF ~~ THEN REPLY #10439 /* ~Eh? What's this? What are you babbling about now?~ */ GOTO 320
  IF ~~ THEN REPLY #10440 /* ~I thought you lost your faith when you refused to sacrifice the baby.~ */ GOTO 319
  IF ~~ THEN REPLY #10441 /* ~Viconia, I've no time for your nonsense today.~ */ GOTO 321
END

IF WEIGHT #18 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",40)
!StateCheck(Player1,STATE_SLEEPING)
~ THEN BEGIN 99 // from:
  SAY #10458 /* ~If you would... If you would please sit with me for a moment before you retire, I would be thankful. I find myself uncharacteristically overcome with anxiety, and I'm not... eager... to be alone for the evening.~ [VICONI86] */
  IF ~~ THEN REPLY #10459 /* ~Certainly. Viconia, you're shaking! What is the matter?~ */ GOTO 332
  IF ~~ THEN REPLY #10460 /* ~Forget it, Viconia... I'm not about to fall victim to another one of your head games. ~ */ GOTO 333
END

IF WEIGHT #19 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",42)
Global("SleptViconia","GLOBAL",1)
~ THEN BEGIN 100 // from:
  SAY #10465 /* ~Well, I see that you are finally awake. I hope that your pathetic exertions of last night brought at least one of us some measure of pleasure.~ [VICONI87] */
  IF ~~ THEN REPLY #10466 /* ~Pathetic? It sure didn't take you long to run cold again.~ */ GOTO 350
  IF ~~ THEN REPLY #10491 /* ~I was only trying to comfort you, Viconia... I didn't promise anything amazing.~ */ GOTO 351
  IF ~~ THEN REPLY #10494 /* ~I enjoyed myself just fine, thank you.~ */ GOTO 352
END

IF WEIGHT #20 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",42)
Global("SleptViconia","GLOBAL",0)
~ THEN BEGIN 101 // from:
  SAY #10513 /* ~Finally awake, are you? I have been watching you through the night, and each moment I do so, my stomach has churned with vileness. Your very presence makes me ill!~ [VICONI88] */
  IF ~~ THEN REPLY #10515 /* ~Is this all because I refused to sleep with you?~ */ GOTO 358
  IF ~~ THEN REPLY #10516 /* ~Well, your vicious personality does little for me either.~ */ GOTO 359
  IF ~~ THEN REPLY #10517 /* ~If this is how you intend to act, Viconia, then just leave me be.~ */ GOTO 360
END

IF WEIGHT #21 ~  Global("LoveTalk","LOCALS",44)
~ THEN BEGIN 102 // from:
  SAY #10528 /* ~I have been thinking about how you have refused to take up your destiny as the son of Bhaal...~ [VICONI89] */
  IF ~~ THEN GOTO 363
END

IF WEIGHT #22 ~  Global("LoveTalk","LOCALS",46)
~ THEN BEGIN 103 // from:
  SAY #10537 /* ~Do not stand so close to me. It is bad enough that I have to smell your stench on the occasional breeze... must I also bask in your rancid aura?~ [VICONI90] */
  IF ~~ THEN REPLY #10538 /* ~I'm not even near you, Viconia. What twisted game is this?~ */ GOTO 367
  IF ~~ THEN REPLY #10539 /* ~No, you don't. You can leave our group, if that is what you wish.~ */ GOTO 368
END

IF WEIGHT #23 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",48)
~ THEN BEGIN 104 // from:
  SAY #10561 /* ~I have a confession to make to you. Give me your ears for a moment and listen, if you possess the sense.~ [VICONI91] */
  IF ~~ THEN REPLY #10568 /* ~I have no interest in more of your games, Viconia.~ */ GOTO 372
  IF ~~ THEN REPLY #10569 /* ~I'm listening, I suppose.~ */ GOTO 373
END

IF WEIGHT #24 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",50)
~ THEN BEGIN 105 // from:
  SAY #10586 /* ~I... I cast my white flag before you. I can struggle no more. You have... you have defeated me.~ [VICONI92] */
  IF ~~ THEN REPLY #10587 /* ~What are you talking about? Defeated you?~ */ DO ~SetGlobal("LoveTalk","LOCALS",51)
~ GOTO 385
  IF ~~ THEN REPLY #10588 /* ~Ohhh no, I'm not falling for this again. Just stay away from me, you crazy bitch.~ */ DO ~SetGlobal("LoveTalk","LOCALS",51)
~ GOTO 384
END

IF WEIGHT #25 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",52)
~ THEN BEGIN 106 // from:
  SAY #10605 /* ~A good morning to you. Or, at least, as close a morning as we come with these strange hours that we keep. I trust your exertions were... worthwhile?~ [VICONI93] */
  IF ~~ THEN REPLY #10606 /* ~Hmm... this isn't a lead-up to another round of verbal abuse, is it?~ */ GOTO 394
  IF ~~ THEN REPLY #10609 /* ~I enjoyed pleasing you as much as I enjoyed myself. I hope I stack up well enough against these drow males of yours.~ */ GOTO 395
  IF ~~ THEN REPLY #10625 /* ~Very worthwhile indeed.~ */ GOTO 396
END

IF WEIGHT #26 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",54)
~ THEN BEGIN 107 // from:
  SAY #10630 /* ~Tell me... did Gorion tell you many tales of the Underdark? Did he, perchance, mention some of the races that lived below?~ [VICONI94] */
  IF ~~ THEN REPLY #10631 /* ~I've no interest in talking, Viconia... and even less in the Underdark.~ */ GOTO 401
  IF ~~ THEN REPLY #10632 /* ~He told a few tales, but not many. Tell me of these races, if you wish to.~ */ GOTO 402
END

IF ~~ THEN BEGIN 108 // from:
  SAY #11401 /* ~Ha! Do you have a problem with my presence, male?~ [VICONI60] */
  IF ~~ THEN EXTERN ~BKELDOR~ 89
END

IF ~~ THEN BEGIN 109 // from:
  SAY #11412 /* ~I look forward to your attempt... and to turning it against you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 110 // from:
  SAY #11413 /* ~You didn't think I'd wait for you to come to me, did you, knight?~ */
  IF ~~ THEN DO ~LeaveParty()
ActionOverride("Keldorn",LeaveParty())
ReallyForceSpellRES("OHSMODE3",Myself)
ReallyForceSpellRES("OHSMODE3","Keldorn")
Attack("Keldorn")
ActionOverride("Keldorn",Attack("Viconia"))
~ EXIT
END

IF ~~ THEN BEGIN 111 // from:
  SAY #11415 /* ~How noble... and how foolish.~ [VICONI61] */
  IF ~~ THEN DO ~SetGlobal("ViconiaKeldornFight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 112 // from:
  SAY #14690 /* ~That bleeding heart of yours must cost you a small fortune in laundering. Child, you're adrift in denial.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from:
  SAY #14728 /* ~My apologies, Mazzy, I thought you were stooping. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 114 // from:
  SAY #15135 /* ~We shall see when Fate plays her hand who shall be the last one standing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 115 // from:
  SAY #15136 /* ~Mark my words, the glorious day will come when the maligned shall have their time in the sun, and let all the world tremble at the prospect.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 116 // from:
  SAY #15152 /* ~Your kindred are a scourge, defending birds, trees, brooks... the dirt. It illustrates your inability to relate to anything with two legs and a language.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from: 36.0
  SAY #18451 /* ~It's ordained by custom that thinning the familial herd should be exercised. Killing or maiming your siblings is as commonplace as bearing children.~ */
  IF ~~ THEN GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #18452 /* ~Simply, love is a cruel mistress and family, sadly, an afterthought. I envy your bond, <CHARNAME>. It's truly inspiring.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 119 // from:
  SAY #20234 /* ~Ooo, such delicious fire, though better it was turned on an enemy. I would be your ally, Jaheira; your strength might even bring you respect among my kind. ~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 55
END

IF ~~ THEN BEGIN 120 // from:
  SAY #20238 /* ~Granted, you might not live to make that favorable impression, but I still say it is so. Take that as you will.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from:
  SAY #20239 /* ~Would you deny me even the sight of the trees, Jaheira? I can appreciate the strength of the oaks even though I would never live amongst them.~ [VICONI44] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 54
END

IF ~~ THEN BEGIN 122 // from:
  SAY #21491 /* ~So joyful, ranger? You find some happiness, perhaps, in the slaughter of a relative?~ [VICONI58] */
  IF ~~ THEN EXTERN ~BVALYGA~ 83
END

IF ~~ THEN BEGIN 123 // from:
  SAY #21493 /* ~Ah. I thought perhaps it was the murder of your uncle... or whatever he was. We have similarities in drow culture to such a thing.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 84
END

IF ~~ THEN BEGIN 124 // from:
  SAY #21495 /* ~Indeed? You seemed eager enough before. Perhaps he was not as evil as you thought, hm? Perhaps he should have had "evil" written across his chest?~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 85
END

IF ~~ THEN BEGIN 125 // from:
  SAY #21497 /* ~Oh, well then by all means, do point it out to me when you see it next. I would love to hear your interpretation.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 86
END

IF WEIGHT #56 /* Triggers after states #: 602 600 580 605 508 503 490 487 478 468 463 455 446 437 417 131 even though they appear after this state */
~  See("Valygar")
InParty("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("BViconia13","LOCALS",0)
~ THEN BEGIN 126 // from:
  SAY #21499 /* ~I have been thinking, ranger... and I have decided that I do feel sorry for you.~ [VICONI57] */
  IF ~~ THEN DO ~SetGlobal("BViconia13","LOCALS",1)
~ EXTERN ~BVALYGA~ 87
END

IF ~~ THEN BEGIN 127 // from:
  SAY #21501 /* ~Your family. Once so wealthy and so powerful. To be left with only a lowly male as its last member. How truly sad that is.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 88
END

IF ~~ THEN BEGIN 128 // from:
  SAY #21503 /* ~Have you no desire to produce more of your kind? Perhaps you have been rebuffed in your attempts, or perhaps your desires lie elsewhere, hmm?~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 89
END

IF ~~ THEN BEGIN 129 // from:
  SAY #21505 /* ~Ah, yes. A sad, sad, thing. To be a lowly male and to retreat from the pleasures of the female flesh.~ */
  IF ~~ THEN EXTERN ~BVALYGA~ 90
END

IF ~~ THEN BEGIN 130 // from:
  SAY #21507 /* ~Of course, Valygar, of course. I shall leave you to your sad suffering.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #27 ~  Global("ViconiaMatch","GLOBAL",1)
Global("LoveTalk","LOCALS",4)
~ THEN BEGIN 131 // from:
  SAY #14703 /* ~It's a strange time along this Sword Coast. The brink of war was averted, but the countryside remains hazardous to the citizenry. ~ [VICONI68] */
  IF ~~ THEN REPLY #24979 /* ~War? What are you talking about, Viconia?~ */ GOTO 132
  IF ~~ THEN REPLY #24981 /* ~I don't have time to hear you prattle on, Viconia... leave me be.~ */ GOTO 42
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #14709 /* ~The war your half-brother nearly started. What do you think I was speaking of?~ */
  IF ~~ THEN REPLY #24988 /* ~Why bring it up? I killed Sarevok. His plans for war died with him.~ */ GOTO 41
  IF ~~ THEN REPLY #24987 /* ~Don't talk of Sarevok like you know anything about it. Believe me, you haven't a clue... so remain quiet.~ */ GOTO 42
END

IF ~~ THEN BEGIN 133 // from: 43.0
  SAY #24856 /* ~Children throwing apples, merchants loosing the hounds, hunters with their arrows... and for what? Tales around a dinner table, a few guffaws at a watering hole?~ */
  IF ~~ THEN GOTO 134
END

IF ~~ THEN BEGIN 134 // from: 133.0
  SAY #24860 /* ~It has been trying past endurance, <CHARNAME>. *sigh*~ */
  IF ~~ THEN REPLY #24992 /* ~Well, how have you survived since we parted ways?~ */ GOTO 44
  IF ~~ THEN REPLY #24993 /* ~Everyone must endure hardships, Viconia. Come... let's continue our journey.~ */ GOTO 145
END

IF ~~ THEN BEGIN 135 // from: 44.0
  SAY #24864 /* ~I remained hooded at all times, and it was only a matter of time and materials before I would own my own homestead, away from prying eyes.~ */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 136 // from: 163.0
  SAY #24873 /* ~The time to reveal myself as drow came one late afternoon. A warm day; the sun was dappling along the south quarter of his farmland, and I pulled down my hood.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 137 // from: 146.0
  SAY #24880 /* ~When I reached his farmhouse, I learned his true intentions. Somebody hit me in the back of my skull, and the ground rushed up to meet me.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 138 // from: 164.0
  SAY #24887 /* ~I could see nothing except for the lid of a coffin. They had buried me alive... a mistake not to kill me outright.~ */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #24892 /* ~The fools knew the name "drow," but were ignorant of my true spirit. Pain is the handmaiden of my people; their tortures were amateurish in comparison.~ */
  IF ~~ THEN GOTO 140
END

IF ~~ THEN BEGIN 140 // from: 139.0
  SAY #24894 /* ~I split the coffin lid and let the earth in. I clawed to the surface, and pain did not slow me... I would not let weakness deter me from vengeance.~ */
  IF ~~ THEN REPLY #25016 /* ~What did you do then?~ */ GOTO 165
  IF ~~ THEN REPLY #25017 /* ~Enough of your morbid story, Viconia... I can hear no more.~ */ GOTO 145
END

IF ~~ THEN BEGIN 141 // from: 165.0
  SAY #24912 /* ~Jiscanan, the younger son, left to use the outhouse. I jammed a stake in the door, trapping him inside. Then I set the building aflame. ~ */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 142 // from: 141.0
  SAY #24916 /* ~Roran came running, yelling to Funnard. As he stood helpless before the flames, I wrapped a garrote around his neck...~ */
  IF ~~ THEN GOTO 166
END

IF ~~ THEN BEGIN 143 // from: 166.0
  SAY #24919 /* ~By this time, the elder son, Funnard, returned with a bucket from the well to find his father's corpse and his brother a smoldering ember.~ */
  IF ~~ THEN GOTO 147
END

IF ~~ THEN BEGIN 144 // from: 37.0
  SAY #24967 /* ~*chuckle* Oh, do not glare at me so, <CHARNAME>. I am only teasing. This girl was raised with you, I understand... so, yes, naturally you will spring to her rescue.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 145 // from: 45.1 134.1 140.1
  SAY #24989 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 146 // from: 46.0
  SAY #25007 /* ~We walked to his farmhouse, where his other son, a surly oaf named Funnard, was sickling quackgrass in the front yard.~ */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 147 // from: 143.0
  SAY #25021 /* ~He dropped to his knees in shock, which afforded me a height advantage as I caved his head with a miner's mallet. ~ */
  IF ~~ THEN REPLY #25024 /* ~I am... glad that you had your revenge.~ */ GOTO 148
  IF ~~ THEN REPLY #25025 /* ~That's horrid, Viconia! You didn't need to kill the farmers. Revenge only brings more suffering.~ */ GOTO 149
END

IF ~~ THEN BEGIN 148 // from: 147.0
  SAY #25027 /* ~I am drow. And I let myself be lulled, foolishly. The vengeance was bitter, <CHARNAME>, because my own stupidity had made it necessary.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 149 // from: 147.1
  SAY #25028 /* ~I let my guard lower once and paid the price for believing the surface-dwellers might let me be, <CHARNAME>. What do you know of suffering?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 150 // from: 82.0
  SAY #25292 /* ~I don't mean necessarily merely settling down. I mean a union witnessed by sacrament and ritual, such as is custom amongst your kind.~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 151 // from: 84.2
  SAY #25297 /* ~My people have a peculiar approach to the ceremony of marriage. We choose and discard mates freely, always with the possibility of renewal and change.~ */
  IF ~~ THEN GOTO 152
END

IF ~~ THEN BEGIN 152 // from: 151.0
  SAY #25298 /* ~Usually a decade, perhaps less, and it's on to the next likely prospect. Marriage is a transient union, usually of gratification and indulgence.~ */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 153 // from: 152.0
  SAY #25299 /* ~The male is only present for servicing the female's needs, and for procreation or recreation, depending upon your disposition.~ */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 154 // from:
  SAY #25301 /* ~**REMOVED**~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from: 86.0
  SAY #25304 /* ~If they deserve it. Placing demands on the woman of the house is not done. To voice protest about the wishes of the matriarch is punishable by execution.~ */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.0
  SAY #2726 /* ~I had four husbands during my life in the Underdark... before the fall of House DeVir. I killed each one. Three for sport and one for infidelity with my sister.~ */
  IF ~~ THEN GOTO 158
END

IF ~~ THEN BEGIN 157 // from: 159.0
  SAY #2728 /* ~Of them all, my sister's betrayal was the most difficult to deal with. I didn't wish to, but punishment had to be administered.~ */
  IF ~~ THEN GOTO 87
END

IF ~~ THEN BEGIN 158 // from: 156.0
  SAY #25306 /* ~The second last to die by my hand was Riklaunim, a devious, controlling snake whose head leapt from his shoulders with a look of surprise I found most humorous.~ */
  IF ~~ THEN GOTO 159
END

IF ~~ THEN BEGIN 159 // from: 158.0
  SAY #25308 /* ~And my sister's suitor, Gomph, was prodigiously endowed but bowlegged. An obluth... an outcast. She must have heard us in bedchambers and couldn't help herself.~ */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 160 // from: 38.1
  SAY #26429 /* ~Indecisive? Hardly an attractive feature, <CHARNAME>; I suggest you scour the land and strike quickly into the heart of this man once you find him!~ */
  IF ~~ THEN GOTO 161
END

IF ~~ THEN BEGIN 161 // from: 160.0
  SAY #26430 /* ~But... that is only my humble opinion. Of course.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 162 // from: 135.0
  SAY #26432 /* ~I was not looking to be a farmer, of course. I just... wanted a place of my own. Where I could find peace.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 163 // from: 45.0
  SAY #26435 /* ~Over time, we formed an awkward friendship. He did not ask why I wore my hood, and I slowly began to trust him. He wondered, though... that was obvious.~ */
  IF ~~ THEN GOTO 136
END

IF ~~ THEN BEGIN 164 // from: 47.0 47.1
  SAY #26439 /* ~I woke up to searing pain. While unconscious, they had abused and tortured me... then tried to bury their sins. ~ */
  IF ~~ THEN GOTO 138
END

IF ~~ THEN BEGIN 165 // from: 140.0
  SAY #26447 /* ~I took my revenge, <CHARNAME>. I watched their house, listening to them celebrate their victory in the midst of drunkenness. I watched and I waited.~ */
  IF ~~ THEN GOTO 141
END

IF ~~ THEN BEGIN 166 // from: 142.0
  SAY #26452 /* ~I whispered to him of his mistake, and mine; he had underestimated a drow, and I had trusted foolishly. I tightened the wire until he breathed no more.~ */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 167 // from: 48.0
  SAY #8863 /* ~I shall do that, jaluk. And when I bash its skull in, you do not mind if I picture you in its porcine features, hm?~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 168 // from: 171.0
  SAY #8864 /* ~My entire existence has been thus since I fled the Underdark. Surfacers hate the drow without relent, and I erred in thinking otherwise even for a moment.~ */
  IF ~~ THEN REPLY #8866 /* ~Not everyone hates the drow so completely, Viconia. I don't think you're so terrible.~ */ GOTO 169
  IF ~~ THEN REPLY #8868 /* ~Yes, you were rather foolish. You should be more careful. I've had to rescue you on more than one occasion.~ */ GOTO 170
END

IF ~~ THEN BEGIN 169 // from: 168.0
  SAY #8870 /* ~You would think me terrible enough, abbil, if you knew enough about me. I am drow... make no mistake about that.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 170 // from: 168.1
  SAY #8871 /* ~Well, do tell me when it becomes a bother, <CHARNAME>, and I shall be sure to let your human kin tear me to pieces at their first opportunity.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from: 48.1
  SAY #8872 /* ~I have had nothing but ill encounters with surfacers since I fled Beregost. Their constant spite burns within my soul. I spit upon them! Oloth plynn nina!~ */
  IF ~~ THEN GOTO 168
END

IF ~~ THEN BEGIN 172 // from: 31.0
  SAY #8676 /* ~Perhaps. And what do you think of Viconia, hmm? Does her ebony glow spur lustful thoughts? Does her sharp beauty give you singular twinges of desire?~ */
  IF ~~ THEN REPLY #8679 /* ~I think you are the most exotic creature I have ever laid my eyes upon.~ */ GOTO 174
  IF ~~ THEN REPLY #8681 /* ~You know of your beauty well enough, Viconia. I'll not add to your descriptions.~ */ GOTO 175
  IF ~~ THEN REPLY #8682 /* ~Your beauty is marred only by the ugliness with which you treat others around you, Viconia.~ */ GOTO 176
  IF ~~ THEN REPLY #8683 /* ~No, it doesn't. You're not my type, truly.~ */ GOTO 177
END

IF ~~ THEN BEGIN 173 // from: 31.1
  SAY #8686 /* ~Oh, I see... <CHARNAME> does not like to be looked at, does he? *chuckle* Well, I shall have to gaze at you more often, then. Discomfort flatters you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 174 // from: 172.0
  SAY #8687 /* ~That is good to know. Not that I would deign to lie with a dog such as you, lowly male. Now turn your eyes... my skin crawls from your attentions.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 175 // from: 172.1
  SAY #8879 /* ~You are coy, yet you stare from the corner of your eyes. *chuckle* You are a salivating dog... but I'll be sure to offer a pleasing view for you now and then, hmm?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 176 // from: 172.2
  SAY #8880 /* ~I treat others only as they would treat me, had they the chance. And I know that you burn for me more than you say.~ */
  IF ~~ THEN GOTO 573
END

IF ~~ THEN BEGIN 177 // from: 172.3
  SAY #8881 /* ~And what type would that be, hmm? Your protests aside, I know where your passion lies, dog. It lies at my feet, and you shall lie there and beg soon enough.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 178 // from: 32.0 552.0 553.0
  SAY #8716 /* ~Indeed. I am despicable, am I? I am to be destroyed and murdered for no more cause than my race, is this how it is to be on the surface?~ */
  IF ~~ THEN REPLY #8717 /* ~Don't come crying to me, Viconia. No doubt most of what you get you deserve.~ */ GOTO 181
  IF ~~ THEN REPLY #8718 /* ~I am sure it is not like that everywhere... and not with everybody. But you could certainly try harder, Viconia.~ */ GOTO 182
END

IF ~~ THEN BEGIN 179 // from: 32.1 552.1 553.1
  SAY #8719 /* ~No? Shall I not judge them by the farmer in Beregost, or by the fanatics who would have burned me alive, or by the countless peasants who have hunted me?~ */
  IF ~~ THEN GOTO 180
END

IF ~~ THEN BEGIN 180 // from: 179.0
  SAY #8720 /* ~Name me one surface-dweller who has treated me with ANY civility!~ */
  IF ~~ THEN REPLY #8882 /* ~Well... what about me, for instance?~ */ GOTO 183
  IF ~~ THEN REPLY #8883 /* ~You get treated with the same civility that you show others, Viconia.~ */ GOTO 182
END

IF ~~ THEN BEGIN 181 // from: 178.0
  SAY #8721 /* ~You arrogant iblith! Jal khaless zhah waela! All trust is foolish! Words to live by.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 182 // from: 178.1 180.1
  SAY #8723 /* ~You know nothing! Shall I crawl on the ground, exposing my belly to every rivvil waiting with a knife to gut me? I think not. Leave me be, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 183 // from: 180.0
  SAY #8884 /* ~You?! You gather fools like moths to a flame and wander without any knowledge of real experience! What do you know, moronic jaluk?! Now leave me be!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 184 // from: 33.0
  SAY #8729 /* ~Certainly, make fun if you wish, but you... did not deserve my insults. You are the only surfacer who has treated me fairly and not demanded something in return.~ */
  IF ~~ THEN GOTO 185
END

IF ~~ THEN BEGIN 185 // from: 184.0
  SAY #8745 /* ~You... you are not too bad to travel with. For a lowly male, that is.~ */
  IF ~~ THEN REPLY #8746 /* ~That's your idea of an apology? Get lost, Viconia.~ */ GOTO 187
  IF ~~ THEN REPLY #8747 /* ~Had to add that last bit, eh? I accept your apology, Viconia.~ */ GOTO 188
END

IF ~~ THEN BEGIN 186 // from: 33.1
  SAY #8748 /* ~You do not have to put up with my "drivel," as you call it. Nor do you have to put up with my presence. Simply say so and I shall be on my way.~ */
  IF ~~ THEN REPLY #8889 /* ~No... no, don't go, Viconia. I apologize... I wasn't thinking.~ */ GOTO 191
  IF ~~ THEN REPLY #8751 /* ~No, you can stay, if you must.~ */ GOTO 189
  IF ~~ THEN REPLY #8780 /* ~All the better, Viconia. Get lost.~ */ GOTO 190
END

IF ~~ THEN BEGIN 187 // from: 185.0
  SAY #8781 /* ~Very well. I have said my piece, and I do not have to lower myself to speak to you anymore. Let my cold silence be your companion.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 188 // from: 185.1
  SAY #8885 /* ~Yes. Let us... continue on our way then, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 189 // from: 186.1
  SAY #8886 /* ~As you wish. Let my cold silence be your companion, then.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 190 // from: 186.2
  SAY #8888 /* ~You are like every other surface-dweller! Khaless nau uss mzild taga dosstan! Darkness take you!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
SetGlobal("Left","LOCALS",1)
SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
EscapeAreaMove("AR0800",1422,701,S)
~ EXIT
END

IF ~~ THEN BEGIN 191 // from: 186.0
  SAY #8890 /* ~As... as you wish. You do not need to apologize, however... I have treated you poorly... for no good reason. Let us continue on, then, with a new slate.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 192 // from:
  SAY #8853 /* ~Show me something worth loving, and I shall.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 193 // from: 61.0 194.0 195.1 196.2
  SAY #9664 /* ~Well, if it is my "chatter" that bothers you, I shall leave you in quiet then, so you may exercise what little gray matter remains within your skull.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 194 // from: 61.1
  SAY #9670 /* ~Perhaps so, but you dealt with Sarevok long ago, didn't you? What impelled you to continue your travels? No doubt the citizens of Baldur's Gate welcomed you.~ */
  IF ~~ THEN REPLY #9671 /* ~Enough chatter. I'd rather not talk about that.~ */ GOTO 193
  IF ~~ THEN REPLY #9672 /* ~I'm not ready to settle... I still have questions that must be answered.~ */ GOTO 196
  IF ~~ THEN REPLY #9673 /* ~I might have stayed, but Baldur's Gate probably wasn't right for me.~ */ GOTO 196
END

IF ~~ THEN BEGIN 195 // from: 61.2
  SAY #9691 /* ~Yes, I have noticed the type of man that you are. Intense, determined, strong... all the qualities that I have grown to like most in colnbluth exist in you.~ */
  IF ~~ THEN REPLY #9661 /* ~Does colnbluth mean outsiders? I thought you didn't like the qualities of any non-drow.~ */ GOTO 197
  IF ~~ THEN REPLY #9662 /* ~I don't know where you're going with this, but knock it off. I'm not interested.~ */ GOTO 193
END

IF ~~ THEN BEGIN 196 // from: 194.1 194.2
  SAY #9693 /* ~Yes... You have a god's restless blood, a wondrous heritage. Chaos fills your life from one moment to the next, stirred by your potency.~ */
  IF ~~ THEN REPLY #9699 /* ~It is not by choice that my life is filled with chaos.~ */ GOTO 199
  IF ~~ THEN REPLY #9700 /* ~Yes, I've grown rather fond of it. Few men have my advantages.~ */ GOTO 201
  IF ~~ THEN REPLY #9702 /* ~I don't want to talk about this, Viconia. Chatter with someone else.~ */ GOTO 193
END

IF ~~ THEN BEGIN 197 // from: 195.0
  SAY #9708 /* ~True for the most part, but I look upon you and I see great drive and determination. This is something the elven folk do not possess.~ */
  IF ~~ THEN GOTO 198
END

IF ~~ THEN BEGIN 198 // from: 197.0
  SAY #9709 /* ~Our long lives are static; we feel no urgency. Despite appearance, we become complacent. If the drow had your drive... it would be a Second Age of conquest!~ */
  IF ~~ THEN REPLY #26484 /* ~I'm so glad you approve.~ */ GOTO 202
  IF ~~ THEN REPLY #26485 /* ~That doesn't sound like any elves I know.~ */ GOTO 203
  IF ~~ THEN REPLY #26486 /* ~Your meandering is beginning to grow a bit tiresome, Viconia.~ */ GOTO 204
END

IF ~~ THEN BEGIN 199 // from: 196.0
  SAY #26489 /* ~Oh, come now... you have thrived on chaos, have you not? It has thrown challenge after challenge at you, and you have grown stronger and more powerful.~ */
  IF ~~ THEN GOTO 200
END

IF ~~ THEN BEGIN 200 // from: 199.0
  SAY #26492 /* ~Or do you claim that you would have preferred to remain a lowly student in that Candlekeep of yours? Tied to the apron strings of your Gorion forever?~ */
  IF ~~ THEN REPLY #26493 /* ~I'll not speak of Gorion... or anything else for that matter. Go away.~ */ GOTO 204
  IF ~~ THEN REPLY #26494 /* ~I was happy in Candlekeep, and I would have stayed there if I had had the chance.~ */ GOTO 205
  IF ~~ THEN REPLY #26495 /* ~No... I suppose not.~ */ GOTO 201
END

IF ~~ THEN BEGIN 201 // from: 196.1 200.2
  SAY #26490 /* ~That is what I like to hear. Such words display your virility and stir my passions. I suddenly have fond images of a half-god's strong hand stroking my dark skin...~ */
  IF ~~ THEN REPLY #26501 /* ~If you like, I could make that fantasy of yours come true...~ */ GOTO 206
  IF ~~ THEN REPLY #26502 /* ~Whatever, Viconia. Let's just get back to our traveling, shall we?~ */ GOTO 207
END

IF ~~ THEN BEGIN 202 // from: 198.0
  SAY #26506 /* ~It is unfortunate that the good traits of most colnbluth are held in pale little lives no longer than a firefly's. Here and there they flicker, then sad death.~ */
  IF ~~ THEN REPLY #26507 /* ~There you go, being a bitch again.~ */ GOTO 204
  IF ~~ THEN REPLY #26508 /* ~You could try a bit of humanity yourself, Viconia.~ */ GOTO 205
END

IF ~~ THEN BEGIN 203 // from: 198.1
  SAY #26509 /* ~I am no surface elf, despite similarity in my limber, ageless body. How about it, <CHARNAME>...? Do you see something in my own elven features that you like?~ */
  IF ~~ THEN REPLY #26510 /* ~I'm not going down this road again; forget it.~ */ GOTO 207
  IF ~~ THEN REPLY #26511 /* ~No, Viconia, I don't.~ */ GOTO 207
  IF ~~ THEN REPLY #26512 /* ~Of course I do, Viconia. You're beautiful.~ */ GOTO 208
END

IF ~~ THEN BEGIN 204 // from: 198.2 200.0 202.0
  SAY #26513 /* ~Speaking to you is like addressing the open air at times, iblith. If you wish to be moronic, then so be it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 205 // from: 200.1 202.1
  SAY #26514 /* ~Hah! Your sentiment is simple, the philosophy of a kitten. If I gazed into your ear, would I see aught but gelatinous and cowardly goo within? Laughable.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 206 // from: 201.0
  SAY #26515 /* ~Hah! A lowly jaluk? Touching me? You are but a s'lurppin wael, and I recoil from your male weakness. Watch how you address your betters in the future.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 207 // from: 201.1 203.0 203.1
  SAY #26516 /* ~You deny your fawning male urges, but I know where your god's blood flows, and I laugh at the flaccid path you force it to take. Be gone from my sight, coward.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 208 // from: 203.2
  SAY #26517 /* ~A compliment I'll accept, though it comes from a fawning coward that too often recoils from his own nature. Be gone from my sight for now, iblith.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 209 // from: 62.0 62.1 556.0 556.1 562.0 562.1
  SAY #9721 /* ~Understand, <CHARNAME>, I have not been on the surface for all that long. Sometimes I forget that things here are different from the world I once knew.~ */
  IF ~~ THEN GOTO 210
END

IF ~~ THEN BEGIN 210 // from: 209.0
  SAY #9722 /* ~I have toyed with your feelings unfairly, placing you down with the other males I have known... and you have not been like them. It was... wrong of me.~ */
  IF ~~ THEN REPLY #9723 /* ~I am sick of you running hot and cold all the time. Just leave me alone and I'll be happy!~ */ GOTO 212
  IF ~~ THEN REPLY #9724 /* ~Eating crow again, eh? I could get to like this.~ */ GOTO 213
  IF ~~ THEN REPLY #9725 /* ~I... guess it's understandable. Don't worry about it.~ */ GOTO 215
END

IF ~~ THEN BEGIN 211 // from: 62.2 556.2 562.2
  SAY #9726 /* ~I try to apologize and you treat me thus? Limp coward, you... are not worthy of my concern. I shall remain silent then. I leave you to your dismal existence.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 212 // from: 210.0
  SAY #9727 /* ~Limp coward, you... you are not worthy of my concern. I shall remain silent then. I leave you to your pathetic existence.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 213 // from: 210.1
  SAY #9728 /* ~You sting me, but I shall let it pass. I enjoy seeing anger in you... it shows promise. We drow make few apologies for the way we are, and I make no promises.~ */
  IF ~~ THEN GOTO 214
END

IF ~~ THEN BEGIN 214 // from: 213.0 216.0
  SAY #9729 /* ~But before I retch out of pure disgust, let us just continue on our way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 215 // from: 210.2
  SAY #9730 /* ~What, no hatred or righteous indignation? Such meekness is pathetic and weak, <CHARNAME>. If you showed anger, I would expect such and accept it.~ */
  IF ~~ THEN GOTO 216
END

IF ~~ THEN BEGIN 216 // from: 215.0
  SAY #9731 /* ~This... acceptance of yours is much more difficult to take. But I suppose I should be grateful for it.~ */
  IF ~~ THEN GOTO 214
END

IF ~~ THEN BEGIN 217 // from: 63.0
  SAY #9733 /* ~It was difficult, if you can imagine. I knew only a few words of Common, and as I traveled, I carefully avoided any contact with the surfacers.~ */
  IF ~~ THEN GOTO 218
END

IF ~~ THEN BEGIN 218 // from: 217.0
  SAY #9734 /* ~The land was strange, and each day I huddled under the terrible open sky, sure that I would be pulled into the vastness of it if I but closed my eyes for an instant.~ */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 219 // from: 218.0
  SAY #9735 /* ~Lolth had abandoned me, and I was alone in a strange world. Those rivvin who saw me hounded me with abandon, and I fled to the forests.~ */
  IF ~~ THEN GOTO 220
END

IF ~~ THEN BEGIN 220 // from: 219.0
  SAY #9737 /* ~There I was hunted by the darthiir... surface elves... and their honed hatred drove me further. I was sure I would perish, never to see the Underdark again.~ */
  IF ~~ THEN REPLY #9741 /* ~What happened next?~ */ GOTO 223
  IF ~~ THEN REPLY #9742 /* ~You've a flair for melodrama, Viconia. But I'm losing interest... tell it to someone else.~ */ GOTO 222
END

IF ~~ THEN BEGIN 221 // from: 63.1
  SAY #9748 /* ~Again I am brushed off by your moody silence. Set a signal fire then, to let me know when you are available for simple discourse. I wait with baited breath.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 222 // from: 63.2 220.1
  SAY #9749 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 223 // from: 220.0
  SAY #9753 /* ~A group of goln—you call them goblins—tried to seal my fate, but a human merchant came in his caravan, and his guards scattered them.~ */
  IF ~~ THEN GOTO 224
END

IF ~~ THEN BEGIN 224 // from: 223.0
  SAY #26982 /* ~From a distance, he had thought me a surface elf. Surprisingly, when he learned I was drow, he offered shelter. It was a sanctuary while I learned the human tongue.~ */
  IF ~~ THEN GOTO 225
END

IF ~~ THEN BEGIN 225 // from: 224.0
  SAY #26983 /* ~He was Calishite, I believe. They are fond of slaves. The price for my safety was the favors I bestowed... erotic arts that the drow have honed for an eon.~ */
  IF ~~ THEN GOTO 226
END

IF ~~ THEN BEGIN 226 // from: 225.0
  SAY #26984 /* ~Does it amuse you that I had to run my dark hands along his sweaty folds and tickle him artfully with my tongue, that he exerted himself wildly as I passionately bit his shoulder?~ */
  IF ~~ THEN REPLY #26986 /* ~You are one sick, twisted bitch, Viconia. Get away from me.~ */ GOTO 229
  IF ~~ THEN REPLY #26987 /* ~That's horrible... I can't believe he made you do those things.~ */ GOTO 227
  IF ~~ THEN REPLY #26988 /* ~I suppose you did what you had to do.~ */ GOTO 227
END

IF ~~ THEN BEGIN 227 // from: 226.1 226.2
  SAY #26985 /* ~Actually, I rather enjoyed it: He was quickly my pawn, and the caravan went as I wished. Alas, his heart gave out one night... The guards thought it murder and chased me away.~ */
  IF ~~ THEN GOTO 228
END

IF ~~ THEN BEGIN 228 // from: 227.0
  SAY #26989 /* ~Oh, do not look at me in such a manner. Does your manhood wilt from talk of using drow knowledge of the erotic to survive in your world? Is it so terrible?~ */
  IF ~~ THEN REPLY #26991 /* ~Not at all.~ */ GOTO 230
  IF ~~ THEN REPLY #26992 /* ~I think it's disgusting... but I suppose you had little choice.~ */ GOTO 231
  IF ~~ THEN REPLY #26993 /* ~Oh, get away from me already. I tire of your ridiculous games.~ */ GOTO 229
END

IF ~~ THEN BEGIN 229 // from: 226.0 228.2
  SAY #26990 /* ~I had heard manhood was available at a price; I am not surprised to find you copperless. Cower before my manner, if you must, <CHARNAME>... you disgust me.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 230 // from: 228.0
  SAY #26994 /* ~Good, I am pleased you have some sense... or is it that you wish to partake of the same pleasures? Is that what I see? *chuckle* Perhaps another time, jaluk...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 231 // from: 228.1
  SAY #26995 /* ~Oh, poor dear, to be assaulted by such a show of commanding erotic power. Does my drow beauty make you shrink away? You will not win my respect with cowardice, jaluk.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 232 // from: 64.2 67.3 68.2 69.3
  SAY #27150 /* ~What has made you so taciturn... or is this merely a challenge to overcome? I shall figure you out soon enough, and you shall suffer for these petty slights.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 233 // from: 67.2
  SAY #27151 /* ~A creature such as I, is it? Am I so overwhelming to your pretty sensibilities that you shrivel in my presence? So be it. I shall trouble you no longer.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 234 // from: 69.1
  SAY #27155 /* ~I would say you are a liar, but if true, I would challenge the female you name. We drow are a selfish proprietary lot, but that is a discussion for another time.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 235 // from: 70.2 70.3 72.3
  SAY #27159 /* ~I touched a sensitive spot, have I? I shall remember its location and stroke it fondly in the future. *chuckle* Let us continue our travels, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 236 // from: 72.2
  SAY #27162 /* ~Aw, have I exhausted your endurance so soon? I must test your fortitude in more physical endeavors in future, yes? *chuckle* Let us continue our travels, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 237 // from: 74.2
  SAY #27183 /* ~If you are so headstrong as to actually wish to remain insipidly silent, then you may do so on your own.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 238 // from: 75.2
  SAY #27197 /* ~Do you? And you think that such excitement will grip your senses forever? Is there no longing for peace within you, <CHARNAME>?~ */
  IF ~~ THEN REPLY #27200 /* ~I don't know where this mood of yours came from, Viconia, but stow it.~ */ GOTO 239
  IF ~~ THEN REPLY #27201 /* ~No... I enjoy the excitement of this life. Is that so hard to understand?~ */ GOTO 240
  IF ~~ THEN REPLY #27202 /* ~I suppose there is. What are you trying to say?~ */ GOTO 77
END

IF ~~ THEN BEGIN 239 // from: 77.2 238.0
  SAY #27203 /* ~It seems that your head is vacuous indeed if you cannot even engage in simple conversation. So be it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 240 // from: 238.1
  SAY #27205 /* ~I understand that you are simpleminded and shortsighted. Is this your own particular trait, or one belonging to all surface-dwellers, I wonder? So be it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 241 // from: 78.2
  SAY #27211 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 242 // from: 79.2
  SAY #27214 /* ~Isn't it? Think like that and a quiet path will cease to even be an option. Our lives will be well lived, but what bloody end is to come? It should be pondered.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 243 // from: 80.0
  SAY #27218 /* ~Perhaps, <CHARNAME>. I promise nothing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 244 // from: 80.1
  SAY #27220 /* ~Then you do not know me well, <CHARNAME>. I am unlike you all. In some ways... if not all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 245 // from: 80.2
  SAY #27222 /* ~You still cower before me, do you? Shall I have you lie at my feet someday and admit that you desired me all along? Something else for me to think upon...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 246 // from: 82.2
  SAY #27231 /* ~Certainly. If you wish to discuss nothing and have no conversation of any type... if you wish to remain an ignorant dalhar, I am only happy to oblige.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 247 // from: 82.1
  SAY #27237 /* ~True... but if that were not the case, you would consider such a thing natural, yes? I have seen the custom borne out and cannot grasp the notion properly.~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 248 // from: 87.0 87.2
  SAY #27264 /* ~You misunderstand. To hesitate would have brought displeasure from Lolth. Such is the drow way.~ */
  IF ~~ THEN REPLY #27266 /* ~That sounds like an excuse. ~ */ GOTO 249
  IF ~~ THEN REPLY #27267 /* ~So you are saying that their deaths were a result of drow culture.~ */ GOTO 88
END

IF ~~ THEN BEGIN 249 // from: 248.0
  SAY #27269 /* ~If you wish to be so superficial and limited in the scope of your understanding, that is your prerogative, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 250 // from: 88.1
  SAY #27272 /* ~Well put, <CHARNAME>. I am not so insipid as not to realize that things are different here on the surface, however.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 251 // from: 88.2
  SAY #27273 /* ~Of course. The road ahead must always be carefully navigated with all due attention.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 252 // from: 92.0
  SAY #9933 /* ~Does it fire your ambitions, <CHARNAME>? Is there a lust within you superseding mere passion, a desire to lord over others as a conqueror and superior?~ */
  IF ~~ THEN REPLY #27332 /* ~Yes, I intend to have power for myself. ~ */ GOTO 253
  IF ~~ THEN REPLY #27333 /* ~I've no interest in lording over others, Viconia.~ */ GOTO 255
  IF ~~ THEN REPLY #27334 /* ~I do not wish to discuss this with you.~ */ GOTO 255
END

IF ~~ THEN BEGIN 253 // from: 252.0
  SAY #27335 /* ~You wish to have power, do you? I... I think...~ */
  IF ~~ THEN GOTO 254
END

IF ~~ THEN BEGIN 254 // from: 253.0
  SAY #27336 /* ~...I think it is disgusting that a lowly male would desire to rise so far past his place. You are nothing like Shar or Lolth! ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 255 // from: 252.1 252.2
  SAY #27337 /* ~Ah, I see. As I thought, you are yet the reticent coward. You remind me of the lowly drow males, crawling along the ground on your belly with eyes downcast. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 256 // from: 93.0
  SAY #9941 /* ~That is true. I have indeed.~ */
  IF ~~ THEN REPLY #9942 /* ~Well, I have no need of it. Just leave me alone, will you?~ */ GOTO 258
  IF ~~ THEN REPLY #9943 /* ~*sigh* Fine. Let's just continue on.~ */ GOTO 257
END

IF ~~ THEN BEGIN 257 // from: 93.1 256.1
  SAY #9944 /* ~Thank you, <CHARNAME>. I shall attempt to be more guarded with my thoughts in the future.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 258 // from: 256.0
  SAY #9945 /* ~If that is what you wish, then fine. You shall hear no more from me.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 259 // from: 94.0
  SAY #9947 /* ~I understand what you mean by this. Many of those who dwell upon the surface seem to live without giving much thought about the gods.~ */
  IF ~~ THEN GOTO 260
END

IF ~~ THEN BEGIN 260 // from: 259.0
  SAY #9956 /* ~It is very different in the Underdark; Lolth involves herself everywhere. Like a glutton, she reserves all worship for herself and outlaws the other drow gods.~ */
  IF ~~ THEN REPLY #9964 /* ~There are other drow gods?~ */ GOTO 261
  IF ~~ THEN REPLY #9965 /* ~You speak often of the Underdark... do you miss it at all?~ */ GOTO 263
END

IF ~~ THEN BEGIN 261 // from: 94.1 260.0
  SAY #9981 /* ~Yes, gods like Ghaunadaur and Vhaeraun hold some power, but Lolth is the strongest by far and forbids even their mention.~ */
  IF ~~ THEN REPLY #9989 /* ~Why did you not turn to one of them instead of Shar?~ */ GOTO 264
END

IF ~~ THEN BEGIN 262 // from: 94.2
  SAY #10028 /* ~It sometimes seems to me that you lack the wits to engage in simple discourse. So be it then; have it your way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 263 // from: 260.1 264.0
  SAY #10029 /* ~It is difficult to describe. The Underdark is a place of great evil and danger, but it also of beauty and wonder. Would you like me to tell you of it?~ */
  IF ~~ THEN REPLY #10039 /* ~Certainly.~ */ GOTO 266
  IF ~~ THEN REPLY #10059 /* ~No, I don't think we have the time. Let's continue moving.~ */ GOTO 265
END

IF ~~ THEN BEGIN 264 // from: 261.0
  SAY #10085 /* ~Nightsinger is mistress of darkness and loss. I was born of darkness, and I have lost much: my faith, my home... Shar has returned much. I am grateful to her.~ */
  IF ~~ THEN REPLY #10087 /* ~You speak as if you miss the Underdark.~ */ GOTO 263
END

IF ~~ THEN BEGIN 265 // from: 263.1 270.2
  SAY #10088 /* ~As you wish, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 266 // from: 263.0
  SAY #10089 /* ~Deep Drow is inelegant when discussing beauty, but has seventy words for cruel. Few of my sisters prized the sights of our dark world, but I ache for them each night.~ */
  IF ~~ THEN GOTO 267
END

IF ~~ THEN BEGIN 267 // from: 266.0
  SAY #27338 /* ~The undersea of Laratrak, for example, defies words. To sail across takes two days luent to linoin... east to west... three days trezen to werneth... north to south.~ */
  IF ~~ THEN GOTO 268
END

IF ~~ THEN BEGIN 268 // from: 267.0
  SAY #27339 /* ~Massive stalactites overhead shimmer from the bloodless pallor of lichen... and as you sail, a bleak dead world flows beneath, the playground of blind fish and fallen deities.~ */
  IF ~~ THEN GOTO 269
END

IF ~~ THEN BEGIN 269 // from: 268.0
  SAY #27340 /* ~I remember also the crystal spires of Ustlat, a pinnacle of architecture. Living crystal pruned and gardened with gems and a master jeweler's care, it spoke of defiance.~ */
  IF ~~ THEN GOTO 270
END

IF ~~ THEN BEGIN 270 // from: 269.0
  SAY #27341 /* ~But these images pale before memories of the Spider Queen and the worship I began so young. Beauty is difficult to find in the blood that I let flow in her name.~ */
  IF ~~ THEN REPLY #27342 /* ~I thought you enjoyed killing when you worshipped Lolth.~ */ GOTO 271
  IF ~~ THEN REPLY #27343 /* ~That sounds terrible.~ */ GOTO 272
  IF ~~ THEN REPLY #27344 /* ~An interesting tale, but time runs short. Let us continue our travels.~ */ GOTO 265
END

IF ~~ THEN BEGIN 271 // from: 270.0
  SAY #27345 /* ~Do not be a wael... a fool. I enjoyed it well enough; I killed for sport and necessity, but I took no pleasure in sacrifice solely to satiate her endless desire.~ */
  IF ~~ THEN GOTO 272
END

IF ~~ THEN BEGIN 272 // from: 270.1 271.0
  SAY #27346 /* ~And I was but a child when I began. I was taken from my mother, brought to the temple, and attended to by the priestesses who adorned me with the black robes.~ */
  IF ~~ THEN GOTO 273
END

IF ~~ THEN BEGIN 273 // from: 272.0
  SAY #27347 /* ~They took me to the orlenggin... the sacrificial altar... where a surfacer screamed in agony, and for the pleasure of Lolth, I was given a spider dagger to end his life.~ */
  IF ~~ THEN GOTO 274
END

IF ~~ THEN BEGIN 274 // from: 273.0
  SAY #27348 /* ~This human was but a kul'gobuss to me, but it felt wrong. He was bare and chained... helpless. His tears ran freely as he begged for mercy in his unfamiliar tongue.~ */
  IF ~~ THEN GOTO 278
END

IF ~~ THEN BEGIN 275 // from: 278.0
  SAY #27349 /* ~He screamed as the blade entered, and spat blood when I punctured his lungs. To the delight of the matron mothers, I pulled his heart out still beating.~ */
  IF ~~ THEN REPLY #27350 /* ~There were... many sacrifices, weren't there?~ */ GOTO 276
  IF ~~ THEN REPLY #27351 /* ~That sounds disgusting and evil. I can't believe you took part in such rituals.~ */ GOTO 276
  IF ~~ THEN REPLY #27352 /* ~I can see why such ugliness might color your memories of the Underdark.~ */ GOTO 276
END

IF ~~ THEN BEGIN 276 // from: 275.0 275.1 275.2
  SAY #27353 /* ~I sacrificed many, drow and surfacer both. The ichor flowed freely to fill Lolth's insatiable rage... The caverns are red in my mind, their beauty a bloodied and callous joke.~ */
  IF ~~ THEN GOTO 277
END

IF ~~ THEN BEGIN 277 // from: 276.0
  SAY #27354 /* ~It is the drow way. But that is... behind me now. Let us continue our travels, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 278 // from: 274.0
  SAY #25543 /* ~But the matron mothers were there to judge; obedience was required, hesitation was death. It must be done and in a manner that would please Lolth: cold, clean, and final.~ */
  IF ~~ THEN GOTO 275
END

IF ~~ THEN BEGIN 279 // from: 95.0 566.0
  SAY #10113 /* ~I had worshipped the Spider Queen for an age and a half, longer than you have been alive, but there came a time when my faith in Lolth was no more.~ */
  IF ~~ THEN GOTO 280
END

IF ~~ THEN BEGIN 280 // from: 279.0
  SAY #10114 /* ~I lapsed when a child... a baby... was to die: It would not have made Lolth stronger or more influential or made her a greater deity. I lost my will that day.~ */
  IF ~~ THEN GOTO 281
END

IF ~~ THEN BEGIN 281 // from: 280.0
  SAY #10115 /* ~One of the lesser priestesses noticed my hesitation, and she took the babe's life herself, eager to usurp my place in Lolth's favor.~ */
  IF ~~ THEN REPLY #10132 /* ~That's a terrible story, Viconia. What happened then?~ */ GOTO 284
  IF ~~ THEN REPLY #10139 /* ~You are not responsible for everything the drow do, Viconia. ~ */ GOTO 283
  IF ~~ THEN REPLY #10142 /* ~It's good to see even your kind of evil has a limit.~ */ GOTO 283
END

IF ~~ THEN BEGIN 282 // from: 95.1 566.1
  SAY #10163 /* ~I see another of your foul and silent moods has swept over you. So be it, I shall not chatter away to one who cares not enough to even listen.~ */
  IF ~~ THEN DO ~SetGlobal("LoveTalk","LOCALS",35)
~ EXIT
END

IF ~~ THEN BEGIN 283 // from: 281.1 281.2
  SAY #10165 /* ~Sacrifices are not the only things that die, <CHARNAME>. There are nightmares from time to time. And they come from my dark places.~ */
  IF ~~ THEN GOTO 284
END

IF ~~ THEN BEGIN 284 // from: 281.0 283.0
  SAY #10166 /* ~My House had fallen into disfavor with the Dark Queen as a result of my actions, and the word spread throughout the city. ~ */
  IF ~~ THEN GOTO 346
END

IF ~~ THEN BEGIN 285 // from: 346.0
  SAY #10167 /* ~As is custom among the drow, the weak become the prey of the faithful. A lesser House jumped at the opportunity and began a war with ours.~ */
  IF ~~ THEN GOTO 286
END

IF ~~ THEN BEGIN 286 // from: 285.0
  SAY #10168 /* ~Lolth was pleased at the House's aggression... and ours had to fight twice as hard to survive and regain Lolth's favor. ~ */
  IF ~~ THEN GOTO 347
END

IF ~~ THEN BEGIN 287 // from: 347.0
  SAY #10169 /* ~But I refused. I was disgusted with my queen, so I cursed my mother and endangered my House. In my naivete, I thought that I would survive after my actions.~ */
  IF ~~ THEN REPLY #10170 /* ~But... you obviously did survive. What happened next?~ */ GOTO 288
  IF ~~ THEN REPLY #10251 /* ~You betrayed your family and your god? Perhaps you deserved whatever you got.~ */ GOTO 289
  IF ~~ THEN REPLY #10252 /* ~A pretty story, Viconia. Come, let us continue our travels.~ */ GOTO 290
END

IF ~~ THEN BEGIN 288 // from: 287.0
  SAY #10256 /* ~I... no. The memory of the events fills my heart with bile, <CHARNAME>. I cannot continue. Another time, perhaps.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 289 // from: 287.1
  SAY #10257 /* ~That is your considered opinion, is it? You would prefer I lance the heart of a helpless child? You are more of a dolt than I thought, perhaps.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 290 // from: 287.2
  SAY #27355 /* ~My heart is filled with bile at these memories, at any rate. Yes... yes, do let us move on.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 291 // from: 96.0
  SAY #10277 /* ~It is always another time with you. I've no need to unburden myself, so you may proceed to spend your time listening to the wind blow through the leaves.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 292 // from: 96.1
  SAY #10278 /* ~Let me see... I had told you of my mother, correct? She was desperate to restore Lolth's goodwill to the House DeVir, and I was proving uncooperative.~ */
  IF ~~ THEN GOTO 293
END

IF ~~ THEN BEGIN 293 // from: 292.0
  SAY #10279 /* ~My mother did the only thing she thought she could do, of course. She commanded that I be offered as a sacrifice to appease the Spider Queen. ~ */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 294 // from: 293.0
  SAY #10280 /* ~I was surrounded by male soldiers who attempted to cart me off to the temple. I hated my mother, but I knew that she did the right thing.~ */
  IF ~~ THEN GOTO 295
END

IF ~~ THEN BEGIN 295 // from: 294.0
  SAY #10281 /* ~I knew that my queen would indeed be pleased by one of her daughters being offered to her. I fought grandly, killing many of the males... but it was futile.~ */
  IF ~~ THEN GOTO 296
END

IF ~~ THEN BEGIN 296 // from: 295.0
  SAY #10282 /* ~I was overwhelmed, dragged to the temple, and splayed across the altar in preparation for the priestesses to take my life. I was frightened... terrified, in fact.~ */
  IF ~~ THEN GOTO 297
END

IF ~~ THEN BEGIN 297 // from: 296.0
  SAY #10283 /* ~I would have died, in fact, were it not for... if it were not for my brother. My poor, foolish brother. Valas...~ */
  IF ~~ THEN REPLY #10284 /* ~Is that a tear I see running down your cheek? Shedding a tear for a mere male?~ */ GOTO 298
  IF ~~ THEN REPLY #10327 /* ~Your... brother saved you? I take it you were close?~ */ GOTO 299
END

IF ~~ THEN BEGIN 298 // from: 297.0
  SAY #27356 /* ~He... he was no mere male! Is it so difficult for you to believe that I might have cared for another once?!~ */
  IF ~~ THEN REPLY #27358 /* ~Give me a break, Viconia. You care for no one.~ */ GOTO 300
  IF ~~ THEN REPLY #27359 /* ~It surprises me, that is all. It seems contrary to what you have said about the drow before.~ */ GOTO 301
END

IF ~~ THEN BEGIN 299 // from: 297.1
  SAY #27357 /* ~Yes. Yes, he saved me. I... I am sorry, <CHARNAME>, I do not wish to continue discussing Valas. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 300 // from: 298.0
  SAY #27360 /* ~They are the last tears of mine you shall ever see, you heartless bastard! Oloth plynn dos!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 301 // from: 298.1
  SAY #27361 /* ~Our... our relationship was unusual, yes...~ */
  IF ~~ THEN GOTO 302
END

IF ~~ THEN BEGIN 302 // from: 301.0
  SAY #27362 /* ~...I... I am sorry, <CHARNAME>. I do not wish to discuss Valas any further. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 303 // from: 97.0 305.0
  SAY #10424 /* ~Moody bastard. As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 304 // from: 97.1
  SAY #10425 /* ~Yes... yes, I suppose your experience has not been typical for a surface-dweller or their parents and siblings, but you have had something similar, it seems.~ */
  IF ~~ THEN GOTO 305
END

IF ~~ THEN BEGIN 305 // from: 97.2 304.0
  SAY #10426 /* ~I cannot understand the relationships... the closeness that the families of the surface retain with each other. In the Underdark, things are very different.~ */
  IF ~~ THEN REPLY #10427 /* ~So you've said before, and I've no desire to hear more of it.~ */ GOTO 303
  IF ~~ THEN REPLY #10431 /* ~What was your family like, then?~ */ GOTO 427
END

IF ~~ THEN BEGIN 306 // from: 427.0
  SAY #10432 /* ~Children are raised by the priestesses or the matrons of the House... there is no affection or loyalty. All exist to serve Lolth.~ */
  IF ~~ THEN GOTO 428
END

IF ~~ THEN BEGIN 307 // from: 428.0
  SAY #10433 /* ~I had fourteen sisters, and each one was more of a danger and a rival than the next. Most of them perished young... many by my own hand.~ */
  IF ~~ THEN GOTO 429
END

IF ~~ THEN BEGIN 308 // from: 429.0
  SAY #10434 /* ~Indeed, drow males are educated in all forms of erotic pleasure. They exist to please women, and live or die at their whim.~ */
  IF ~~ THEN GOTO 309
END

IF ~~ THEN BEGIN 309 // from: 308.0
  SAY #27363 /* ~There are normally no... "brothers," although some males are favored more than others. Most simply exist to serve Queen and House, but this is... not always the case.~ */
  IF ~~ THEN REPLY #27364 /* ~The whole arrangement sounds horrible and devoid of caring. How the drow survive is beyond me.~ */ GOTO 430
  IF ~~ THEN REPLY #27365 /* ~Is there nothing to be found amongst the drow, then, but cruelty and evil?~ */ GOTO 430
  IF ~~ THEN REPLY #27366 /* ~You mentioned your brother before... he was a special case?~ */ GOTO 311
END

IF ~~ THEN BEGIN 310 // from: 430.0
  SAY #27462 /* ~That was her rule. As with every rule, there are exceptions.~ */
  IF ~~ THEN GOTO 311
END

IF ~~ THEN BEGIN 311 // from: 309.2 310.0
  SAY #27463 /* ~My brother, Valas, was an exception to the standard drow male. He was my childhood friend... and perhaps my only friend, after all is said.~ */
  IF ~~ THEN GOTO 312
END

IF ~~ THEN BEGIN 312 // from: 311.0
  SAY #27464 /* ~As a boy, he would set cantrips about the royal hall, giggling hysterically when a hapless Handmaiden would stumble on a colossal sulfur-stink glamor.~ */
  IF ~~ THEN GOTO 431
END

IF ~~ THEN BEGIN 313 // from: 431.0
  SAY #27465 /* ~He... watched over me and protected me, and I ensured that the worst of the abuses that befell males did not strike him.~ */
  IF ~~ THEN GOTO 314
END

IF ~~ THEN BEGIN 314 // from: 313.0
  SAY #27466 /* ~In the end... he saved my life. He... prevented my sacrifice and killed our mother, giving me the opportunity to flee. ~ */
  IF ~~ THEN REPLY #27467 /* ~What happened to him, then?~ */ GOTO 315
  IF ~~ THEN REPLY #27468 /* ~A pretty story, Viconia, but we really should continue our travels.~ */ GOTO 316
  IF ~~ THEN REPLY #27469 /* ~It figures that you manipulated men into doing your bidding even then.~ */ GOTO 317
END

IF ~~ THEN BEGIN 315 // from: 314.0
  SAY #27470 /* ~He... no longer exists. <CHARNAME>... I am cold and tired and no longer in the mood to speak. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 316 // from: 314.1
  SAY #27471 /* ~As you wish, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 317 // from: 314.2
  SAY #27472 /* ~I did not manipulate him, <CHARNAME>. We did not have a "sibling bond" or even love, but we amused and respected each other. I did not think of him as solely a male.~ */
  IF ~~ THEN GOTO 432
END

IF ~~ THEN BEGIN 318 // from: 432.0
  SAY #27474 /* ~*sigh* Let us... just walk for a while in silence, <CHARNAME>. I am no longer in the mood to talk.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 319 // from: 98.1 320.0
  SAY #10442 /* ~I had begun to question Lolth's appetite for power and absolute devotion with the child, but I did not cast her out of my heart fully until Valas saved my life.~ */
  IF ~~ THEN REPLY #10444 /* ~Why would your brother's saving you do that?~ */ GOTO 322
  IF ~~ THEN REPLY #10445 /* ~Sometimes I wonder why you insist on telling me all these things.~ */ GOTO 326
  IF ~~ THEN REPLY #10446 /* ~Yes, Viconia, that's very interesting. Can we just continue on now?~ */ GOTO 327
END

IF ~~ THEN BEGIN 320 // from: 98.0
  SAY #10443 /* ~I am not "babbling." If I began suddenly, it is because I have been pondering this matter silently for some time. I am simply trying to explain something to you.~ */
  IF ~~ THEN GOTO 319
END

IF ~~ THEN BEGIN 321 // from: 98.2
  SAY #10447 /* ~Nonsense? I reveal the key to my heart and faith, and this is nonsense to you? You are a slug, <CHARNAME>; I was a fool to have opened my mouth in the first place.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 322 // from: 319.0 326.0
  SAY #10448 /* ~Valas used his magic to free me... and when my mother became enraged and tried to stop him from ruining the House, he killed her. ~ */
  IF ~~ THEN GOTO 348
END

IF ~~ THEN BEGIN 323 // from: 348.0
  SAY #10449 /* ~She transformed him into a drider, a half-drow half-spider creature of pure malice and base instinct. Valas was wiped away, replaced by this... monstrous thing.~ */
  IF ~~ THEN GOTO 324
END

IF ~~ THEN BEGIN 324 // from: 323.0
  SAY #10450 /* ~I cursed Lolth's name for what she had done to him. I renounced the Dark Queen with every fiber of my being... and she was not pleased.~ */
  IF ~~ THEN GOTO 349
END

IF ~~ THEN BEGIN 325 // from: 349.0
  SAY #10451 /* ~I was forced to flee the Underdark, making my way quickly to the surface before the other drow could stop me, cursing and crying the entire way.~ */
  IF ~~ THEN REPLY #10452 /* ~Without your power, that must have been a difficult journey.~ */ GOTO 328
  IF ~~ THEN REPLY #10453 /* ~It sounds like you got what you deserved.~ */ GOTO 329
  IF ~~ THEN REPLY #10456 /* ~If Lolth was able to do that to your brother, I'm surprised she didn't do worse to you.~ */ GOTO 331
END

IF ~~ THEN BEGIN 326 // from: 319.1
  SAY #10457 /* ~I tell you these things because I wish to, <CHARNAME>. Do not overexcite yourself on their account. Now... where was I? Ah, yes... Valas.~ */
  IF ~~ THEN GOTO 322
END

IF ~~ THEN BEGIN 327 // from: 319.2
  SAY #22597 /* ~*sigh* Sometimes, attempting to speak to you is about as productive as whipping a malnourished and diseased dog... and almost as interesting.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 328 // from: 325.0
  SAY #22703 /* ~Yes. Yes, it was. Never have I been more terrified, until I found the grace of the Nightsinger. Come, <CHARNAME>... the road beckons.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 329 // from: 325.1
  SAY #22704 /* ~You think so? Did Valas get what he deserved? Would you rather have seen me flayed upon the sacrificial altar? ~ */
  IF ~~ THEN GOTO 330
END

IF ~~ THEN BEGIN 330 // from: 329.0
  SAY #27495 /* ~Sometimes your self-righteous sense of judgment makes me ill to my stomach, <CHARNAME>. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 331 // from: 325.2
  SAY #27496 /* ~Yes... so am I. But... that does not mean she will never do so. *sigh* Come, <CHARNAME>... the road beckons.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 332 // from: 99.0 333.1 334.0
  SAY #10461 /* ~I have been... thinking of Lolth. She is cruel, not known for forgiveness, and always takes revenge... collecting the lapsed and fallen. I know she will come for me.~ */
  IF ~~ THEN REPLY #24990 /* ~What makes you think that? Why would she be so interested in you personally?~ */ GOTO 433
  IF ~~ THEN REPLY #25337 /* ~Don't worry... I'll be here to protect you.~ */ GOTO 341
  IF ~~ THEN REPLY #27497 /* ~We'll deal with that when it happens.~ */ GOTO 341
END

IF ~~ THEN BEGIN 333 // from: 99.1
  SAY #10462 /* ~Please, <CHARNAME>... do not make me beg. I implore you to stay with me but a few moments so that I may put myself at ease...~ */
  IF ~~ THEN REPLY #10463 /* ~Actually, I would rather enjoy seeing you beg, Viconia.~ */ GOTO 334
  IF ~~ THEN REPLY #10464 /* ~Very well. A few moments. Hold, now... you are shaking visibly! What is the matter?~ */ GOTO 332
END

IF ~~ THEN BEGIN 334 // from: 333.0
  SAY #27498 /* ~Hmph. I'll not give you the pleasure. If you will not offer me any comfort, then be on your way, <CHARNAME>. I will stay here by myself if need be.~ */
  IF ~~ THEN REPLY #27499 /* ~All right, fine, I'll stay for a moment. By the gods, Viconia... you're shaking! What is the matter?~ */ GOTO 332
  IF ~~ THEN REPLY #27500 /* ~Stay by yourself, then, for all I care.~ */ GOTO 335
END

IF ~~ THEN BEGIN 335 // from: 334.1 342.0 343.0 345.0
  SAY #27501 /* ~Then begone, rath'arg... and leave me alone to my misery.~ */
  IF ~~ THEN DO ~RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 336 // from: 433.0
  SAY #27502 /* ~She will answer any summons simply to make a vainglorious entrance and impress the gathered. I have seen her power, what she does to those who fall from grace.~ */
  IF ~~ THEN GOTO 434
END

IF ~~ THEN BEGIN 337 // from:
  SAY #27503 /* ~**REMOVED**~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 338 // from: 434.0
  SAY #27504 /* ~I... I dream of Valas sometimes, and I try to speak to him in my dreams. But he is only a monster now, and I scream when his horrid spider legs caress me...~ */
  IF ~~ THEN GOTO 339
END

IF ~~ THEN BEGIN 339 // from: 338.0
  SAY #27505 /* ~I think... what can Lolth do to me if she has done this to Valas? What worse torments await me when she finally decides to come?!~ */
  IF ~~ THEN GOTO 340
END

IF ~~ THEN BEGIN 340 // from: 339.0
  SAY #27506 /* ~<CHARNAME>, I am frightened to my very core! Do not leave me alone! Stay with me this night. I... I need to feel your flesh next to mine, to embrace your strength...~ */
  IF ~~ THEN REPLY #27512 /* ~I can think of nothing less appealing.~ */ GOTO 342
  IF ~~ THEN REPLY #27516 /* ~I am not interested in laying with you, Viconia.~ */ GOTO 435
  IF ~~ THEN REPLY #27517 /* ~All right... I will stay with you, if that is what you wish.~ */ GOTO 344
END

IF ~~ THEN BEGIN 341 // from: 332.1 332.2
  SAY #27507 /* ~It will mean... it will mean nothing. Lolth's reach is far... and I fear there is no escaping it...~ */
  IF ~~ THEN REPLY #27508 /* ~What makes you say that?~ */ GOTO 433
END

IF ~~ THEN BEGIN 342 // from: 340.0
  SAY #27518 /* ~Let me partake of you, <CHARNAME>, drink of your courage this night. See what a drow female may offer: I shall inflame your passions, your senses... Stay with me.~ */
  IF ~~ THEN REPLY #27522 /* ~I came here to comfort you, not to spend the night. I shall sleep by myself!~ */ GOTO 335
  IF ~~ THEN REPLY #27529 /* ~Viconia... not like this. Not because you are desperate... it isn't right.~ */ GOTO 436
  IF ~~ THEN REPLY #27524 /* ~How could I refuse your wish?~ */ GOTO 344
END

IF ~~ THEN BEGIN 343 // from: 435.0
  SAY #27525 /* ~Do not deny me this, <CHARNAME>... I offer to you all the pleasures that a drow woman may bestow if you but hold me this night.~ */
  IF ~~ THEN REPLY #27275 /* ~I told you I was not interested, Viconia, and I meant it.~ */ GOTO 335
  IF ~~ THEN REPLY #27526 /* ~I... do not doubt your ability, Viconia. And you are beautiful. But not like this, not in this manner...~ */ GOTO 436
  IF ~~ THEN REPLY #27527 /* ~Very well, Viconia... I shall stay with you this night if that is what you wish.~ */ GOTO 344
END

IF ~~ THEN BEGIN 344 // from: 340.2 342.2 343.2 345.1
  SAY #27530 /* ~I do. Come to my arms out of view of prying eyes... place your hand against my darkly trembling heart, and I will show you the boundaries of passion as only I can...~ */
  IF ~~ THEN DO ~SetGlobal("SleptViconia","GLOBAL",1)
SetGlobal("LoveTalk","LOCALS",41)
StartCutSceneMode()
StartCutScene("Cut34a")
~ EXIT
END

IF ~~ THEN BEGIN 345 // from: 436.0
  SAY #27531 /* ~Do not deny me, <CHARNAME>... and do not deny yourself.~ */
  IF ~~ THEN REPLY #27532 /* ~No, Viconia, even though I might wish to, I cannot.~ */ GOTO 335
  IF ~~ THEN REPLY #27533 /* ~Very well, Viconia. If you wish it to be, then I shall stay.~ */ GOTO 344
END

IF ~~ THEN BEGIN 346 // from: 284.0
  SAY #27534 /* ~My mother scrambled to make sacrifices of wealth and servants to appease Lolth, but the goddess would have none of it.~ */
  IF ~~ THEN GOTO 285
END

IF ~~ THEN BEGIN 347 // from: 286.0
  SAY #27537 /* ~My mother wished me to recant, to prostrate myself before the Spider Queen and beg forgiveness. She was desperate that I do so, in fact.~ */
  IF ~~ THEN GOTO 287
END

IF ~~ THEN BEGIN 348 // from: 322.0
  SAY #27543 /* ~It was the ultimate act of defiance for a drow male, and Lolth did what she does to all males who defy her.~ */
  IF ~~ THEN GOTO 323
END

IF ~~ THEN BEGIN 349 // from: 324.0
  SAY #27544 /* ~She abandoned me, left me completely without power. I had no brother, no power, and House DeVir was, as far as I knew, falling.~ */
  IF ~~ THEN GOTO 325
END

IF ~~ THEN BEGIN 350 // from: 100.0
  SAY #10495 /* ~I am merely disappointed. Your performance pales in comparison to a drow male. My skin simply crawls with the thought that I allowed your rough hands to touch me!~ */
  IF ~~ THEN REPLY #10496 /* ~Well, you seemed to enjoy yourself well enough last night.~ */ GOTO 353
  IF ~~ THEN REPLY #10497 /* ~I don't understand you. Last night you were practically begging for me to hold you. Now you act like I forced myself upon you!~ */ GOTO 354
  IF ~~ THEN REPLY #10498 /* ~If you want to be a bitch, Viconia, do it somewhere else.~ */ GOTO 355
END

IF ~~ THEN BEGIN 351 // from: 100.1
  SAY #10499 /* ~It was not. I have seen limp and blind fish with more virility than you. I would have preferred the crude pawings of a goblin than suffered your rough hands!~ */
  IF ~~ THEN REPLY #10500 /* ~Well, you seemed to enjoy yourself last night.~ */ GOTO 353
  IF ~~ THEN REPLY #10501 /* ~I don't understand you. Last night you were practically begging for me to hold you. Now you act like I forced myself upon you!~ */ GOTO 354
  IF ~~ THEN REPLY #10502 /* ~If you want to be a bitch, Viconia, do it somewhere else.~ */ GOTO 355
END

IF ~~ THEN BEGIN 352 // from: 100.2
  SAY #10503 /* ~Ah yes, smile and gloat that you have conquered me while you can; my skin crawls at the mere memory of your rough hands having their way with me!~ */
  IF ~~ THEN REPLY #10505 /* ~Well, you seemed to enjoy yourself last night.~ */ GOTO 353
  IF ~~ THEN REPLY #10507 /* ~I don't understand you. Last night you were practically begging for me to hold you. Now you act like I forced myself upon you!~ */ GOTO 354
  IF ~~ THEN REPLY #10508 /* ~If you want to be a bitch, Viconia, do it somewhere else.~ */ GOTO 355
END

IF ~~ THEN BEGIN 353 // from: 350.0 351.0 352.0
  SAY #10510 /* ~Artifice, fool! An effort to push you more quickly that you might pull your putrid and sweaty form away from my presence! The very sight of you disgusts me!~ */
  IF ~~ THEN REPLY #10511 /* ~If this is how you're going to act, then just leave me alone, all right?~ */ GOTO 355
  IF ~~ THEN REPLY #25340 /* ~You're no prize either, you selfish bitch! I can't believe I let you talk me into this!~ */ GOTO 356
  IF ~~ THEN REPLY #25343 /* ~I don't believe you, Viconia. You opened up to me... and now you snap shut again. Why?~ */ GOTO 357
END

IF ~~ THEN BEGIN 354 // from: 350.1 351.1 352.1
  SAY #25356 /* ~Do not deny your salivating male desires, fool. I found the thought of your touch pleasing, but now I know better... you are nothing more than a boy in man's clothing!~ */
  IF ~~ THEN REPLY #25366 /* ~If this is how you're going to act, then just leave me alone, all right?~ */ GOTO 355
  IF ~~ THEN REPLY #25367 /* ~You're no prize either, you selfish bitch! I can't believe I let you talk me into this!~ */ GOTO 356
  IF ~~ THEN REPLY #27939 /* ~I don't believe you, Viconia. You opened up to me... and now you snap shut again. Why?~ */ GOTO 357
END

IF ~~ THEN BEGIN 355 // from: 350.2 351.2 352.2 353.0 354.0
  SAY #27940 /* ~Yes, excellent! I will do just that, <CHARNAME>! I will shout my curses to the trees and skies and scrub myself thoroughly until I am cleansed of your nauseating stain!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 356 // from: 353.1 354.1
  SAY #27941 /* ~Concern yourself with it no longer, then! I shall go and scrub your foul stain from my skin and attempt to suppress my gorge should you approach me again!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 357 // from: 353.2 354.2
  SAY #27942 /* ~Do not attempt to render judgment on my mind, imbecile! Just... leave me be! Let me scour the stain of your touch from me... and be done with it!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 358 // from: 101.0
  SAY #10518 /* ~Grow up, you stupid fool! Your reluctance to share my bed only shows lack of virility or courage! I am glad you did not stay; the very thought makes my flesh crawl!~ */
  IF ~~ THEN REPLY #10521 /* ~It does about the same for me, drow. Why don't we just avoid this situation in the future, all right?~ */ GOTO 361
  IF ~~ THEN REPLY #10522 /* ~If this is how you're going to act, all of a sudden, just leave me be.~ */ GOTO 360
  IF ~~ THEN REPLY #10523 /* ~I don't believe you, Viconia. You opened up to me... and now you're snapping shut again. Why?~ */ GOTO 362
END

IF ~~ THEN BEGIN 359 // from: 101.1
  SAY #10524 /* ~Is that so? Let us just avoid each other in the future, then, so that both of us may make an attempt to keep our bile down. Would that be satisfactory to you, jaluk?~ */
  IF ~~ THEN REPLY #10525 /* ~Fine by me.~ */ GOTO 361
  IF ~~ THEN REPLY #10526 /* ~No, it isn't! I don't believe you, Viconia. You opened up to me... and now you're snapping shut again. Why?~ */ GOTO 362
END

IF ~~ THEN BEGIN 360 // from: 101.2 358.1
  SAY #10527 /* ~Yes, I shall leave you be, <CHARNAME>! I shall stay far away from your putrid stench and even farther from your unwelcome appearance! Stay equally distant from me, iblith!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 361 // from: 358.0 359.0 363.2 364.0 365.0
  SAY #27945 /* ~As you wish! You shall hear no more from me! Oloth plynn dos!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 362 // from: 358.2 359.1
  SAY #27946 /* ~Bah! Do not attempt to look into my mind and render judgment, imbecile! You haven't the strength or the knowledge! Just... leave me be! ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 363 // from: 102.0
  SAY #10529 /* ~You have no impetus to carve an empire, and you are certainly no Lord of Murder. I have decided you are weak and cowardly, not fit for the godsblood flowing within you.~ */
  IF ~~ THEN REPLY #10530 /* ~My destiny is my own, Viconia. I'll not discuss it with you.~ */ GOTO 364
  IF ~~ THEN REPLY #10531 /* ~What brings this on?~ */ GOTO 365
  IF ~~ THEN REPLY #10532 /* ~If you're going to spout filth every time you open your mouth, just keep it shut. I tire of you.~ */ GOTO 361
END

IF ~~ THEN BEGIN 364 // from: 363.0
  SAY #10533 /* ~Yes... that is the <CHARNAME> I now expect. Brush me off, refuse to meet a challenge; you are unworthy... like a worm, you meet your destiny on your belly.~ */
  IF ~~ THEN REPLY #10534 /* ~Enough! The next time I want to hear from you, drow, I shall ask for your opinion!~ */ GOTO 361
  IF ~~ THEN REPLY #10535 /* ~Why are you saying all this, Viconia?~ */ GOTO 365
END

IF ~~ THEN BEGIN 365 // from: 363.1 364.1
  SAY #27948 /* ~You nauseate me, <CHARNAME>... is that not reason enough? I look upon you and I see something that I would rather squish under my boot!~ */
  IF ~~ THEN REPLY #27949 /* ~If that's your opinion, then let's not talk at all anymore, all right?~ */ GOTO 361
  IF ~~ THEN REPLY #27950 /* ~Again you snap shut on me. Is it so hard to deal with someone as a confidante and equal, Viconia?~ */ GOTO 366
END

IF ~~ THEN BEGIN 366 // from: 365.1
  SAY #27951 /* ~Arrgh! How irritating you are when you presume so! Get away from my sight! Away!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 367 // from: 103.0 368.3
  SAY #10541 /* ~I... never mind, <CHARNAME>. Leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 368 // from: 103.1
  SAY #10542 /* ~I have no desire to leave, <CHARNAME>. I simply do not wish to have your leering eyes upon me. Nor do I wish to take in your foul visage any more than I must.~ */
  IF ~~ THEN REPLY #10546 /* ~I've had enough of this. Leave, will you?~ */ GOTO 369
  IF ~~ THEN REPLY #10547 /* ~Fine. Stay if you must, but if you have nothing decent to say, remain quiet.~ */ GOTO 370
  IF ~~ THEN REPLY #10548 /* ~Stay if you must, then... but do not speak to me anymore. I am through with your twisted games.~ */ GOTO 371
  IF ~~ THEN REPLY #10549 /* ~Stay, then. But I want to know where this resentment is coming from. Why are you saying these things?~ */ GOTO 367
END

IF ~~ THEN BEGIN 369 // from: 368.0
  SAY #10551 /* ~Nothing would please me more. Aluve', mrann d'ssinss... oloth plynn dos!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 370 // from: 368.1
  SAY #10552 /* ~You are a stupid fool to order me about. I shall remain quiet, then... and as far away from you as possible.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 371 // from: 368.2
  SAY #10553 /* ~A'dos quarth! At your command! You shall hear nothing more from these lips, you flaccid jaluk!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 372 // from: 104.0
  SAY #10582 /* ~That is too bad. I refuse to allow you to push me aside, regardless of your sullen mood or overbearing demeanor. You will listen to me, <CHARNAME>.~ */
  IF ~~ THEN GOTO 373
END

IF ~~ THEN BEGIN 373 // from: 104.1 372.0
  SAY #10583 /* ~You wish to know of me? You wish to learn what I am like? I shall tell you the truth of it, then.~ */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 374 // from: 373.0
  SAY #10584 /* ~I have lied to you, <CHARNAME>, lies upon lies. My tale of the farmer in Beregost? A lie. I laid with him many times, seducing him to get the things I needed.~ */
  IF ~~ THEN GOTO 375
END

IF ~~ THEN BEGIN 375 // from: 374.0
  SAY #10585 /* ~It was his wife and townsfolk that drove me out. Like a succubus, I have whored my way to Amn, taking what favors I could gather through sweat and passion.~ */
  IF ~~ THEN GOTO 376
END

IF ~~ THEN BEGIN 376 // from: 375.0
  SAY #25381 /* ~I earned passage with tongue and moans, <CHARNAME>, with more males than you can count. And you are nothing compared to them. Any of them.~ */
  IF ~~ THEN GOTO 377
END

IF ~~ THEN BEGIN 377 // from: 376.0
  SAY #27952 /* ~So, then. What do you think of that, <CHARNAME>? What do you think of me now?~ */
  IF ~~ THEN REPLY #27953 /* ~I think you are a foul and perverse creature, Viconia. Do not speak to me again.~ */ GOTO 378
  IF ~~ THEN REPLY #27954 /* ~I think you want this relationship of ours, such as it is, to be over with. So be it.~ */ GOTO 378
  IF ~~ THEN REPLY #27955 /* ~These things do not matter to me, Viconia. Why did you not tell me of them before?~ */ GOTO 379
  IF ~~ THEN REPLY #27956 /* ~I think you are lying. Why are you trying to push me away?~ */ GOTO 379
END

IF ~~ THEN BEGIN 378 // from: 377.0 377.1
  SAY #27957 /* ~So much the better. It lightens my heart to know you were as cowardly as I expected.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 379 // from: 377.2 377.3
  SAY #27958 /* ~I am telling you that I have had rivvin by the dozens, that I allowed their saliva to cover me, allowed them to use me for their pleasures! And I enjoyed it!~ */
  IF ~~ THEN GOTO 380
END

IF ~~ THEN BEGIN 380 // from: 379.0
  SAY #27959 /* ~I am a creature of dark lusts, you fool! Why are you not disgusted by this?! Turn away from me, spit on me and curse my name, I command you!~ */
  IF ~~ THEN REPLY #27960 /* ~Very well. If you want this relationship, such as it is, to be over with, so be it!~ */ GOTO 381
  IF ~~ THEN REPLY #27961 /* ~No! I will not allow you to push me away, Viconia!~ */ GOTO 382
  IF ~~ THEN REPLY #27962 /* ~I am not those other men. I have seen the true you that lies within, and this is not it. You do not need to do this!~ */ GOTO 382
END

IF ~~ THEN BEGIN 381 // from: 380.0
  SAY #27963 /* ~Finally, you show some sense! I am drow, foolish jaluk... never forget that! Jal khaless zhah waela!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 382 // from: 380.1 380.2
  SAY #27964 /* ~Bastard! Stubborn bastard! Jal khaless zhah waela! Why must I trust you?! WHY?! In trust lies death!~ */
  IF ~~ THEN GOTO 383
END

IF ~~ THEN BEGIN 383 // from: 382.0
  SAY #27965 /* ~Leave me alone! I will not be dominated! Stay away!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 384 // from: 105.1
  SAY #10590 /* ~I... I understand, <CHARNAME>. I shall simply apologize for my behavior, then, and leave you alone from now on.~ */
  IF ~~ THEN REPLY #10591 /* ~I think that's for the best for all concerned.~ */ GOTO 390
  IF ~~ THEN REPLY #10593 /* ~Wait... maybe I've been hasty. Tell me what you mean by "defeated"... I don't understand.~ */ GOTO 385
END

IF ~~ THEN BEGIN 385 // from: 105.0 384.1
  SAY #10594 /* ~Yes, defeated me. I do not know what it is about you, <CHARNAME>, but I opened up to you... I let you inside with honesty and candor. I am not used to such.~ */
  IF ~~ THEN GOTO 386
END

IF ~~ THEN BEGIN 386 // from: 385.0
  SAY #10595 /* ~Trust is death. I have been betrayed again and again, and yet I began to trust in you. I... I could not allow it to happen. I was confused; I tried to drive you away.~ */
  IF ~~ THEN GOTO 387
END

IF ~~ THEN BEGIN 387 // from: 386.0
  SAY #10596 /* ~Those... things... I said when we last spoke? Lies. I told you the truth of things the first time. You saw through my deception, and would not be driven away.~ */
  IF ~~ THEN GOTO 388
END

IF ~~ THEN BEGIN 388 // from: 387.0
  SAY #10597 /* ~I owe you... so much. You are safe harbor in a storm of terrifying power. I begin to feel that I need you... and this enthralls me and enrages me all at once...~ */
  IF ~~ THEN GOTO 389
END

IF ~~ THEN BEGIN 389 // from: 388.0
  SAY #10598 /* ~If you will have me, I shall not push you away again... stay with me tonight, <CHARNAME>, let us be together in earnest. Let me savor the unfamiliar fear that goes with this trust.~ */
  IF ~~ THEN REPLY #10602 /* ~This will never work out. I think it's best that this relationship doesn't continue, Viconia.~ */ GOTO 390
  IF ~~ THEN REPLY #27967 /* ~I don't trust you, Viconia. Not after the last time.~ */ GOTO 391
  IF ~~ THEN REPLY #10603 /* ~I don't think this is the right time for this, Viconia.~ */ GOTO 392
  IF ~~ THEN REPLY #10604 /* ~All right, Viconia. I will stay with you.~ */ GOTO 393
END

IF ~~ THEN BEGIN 390 // from: 384.0 389.0 391.0 392.0
  SAY #10599 /* ~Yes, perhaps it is for the best. Aluve' mrann d'ssinss. I shall bother you no more.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 391 // from: 389.1
  SAY #27968 /* ~You would not let me repel you, no matter how I tried. I am defeated by your stubborn will and strange regard. My need is real, <CHARNAME>... stay with me tonight.~ */
  IF ~~ THEN REPLY #27969 /* ~I'm sorry, Viconia. I think it is best if this relationship does not continue... it will never work out.~ */ GOTO 390
  IF ~~ THEN REPLY #27970 /* ~I don't think the time is right for this.~ */ GOTO 392
  IF ~~ THEN REPLY #27971 /* ~Very well... I shall.~ */ GOTO 393
END

IF ~~ THEN BEGIN 392 // from: 389.2 391.1
  SAY #27972 /* ~There is no right time for such as us: Tomorrow could bring death. Allow my need, <CHARNAME>. Allow my honest submission. Refuse... and I shall bother you no more.~ */
  IF ~~ THEN REPLY #27973 /* ~Then perhaps it is best if this ends here, Viconia. You know this will never work out between us.~ */ GOTO 390
  IF ~~ THEN REPLY #27974 /* ~Very well, Viconia... I shall stay with you.~ */ GOTO 393
END

IF ~~ THEN BEGIN 393 // from: 389.3 391.2 392.1
  SAY #27975 /* ~Come to me, then, my mrann d'ssinss. You have defeated me... now taste your victory...~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",2)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 394 // from: 106.0
  SAY #27994 /* ~No, <CHARNAME>, do not worry. Besides, I enjoyed myself immensely. For whatever you lack in experience, you make up in enthusiasm... experience will come with time.~ */
  IF ~~ THEN GOTO 397
END

IF ~~ THEN BEGIN 395 // from: 106.1
  SAY #27995 /* ~Hah! Drow males learn the arts, but most are timid, passive things. You have a charming enthusiasm that surpasses even the ones who enjoy their role, I think.~ */
  IF ~~ THEN GOTO 397
END

IF ~~ THEN BEGIN 396 // from: 106.2
  SAY #27996 /* ~I found it so as well. You have a charming enthusiasm which bodes well for such evening pastimes, I think. Far more pleasing than educated artifice or simple lust.~ */
  IF ~~ THEN GOTO 397
END

IF ~~ THEN BEGIN 397 // from: 394.0 395.0 396.0
  SAY #27997 /* ~I... I am lucky, <CHARNAME>, to have found you on the surface. To think that I would need to come so far, to such an alien place, to find someone that I could... trust.~ */
  IF ~~ THEN GOTO 398
END

IF ~~ THEN BEGIN 398 // from: 397.0
  SAY #27998 /* ~You are not so terrible, <CHARNAME>... for a male.~ */
  IF ~~ THEN REPLY #27999 /* ~And you are not so terrible... for a drow.~ */ GOTO 399
  IF ~~ THEN REPLY #28000 /* ~I think I understand what you mean, Viconia... and I thank you.~ */ GOTO 399
  IF ~~ THEN REPLY #28001 /* ~That's your idea of a compliment?~ */ GOTO 400
END

IF ~~ THEN BEGIN 399 // from: 398.0 398.1
  SAY #28002 /* ~Ha! I am a horrible excuse for a drow. If my sisters saw me melting before a male, they would flay my skin bare, but with you it does not seem such a bad thing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 400 // from: 398.2
  SAY #28006 /* ~Do not pout so, <CHARNAME>. I meant no barb by it. This is unfamiliar territory for me, as a drow... although, with you, it does not seem so bad as it once did.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 401 // from: 107.0
  SAY #10633 /* ~I see laying with you has done nothing to increase your aptitude for discourse. Very well, waela karliik, drown in your silence if you must.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 402 // from: 107.1
  SAY #10635 /* ~Hmm, I am sure you have heard of the revolting illithids. I understand on the surface they are referred to as "mind flayers." An apt name for devourers of the mind.~ */
  IF ~~ THEN GOTO 403
END

IF ~~ THEN BEGIN 403 // from: 402.0
  SAY #10638 /* ~They are strange specimens, with an empire as mighty as the drow. We forged treaties, but a single thought can bring their collapse when dealing with the psionics.~ */
  IF ~~ THEN GOTO 404
END

IF ~~ THEN BEGIN 404 // from: 403.0
  SAY #28007 /* ~Negotiations with them are fraught with peril, as they would prefer you as a square meal rather than as an ambassador of good will.~ */
  IF ~~ THEN GOTO 405
END

IF ~~ THEN BEGIN 405 // from: 404.0
  SAY #28009 /* ~The thing that strikes you on first meeting is the eyes. Blank, rheumy, white, and unblinking. And the four tentacles that dangle and twitch over a lamprey's mouth.~ */
  IF ~~ THEN GOTO 406
END

IF ~~ THEN BEGIN 406 // from: 405.0
  SAY #28010 /* ~Their skulls are striated like the contour of a man's brain, but it pulses like a sheep's bladder.~ */
  IF ~~ THEN GOTO 407
END

IF ~~ THEN BEGIN 407 // from: 406.0
  SAY #28011 /* ~The illithid mind is a stranger landscape still. Their main goal is dominance of others... and they believe that life with the elder brain is the highest form of being.~ */
  IF ~~ THEN GOTO 408
END

IF ~~ THEN BEGIN 408 // from: 407.0
  SAY #28012 /* ~That, and the delight they seem to get from cracking open your skull like a hen's egg and drinking everything swimming inside your head...~ */
  IF ~~ THEN REPLY #28013 /* ~That's quite revolting. I don't think I need to hear any more.~ */ GOTO 409
  IF ~~ THEN REPLY #28014 /* ~What else can you tell me?~ */ GOTO 410
END

IF ~~ THEN BEGIN 409 // from: 408.0
  SAY #28015 /* ~As you wish.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 410 // from: 408.1
  SAY #28016 /* ~The kuo-toa are a race of fish-men that form the other third of the Underdark civilized domains. Cold, horrid creatures driven into the underground seas long ago.~ */
  IF ~~ THEN GOTO 411
END

IF ~~ THEN BEGIN 411 // from: 410.0
  SAY #28017 /* ~They are usually on good terms with drow, but they hate us, as they loathe most everything. They despise sunlight, and the surface-dwellers that drove them from it.~ */
  IF ~~ THEN GOTO 412
END

IF ~~ THEN BEGIN 412 // from: 411.0
  SAY #28018 /* ~The kuo-toa will trade, but negotiations are fraught with danger. No one kuo-toan settlement is the same as the next... they are unstable and prone to profound suspicion.~ */
  IF ~~ THEN GOTO 413
END

IF ~~ THEN BEGIN 413 // from: 412.0
  SAY #28019 /* ~I've seen them swim across Lake Trez'ntwerneth, cresting and leaping. They appeared to enjoy themselves. The speed was amazing, easily a corsair's carrack at full sail.~ */
  IF ~~ THEN GOTO 414
END

IF ~~ THEN BEGIN 414 // from: 413.0
  SAY #28020 /* ~The first sign of kuo-toa is the reek of dead fish. Head away from the water they need to survive. Risking a fight is to flirt with the Cold Maiden.~ */
  IF ~~ THEN REPLY #28021 /* ~Wow. You could write a bestiary, I think.~ */ GOTO 415
  IF ~~ THEN REPLY #28022 /* ~Hm. All I ever wanted to know about the Underdark and far more besides.~ */ GOTO 416
END

IF ~~ THEN BEGIN 415 // from: 414.0
  SAY #28023 /* ~Feh. These things are known to all drow, easily. I am sure there is equally much you could tell me about surface creatures.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 416 // from: 414.1
  SAY #28025 /* ~Tell me next time, then, if you intend to tune me out, and I shall  be sure to include colorful drawings and cartoonish dances to keep your infantile mind interested.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #28 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",56)
~ THEN BEGIN 417 // from:
  SAY #25214 /* ~Do your people have any kind of rite of passage into adulthood? I'm curious.~ [VICONI95] */
  IF ~~ THEN REPLY #10492 /* ~I am not interested in discussing this right now, all right?~ */ GOTO 418
  IF ~~ THEN REPLY #25218 /* ~Nothing formal, usually... the normal rite is an act with which you and I are recently familiar with. But it does vary with some cultures.~ */ GOTO 419
END

IF ~~ THEN BEGIN 418 // from: 417.0
  SAY #25325 /* ~Oh, look... the moody <CHARNAME> does not feel like talking. What a surprise.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 419 // from: 417.1
  SAY #25368 /* ~Hmm. The drow have a more formal ritual, though it does vary from place to place. "The Blooding" must be performed by both sexes upon reaching the age of maturity.~ */
  IF ~~ THEN GOTO 420
END

IF ~~ THEN BEGIN 420 // from: 419.0
  SAY #25376 /* ~The young must hunt down and kill an intelligent surfacer, preferably of the adventurer's cloth.~ */
  IF ~~ THEN GOTO 421
END

IF ~~ THEN BEGIN 421 // from: 420.0
  SAY #25386 /* ~My house insisted on the head of a holy warrior, so I brought my matron mother the head of one Khilgind Sigandulba, a priest of some cult and man-about-the-frontier.~ */
  IF ~~ THEN GOTO 422
END

IF ~~ THEN BEGIN 422 // from: 421.0
  SAY #25387 /* ~He thought me a beggar seeking guidance. He was surprised when he learned I was drow, but not as much as when I used his own holy mace to cave his forehead.~ */
  IF ~~ THEN REPLY #25389 /* ~And this made you an adult?~ */ GOTO 423
  IF ~~ THEN REPLY #25392 /* ~That sounds horrible!~ */ GOTO 425
END

IF ~~ THEN BEGIN 423 // from: 422.0
  SAY #25395 /* ~It gained me respect in a society ruled by cruelty and ambition. I had lain with a male long before... many times, in fact. That is no measure of a drow.~ */
  IF ~~ THEN GOTO 424
END

IF ~~ THEN BEGIN 424 // from: 423.0 425.0
  SAY #25405 /* ~And the act pleased Lolth. Pleasing the Spider Queen was our ethos and our mantra... girding ourselves to conquer the other races.~ */
  IF ~~ THEN REPLY #25538 /* ~That is the drow's goal, is it? To conquer the other races?~ */ GOTO 426
  IF ~~ THEN REPLY #25560 /* ~You don't still believe in all that, do you?~ */ GOTO 426
END

IF ~~ THEN BEGIN 425 // from: 422.1
  SAY #25417 /* ~Of course it is horrible. Drow society is founded on horror and cruelty, if you remember. Laying with a male would be no measure of a drow, that is for certain.~ */
  IF ~~ THEN GOTO 424
END

IF ~~ THEN BEGIN 426 // from: 424.0 424.1
  SAY #28034 /* ~The drow wish to rule, as do duergar, kuo-toa... even illithids, but our feet are clay. We distrust each other almost more than other races, and that is our weakness.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 427 // from: 305.1
  SAY #28040 /* ~My family was much the same as any other drow family, which is to say it is nothing like you know a family to be.~ */
  IF ~~ THEN GOTO 306
END

IF ~~ THEN BEGIN 428 // from: 306.0
  SAY #28042 /* ~Even as one grows older, one is little more than chattel to the House and the greater glory of Lolth.~ */
  IF ~~ THEN GOTO 307
END

IF ~~ THEN BEGIN 429 // from: 307.0
  SAY #28043 /* ~Fathers do not exist as you know it. The males service the matron of the house when she wishes to conceive... or when she desires pleasure.~ */
  IF ~~ THEN GOTO 308
END

IF ~~ THEN BEGIN 430 // from: 309.0 309.1
  SAY #28045 /* ~Amongst the drow, cruelty and pain are both armor and shield. It makes us deadly... Lolth encourages competition and rivalry to keep us strong.~ */
  IF ~~ THEN GOTO 310
END

IF ~~ THEN BEGIN 431 // from: 312.0
  SAY #28046 /* ~As an adult, he was a useful wizard... and amused my mother enough that she did not sell him into slavery.~ */
  IF ~~ THEN GOTO 313
END

IF ~~ THEN BEGIN 432 // from: 317.0
  SAY #28048 /* ~And I certainly did not expect him to... do what he did. Knowing that he would have to pay the price.~ */
  IF ~~ THEN GOTO 318
END

IF ~~ THEN BEGIN 433 // from: 332.0 341.0
  SAY #28051 /* ~Because she never forgives a trespass. She keeps a frightening thrall over her sect... visiting from the Demonweb as often as a peasant visits the greengrocer.~ */
  IF ~~ THEN GOTO 336
END

IF ~~ THEN BEGIN 434 // from: 336.0
  SAY #28052 /* ~It is because I have seen, because I have felt the lash of tentacle rods, that she will... will leave me to think I am safe or free, and then she will come for me.~ */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 435 // from: 340.1
  SAY #28057 /* ~I... have a need, <CHARNAME>. A need that must be fulfilled... I must feel your strength within me and around me.~ */
  IF ~~ THEN GOTO 343
END

IF ~~ THEN BEGIN 436 // from: 342.1 343.1
  SAY #28059 /* ~When can it be perfect, <CHARNAME>? You are a valiant male filled with courage and god's blood. I have seen you look upon, and I am not displeased.~ */
  IF ~~ THEN GOTO 345
END

IF WEIGHT #29 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",58)
~ THEN BEGIN 437 // from:
  SAY #28062 /* ~Are you aware that, despite our intimacies, I know little of you other than the usual graces? You've mysteries in you, and secrets. That face holds tales in its creases.~ [VICONI96] */
  IF ~~ THEN GOTO 438
END

IF ~~ THEN BEGIN 438 // from: 437.0
  SAY #28066 /* ~What about the time before the Life? Before the endless travel, days in the dark, and death at your heels? Who was your closest ally, then?~ */
  IF ~~ THEN REPLY #28068 /* ~Imoen... was then and is now. She's my closest friend.~ */ GOTO 439
  IF ~~ THEN REPLY #28069 /* ~Gorion... a wise man, good teacher, and greater friend.~ */ GOTO 440
  IF ~~ THEN REPLY #28072 /* ~I didn't really have any close friends, just a lot of acquaintances.~ */ GOTO 441
  IF ~~ THEN REPLY #28074 /* ~I would prefer not to talk about that right now.~ */ GOTO 442
END

IF ~~ THEN BEGIN 439 // from: 438.0
  SAY #28080 /* ~Closest friend? How close is that? A social gracing or intimate counsel? What does closest mean?~ */
  IF ~~ THEN REPLY #28082 /* ~We are like brother and sister. She's kind of annoying sometimes, but I care dearly deeply for her.~ */ GOTO 441
  IF ~~ THEN REPLY #28083 /* ~Listen, Viconia, can we consider this conversation over? I'm not really in the mood for talking about Imoen, all right?~ */ GOTO 442
END

IF ~~ THEN BEGIN 440 // from: 438.1
  SAY #28084 /* ~Why do you consider him such a good teacher and close friend?~ */
  IF ~~ THEN REPLY #28085 /* ~Viconia, I appreciate what you're trying to do, but I don't feel like talking about Gorion, if you don't mind.~ */ GOTO 442
  IF ~~ THEN REPLY #28086 /* ~Gorion was patient. He had the patience of a trueborn parent. Without him, I don't know what would have become of me.~ */ GOTO 443
END

IF ~~ THEN BEGIN 441 // from: 438.2 439.0
  SAY #28090 /* ~You must be close to Imoen, since you rush to rescue her from an uncertain fate, but perhaps it is already too late to elude what has been ordained for her.~ */
  IF ~~ THEN REPLY #28092 /* ~Viconia, can we just drop it? All right? Enough.~ */ GOTO 442
  IF ~~ THEN REPLY #28101 /* ~I intend to rescue her before anything happens, I swear it.~ */ GOTO 444
  IF ~~ THEN REPLY #28102 /* ~Perhaps it is, I suppose we shall see.~ */ GOTO 445
END

IF ~~ THEN BEGIN 442 // from: 438.3 439.1 440.0 441.0
  SAY #28093 /* ~I do not understand you sometimes. Always locked up, never open for business. Perhaps you'll say anything to get what you want, then have nothing to say.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 443 // from: 440.1
  SAY #28096 /* ~Hmm, if only we all had such advantages: The blood of a god and a kindly guiding hand. I do hope for what lies ahead, that Gorion instilled strength in you as well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 444 // from: 441.1
  SAY #28104 /* ~Words spoken in haste are often regretted in leisure. We shall see, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 445 // from: 441.2
  SAY #28105 /* ~Indeed. I have no doubt, however, that you will make the attempt.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #30 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",60)
~ THEN BEGIN 446 // from:
  SAY #28108 /* ~Have you given any thought to what you will do once this whole business is over with?~ [VICONI97] */
  IF ~~ THEN REPLY #28120 /* ~I've devoted most of my thought to survival.~ */ GOTO 447
  IF ~~ THEN REPLY #28119 /* ~I'm not sure... I was hoping on being somewhere with you, however.~ */ GOTO 448
  IF ~~ THEN REPLY #28121 /* ~Why do you care?~ */ GOTO 449
END

IF ~~ THEN BEGIN 447 // from: 446.0 448.0 449.0
  SAY #28122 /* ~I have thought on the future myself. With a little ambition, I see us carving an empire, ruling a small kingdom, and living in the hedonistic luxury we are meant to!~ */
  IF ~~ THEN REPLY #28124 /* ~I have no interest in lording over others, Viconia. I thought you knew that.~ */ GOTO 450
  IF ~~ THEN REPLY #28125 /* ~That doesn't sound like such a bad idea.~ */ GOTO 451
  IF ~~ THEN REPLY #28126 /* ~Get your head out of the clouds already.~ */ GOTO 452
END

IF ~~ THEN BEGIN 448 // from: 446.1
  SAY #28123 /* ~You flatter me, <CHARNAME>. I hope those are not just empty words you are spilling purely for my benefit, however.~ */
  IF ~~ THEN GOTO 447
END

IF ~~ THEN BEGIN 449 // from: 446.2
  SAY #28127 /* ~I would think, at this point, that I might be allowed to devote some thought as to where this is heading!~ */
  IF ~~ THEN REPLY #28128 /* ~Fair enough. I haven't thought about it much myself.~ */ GOTO 447
  IF ~~ THEN REPLY #28129 /* ~I apologize, Viconia... I just didn't expect this from you.~ */ GOTO 452
  IF ~~ THEN REPLY #28130 /* ~It's a pleasurable enough diversion, Viconia, but nothing beyond that.~ */ GOTO 453
END

IF ~~ THEN BEGIN 450 // from: 447.0
  SAY #28131 /* ~Do not dismiss it so easily. Inject some kindness, if you must. With your power, you could bring order to a chaotic land. People might appreciate your rule.~ */
  IF ~~ THEN REPLY #28132 /* ~Maybe. I don't think they would appreciate yours, however.~ */ GOTO 452
  IF ~~ THEN REPLY #28133 /* ~Perhaps your thought has some merit. I don't know.~ */ GOTO 451
  IF ~~ THEN REPLY #28134 /* ~Rulership is not for me, Viconia. Period.~ */ GOTO 454
END

IF ~~ THEN BEGIN 451 // from: 447.1 450.1
  SAY #28135 /* ~Feh, it is little more than idle fantasy, really. It is good to see that you have a little desire, however... perhaps that is something I can work on, hm?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 452 // from: 447.2 449.1 450.0
  SAY #28136 /* ~True. It is little more than idle talk and fantasy. A strange thought to overcome me, truly, but not entirely unpleasant.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 453 // from: 449.2
  SAY #28137 /* ~Is that so? I expect nothing, but I am no plaything. Cool your heels by yourself tonight and every night from here on! You'll not lay hands on me again, iblith!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 454 // from: 450.2
  SAY #28138 /* ~That is too bad. It is little more than idle talk and fantasy, but I would have hoped for more vitality and powerlust. Such limp posturing is not becoming in you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #31 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",62)
~ THEN BEGIN 455 // from:
  SAY #28143 /* ~We are to stop and rest now, are we? I suppose that is good and well, as I am exhausted nearly to the point of dropping. Come, then, my mrann d'ssinss, and let us get our coupling over with quickly.~ [VICONI98] */
  IF ~~ THEN REPLY #28146 /* ~"Over with"? You don't make that sound very appealing.~ */ GOTO 458
  IF ~~ THEN REPLY #28147 /* ~If you are too tired, Viconia, there is certainly no need for us to lie together.~ */ GOTO 458
  IF ~~ THEN REPLY #28148 /* ~Why quickly? After our most recent nights, I was positive that you were always in the mood for this.~ */ GOTO 458
END

IF ~~ THEN BEGIN 456 // from:
  SAY #28153 /* ~**REMOVED**~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 457 // from:
  SAY #28155 /* ~**REMOVED**~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 458 // from: 455.0 455.1 455.2
  SAY #28157 /* ~I may be tired, but I look forward to showing the arts I learned as a drow. I hold a degree of... affection... for you, <CHARNAME>. How else am I supposed to show this?~ */
  IF ~~ THEN REPLY #28163 /* ~You do not need to lie with me to show your affection, Viconia. Nothing is expected of you.~ */ GOTO 459
  IF ~~ THEN REPLY #28161 /* ~Very well then, let's get to it.~ */ GOTO 460
END

IF ~~ THEN BEGIN 459 // from: 458.0
  SAY #28167 /* ~Hmm. An odd thing to say. If I had no male to service me in the Underdark, I slept alone. I am... unfamiliar with this. How else would you show... affection?~ */
  IF ~~ THEN REPLY #28168 /* ~Here... let us hold each other tonight, only, and I will show you.~ */ GOTO 462
  IF ~~ THEN REPLY #28169 /* ~If you can't even grasp such a simple concept, then this relationship is obviously doomed. Forget it.~ */ GOTO 461
  IF ~~ THEN REPLY #28170 /* ~Fair enough. Let's sleep on it, shall we?~ */ GOTO 460
END

IF ~~ THEN BEGIN 460 // from: 458.1 459.2
  SAY #28171 /* ~As you wish, my mrann d'ssinss... Come into my arms and let me show you but a small portion of the drow's vast knowledge of the art of massage...~ */
  IF ~~ THEN DO ~SetGlobal("LoveTalk","LOCALS",65)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 461 // from: 459.1
  SAY #28172 /* ~Obviously so. I suppose I was a fool to expect any kind of virility or lust out of a limp sycophant like yourself. I'll not make the mistake again, I assure you.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
RestParty()
~ EXIT
END

IF ~~ THEN BEGIN 462 // from: 459.0
  SAY #28174 /* ~As... as you wish, <CHARNAME>. I feel uncomfortable with this arrangement, but I suppose that... that some rest is not uncalled-for.~ */
  IF ~~ THEN DO ~SetGlobal("LoveTalk","LOCALS",63)
RestParty()
~ EXIT
END

IF WEIGHT #32 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",64)
~ THEN BEGIN 463 // from:
  SAY #28176 /* ~Is it—is it time to awaken already?~ [VICONI99] */
  IF ~~ THEN GOTO 464
END

IF ~~ THEN BEGIN 464 // from: 463.0
  SAY #28180 /* ~I must admit, <CHARNAME>, that I slept more deeply than I have in some time. I have not felt safer in... a long time... than I did in your arms. A unique experience.~ */
  IF ~~ THEN REPLY #28182 /* ~It was just sleep, Viconia, nothing more.~ */ GOTO 465
  IF ~~ THEN REPLY #28183 /* ~I hold you in too high regard to think of you as here only to service my pleasure, Viconia. You are far more than that.~ */ GOTO 467
  IF ~~ THEN REPLY #28184 /* ~It was nothing special.~ */ GOTO 465
END

IF ~~ THEN BEGIN 465 // from: 464.0 464.2
  SAY #28185 /* ~No... it was more than that. I thank you for your... consideration.~ */
  IF ~~ THEN GOTO 466
END

IF ~~ THEN BEGIN 466 // from: 465.0 467.0
  SAY #28187 /* ~But if you think I will become teary and weak, you are foolish indeed. Come! Let's move before we are beset by something more sinister than squirrels and rats.~ */
  IF ~~ THEN DO ~SetGlobal("LoveTalk","LOCALS",67)
~ EXIT
END

IF ~~ THEN BEGIN 467 // from: 464.1
  SAY #28189 /* ~I... I have nothing... nothing to answer that with, <CHARNAME>. Thank you for your... consideration.~ */
  IF ~~ THEN GOTO 466
END

IF WEIGHT #33 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",66)
~ THEN BEGIN 468 // from:
  SAY #28190 /* ~You are awake, I see. That is good. I have been watching you for some time... thinking. I wish to share my thoughts with you.~ [VICONIA1] */
  IF ~~ THEN REPLY #28192 /* ~I'm listening.~ */ GOTO 469
  IF ~~ THEN REPLY #28193 /* ~I really haven't time for this, Viconia. Let's get moving.~ */ GOTO 574
END

IF ~~ THEN BEGIN 469 // from: 468.0 574.0
  SAY #28194 /* ~I have considered my actions lately and feel ill at ease. I am a drow female, and yet I submit to your will and service you as if I were but a simple drow male.~ */
  IF ~~ THEN GOTO 470
END

IF ~~ THEN BEGIN 470 // from: 469.0
  SAY #28195 /* ~I know this is not your intention. You have given me... protection, trust, and a fair amount of affection, I would think. I am too proud to continue in this vein.~ */
  IF ~~ THEN GOTO 471
END

IF ~~ THEN BEGIN 471 // from: 470.0
  SAY #28197 /* ~Find someone more like yourself to lavish attentions on. Our union is foolish, and the drow have a saying: "The foolish find surprises, and among them waits death." I am no fool.~ */
  IF ~~ THEN REPLY #28198 /* ~No, Viconia! Stay with me, I know we can make this work!~ */ GOTO 472
  IF ~~ THEN REPLY #28199 /* ~Are you sure about this? I... have deep feelings for you, Viconia. I would not want you to waste what could be.~ */ GOTO 473
  IF ~~ THEN REPLY #28201 /* ~Fine. If this is what you wish, so be it.~ */ GOTO 474
  IF ~~ THEN REPLY #28202 /* ~After all we've had, this is the excuse you're giving me? You are an idiot, drow, to give up on me so easily!~ */ GOTO 475
END

IF ~~ THEN BEGIN 472 // from: 471.0
  SAY #28203 /* ~Do not crawl like an infant, fool. Your mewling churns my stomach. Desist and we both rest easier. Let us just continue our travels, <CHARNAME>... I much prefer that.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 473 // from: 471.1
  SAY #28204 /* ~I am sure, <CHARNAME>. You and I know there is nothing that "could be." It is ended cleanly... so let us continue on our travels without further argument.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 474 // from: 471.2
  SAY #28205 /* ~Excellent. You are very sensible, for a male. It is ended cleanly, so let us just continue our travels without further conflict and we shall both rest easier.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 475 // from: 471.3
  SAY #28207 /* ~Am I? Your display only makes this easier. So limp, even for a male! I have no plans to go anywhere, <CHARNAME>, unless you are too weak to face me.~ */
  IF ~~ THEN REPLY #28209 /* ~Get out of here! Get out of my sight!~ */ GOTO 476
  IF ~~ THEN REPLY #28210 /* ~No... that's fine. Stay, if you must.~ */ GOTO 477
END

IF ~~ THEN BEGIN 476 // from: 475.0
  SAY #28211 /* ~A'dos quarth! Aluve', s'lurrpin iblith! Oloth plynn dos!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 477 // from: 475.1
  SAY #28212 /* ~Very well, I shall stay. But take your pathetic eyes from me... and let us continue our travels.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #34 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",68)
~ THEN BEGIN 478 // from:
  SAY #28213 /* ~I have... I have an odd feeling. I do not... think I have ever felt like this before...~ [VICONIA2] */
  IF ~~ THEN REPLY #28218 /* ~Hm? What is it? Compassion?~ */ GOTO 479
  IF ~~ THEN REPLY #28219 /* ~What kind of feeling?~ */ GOTO 480
  IF ~~ THEN REPLY #28220 /* ~Ignore it for now; we have to keep moving.~ */ GOTO 482
END

IF ~~ THEN BEGIN 479 // from: 478.0
  SAY #28221 /* ~I will not be patronized by you, you idiot jaluk! Next time you have something smart to say, shove your head underwater before I do it for you!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 480 // from: 478.1
  SAY #28223 /* ~I am not sure. As drow, we grow to have a natural tendency to feel rock... and to feel magic... and this has similarities of both within it...~ */
  IF ~~ THEN GOTO 481
END

IF ~~ THEN BEGIN 481 // from: 480.0
  SAY #28224 /* ~It is almost as if a dark whisper is traveling over Faerûn, searching, seeking out... something. I... fear it is looking for me.~ */
  IF ~~ THEN REPLY #28226 /* ~Are you sure? What makes you think that?~ */ GOTO 483
  IF ~~ THEN REPLY #28228 /* ~You're probably just imagining the whole thing.~ */ GOTO 482
END

IF ~~ THEN BEGIN 482 // from: 478.2 481.1
  SAY #28229 /* ~I am not imagining this! And do not patronize me, you idiot jaluk! I will not have it!~ */
  IF ~~ THEN REPLY #28231 /* ~Well, what can you tell about this "feeling," then?~ */ GOTO 484
  IF ~~ THEN REPLY #28232 /* ~Calm down, calm down. There's probably nothing that can be done about it anyway.~ */ GOTO 484
END

IF ~~ THEN BEGIN 483 // from: 481.0
  SAY #28234 /* ~It... it has the stink of Lolth. She is spinning her web, <CHARNAME>... she is looking for me. Why now? Why?!~ */
  IF ~~ THEN GOTO 484
END

IF ~~ THEN BEGIN 484 // from: 482.0 482.1 483.0
  SAY #28235 /* ~It... no... there it goes. The feeling... has vanished. But that does not mean it will not return. I... I am suddenly quite cold inside...~ */
  IF ~~ THEN REPLY #28239 /* ~Do not worry, Viconia... I am here to protect you.~ */ GOTO 485
  IF ~~ THEN REPLY #28240 /* ~Forget about it, Viconia... there is nothing that can be done.~ */ GOTO 486
END

IF ~~ THEN BEGIN 485 // from: 484.0
  SAY #28242 /* ~A somewhat comforting thought, <CHARNAME>. I am sure, somehow, that it will take more than brave words on your part if my fears prove to be true.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 486 // from: 484.1
  SAY #28243 /* ~Perhaps... you are right, <CHARNAME>. I am ill at ease, however. If my fears prove to be true, this may be the end of me. I suppose I shall see... when and if it comes.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #35 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",70)
~ THEN BEGIN 487 // from:
  SAY #28246 /* ~That... feeling! It is back again, but stronger this time; I can feel the ripples of the dweomer... black whispers from the depths of the Abyss! She has found me! SHE HAS FOUND ME!~ [VICONIA3] */
  IF ~~ THEN GOTO 488
END

IF ~~ THEN BEGIN 488 // from: 487.0
  SAY #28249 /* ~It... it's inside my head! IT'S INSIDE MY HEAD!~ */
  IF ~~ THEN GOTO 489
END

IF ~~ THEN BEGIN 489 // from: 488.0
  SAY #28250 /* ~NOOO! EEEYYYAAAAAIIIIIEEE!~ */
  IF ~~ THEN DO ~CreateCreatureObjectDoor("vicpri01",Myself,0,0,0)
CreateCreatureObjectDoor("yochlo01",Myself,0,0,0)
ActionOverride("vicpri01",Wait(2))
ActionOverride("vicpri01",StartDialogNoSet(Player1))
~ EXIT
END

IF WEIGHT #36 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",72)
~ THEN BEGIN 490 // from:
  SAY #28252 /* ~Ooooh... that sort of psychic rape by a hound from the depths of the Abyss is the sort that I simply will not tolerate! My head feels as if it is barely connected to my body...~ [VICONIA4] */
  IF ~~ THEN REPLY #28253 /* ~Hey, don't thank me for saving you or anything...~ */ GOTO 491
  IF ~~ THEN REPLY #28254 /* ~What was that thing?!~ */ GOTO 492
END

IF ~~ THEN BEGIN 491 // from: 490.0
  SAY #28255 /* ~I understand that you have saved me, and I am appreciative. The alternative would have been... unthinkable. I am just... a little disoriented...~ */
  IF ~~ THEN REPLY #28256 /* ~Just what was that thing, anyway? What happened?~ */ GOTO 492
  IF ~~ THEN REPLY #28257 /* ~Are you all right? Do you need healing?~ */ GOTO 495
END

IF ~~ THEN BEGIN 492 // from: 490.1 491.0 495.0
  SAY #28260 /* ~That was a Handmaiden of Lolth, and a yochlol. Gated assassins. To think that she would go to such efforts to gather me up—it is almost beyond belief.~ */
  IF ~~ THEN GOTO 493
END

IF ~~ THEN BEGIN 493 // from: 492.0
  SAY #28261 /* ~Why would she come after me now, after all this time? Why now? Has she grown bored with my escapades, or is there some other reason?~ */
  IF ~~ THEN GOTO 494
END

IF ~~ THEN BEGIN 494 // from: 493.0
  SAY #28262 /* ~And... what will she do to take me next? The Spider Queen is not so easily dissuaded. <CHARNAME>, I despise this terror that threatens to swallow me!~ */
  IF ~~ THEN REPLY #28264 /* ~If she sends more, I'll deal with them the same as I did these ones. Do not worry.~ */ GOTO 496
  IF ~~ THEN REPLY #28265 /* ~Calm yourself, Viconia!~ */ GOTO 497
  IF ~~ THEN REPLY #28266 /* ~What do you intend to do?~ */ GOTO 498
  IF ~~ THEN REPLY #28270 /* ~How do you think I feel?! If she sends more of those things, all of us are in danger, not just you!~ */ GOTO 499
END

IF ~~ THEN BEGIN 495 // from: 491.1
  SAY #28263 /* ~Do not fawn over me, fool! I suffered a psychic attack, that is all! There is little that magic can do to assist me at the moment!~ */
  IF ~~ THEN GOTO 492
END

IF ~~ THEN BEGIN 496 // from: 494.0
  SAY #28267 /* ~Easily and bravely said, <CHARNAME>... but Lolth is no creature to be trifled with. I... I must think. Please, leave me be for a while...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 497 // from: 494.1
  SAY #28268 /* ~I am calm, foolish male... but my fear is justified... the Spider Queen is a thing to be feared! I... I must think, <CHARNAME>. Please, leave me be for a while...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 498 // from: 494.2
  SAY #28269 /* ~Do? I... I do not know. I must think, <CHARNAME>... please, leave me be for but a while...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 499 // from: 494.3
  SAY #28271 /* ~And what would you have me do, <CHARNAME>? Leave? Return to the Underdark and plead for mercy? There is no mercy for me! There is no mercy!~ */
  IF ~~ THEN REPLY #28272 /* ~You don't deserve mercy, Viconia. You're a dark-hearted thing, and I'm sorry I laid eyes upon you.~ */ GOTO 500
  IF ~~ THEN REPLY #28273 /* ~Yes, leave... find some way to save yourself, but I won't have you endangering me or the others!~ */ GOTO 501
  IF ~~ THEN REPLY #28274 /* ~No. Stay here... it is the safest place for you. We will find a way around this.~ */ GOTO 502
END

IF ~~ THEN BEGIN 500 // from: 499.0
  SAY #28275 /* ~Is that what you think?! Iblith jaluk! Darkness take you, <CHARNAME>. I shall pray for your destruction forever!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 501 // from: 499.1
  SAY #28276 /* ~You cast me out?! I should have known it would come to this! All trust... is foolish! Darkness take you, <CHARNAME>. I shall pray for your destruction forever!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 502 // from: 499.2
  SAY #28277 /* ~I... do not know if there is a way around this. I... please let me think on this, <CHARNAME>... leave me be for a while...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #37 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",74)
~ THEN BEGIN 503 // from:
  SAY #28279 /* ~Back away from me, you pathetic fool! Do not cast your eyes upon me. I told you to let me be, iblith! Are you so insipid and moronic that you cannot understand such simple instruction?!~ [VICONIA5] */
  IF ~~ THEN REPLY #28283 /* ~I said nothing to you, Viconia! What brings this on?!~ */ GOTO 504
  IF ~~ THEN REPLY #28284 /* ~Again you turn suddenly hostile? What happened to your promise?~ */ GOTO 505
  IF ~~ THEN REPLY #28285 /* ~I have had enough of your selfishness and games, Viconia! Begone with you, and make both our lives easier!~ */ GOTO 506
END

IF ~~ THEN BEGIN 504 // from: 503.0
  SAY #28286 /* ~You... you are an affront to me... I wish this had never come to be!~ */
  IF ~~ THEN REPLY #28287 /* ~Why do you turn your head? Those are tears in your eyes! Why are you saying these things to me?! Why?!~ */ GOTO 507
  IF ~~ THEN REPLY #28288 /* ~You want this to end, do you? Well, I am tired of trying so hard! So be it!~ */ GOTO 506
END

IF ~~ THEN BEGIN 505 // from: 503.1
  SAY #28290 /* ~To the deepest pit of the Abyss with my promise! I shall do as I like, you ignorant male! I... you are an affront to me! I... I wish... this had... never been!~ */
  IF ~~ THEN REPLY #28293 /* ~Why do you turn your head? Those are tears in your eyes! Why are you saying these things to me?! Why?!~ */ GOTO 507
  IF ~~ THEN REPLY #28294 /* ~You want this to end, do you? Well, I am tired of trying so hard! So be it!~ */ GOTO 506
END

IF ~~ THEN BEGIN 506 // from: 503.2 504.1 505.1
  SAY #28292 /* ~As you wish, <CHARNAME>! This is... easier... for us both, in the end. Begone with you and your ilk; I pray that we never meet again!~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 507 // from: 504.0 505.0
  SAY #28295 /* ~I... I... just... leave me be, <CHARNAME>! Just leave me be!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #38 ~  !StateCheck(Player1,STATE_SLEEPING)
Global("LoveTalk","LOCALS",76)
~ THEN BEGIN 508 // from:
  SAY #28297 /* ~We... we must talk.~ [VICONIA6] */
  IF ~~ THEN GOTO 509
END

IF ~~ THEN BEGIN 509 // from: 508.0
  SAY #28298 /* ~This... is not working... between us. It will never work, and I think you know this. There can be only one outcome. It can only end poorly.~ */
  IF ~~ THEN REPLY #28299 /* ~No, I refuse to believe that! I love you, Viconia!~ */ GOTO 510
  IF ~~ THEN REPLY #28300 /* ~Why do you say this?~ */ GOTO 511
  IF ~~ THEN REPLY #28301 /* ~I suppose that is the truth. What do you intend to do?~ */ GOTO 513
END

IF ~~ THEN BEGIN 510 // from: 509.0
  SAY #28302 /* ~Love? What is this love? What can it do? Your love will not be enough for us... it cannot provide us a future. You know it is the truth.~ */
  IF ~~ THEN GOTO 511
END

IF ~~ THEN BEGIN 511 // from: 509.1 510.0
  SAY #28303 /* ~Sooner or later I will fail you, or you will fail me, or Lolth will capture me, or I will cause your death. I am drow and you are not... there is no happy ending here.~ */
  IF ~~ THEN GOTO 512
END

IF ~~ THEN BEGIN 512 // from: 511.0
  SAY #28304 /* ~We must poison our hearts, my ssinssrigg... we must do what is necessary and cleave us apart before it is too late. And I cannot stay.~ */
  IF ~~ THEN REPLY #28318 /* ~I won't allow that, Viconia! There can be a future for us if we both try!~ */ GOTO 518
  IF ~~ THEN REPLY #28319 /* ~I... am sorry, Viconia. If only there were some way for you to stay...~ */ GOTO 517
  IF ~~ THEN REPLY #28320 /* ~Yes, you are right. If you have to leave, then go. There is nothing more to say.~ */ GOTO 514
END

IF ~~ THEN BEGIN 513 // from: 509.2
  SAY #28305 /* ~I must leave you now, <CHARNAME>. I must poison my heart and be apart from you before it is too late. I cannot stay.~ */
  IF ~~ THEN REPLY #56190 /* ~I suppose if you must go, there is nothing more to say.~ */ GOTO 514
  IF ~~ THEN REPLY #56191 /* ~Is there no way for you to stay with me, even if we are not together?~ */ GOTO 517
END

IF ~~ THEN BEGIN 514 // from: 512.2 513.0 517.0 518.2 521.0 536.0
  SAY #28306 /* ~I thank you, my ssinssrigg... you have shown me something I did not think to find, especially here on the surface. You touched my black soul, and I will be forever grateful.~ */
  IF ~~ THEN GOTO 515
END

IF ~~ THEN BEGIN 515 // from: 514.0
  SAY #28308 /* ~If it... if it means anything to you, <CHARNAME>, I do truly love you.~ */
  IF ~~ THEN GOTO 516
END

IF ~~ THEN BEGIN 516 // from: 515.0
  SAY #28312 /* ~Aluve' ussta mzilst ssin'urn ultrin... farewell, my most handsome conqueror. Until we meet again.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
LeaveParty()
GivePartyAllEquipment()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 517 // from: 512.1 513.1 518.1 521.1
  SAY #28321 /* ~There is no way, <CHARNAME>. You know that.~ */
  IF ~~ THEN REPLY #56202 /* ~Then if you have to leave, leave with my blessing. I hope we meet again.~ */ GOTO 514
  IF ~~ THEN REPLY #56203 /* ~But I need you here in the party, even if we are not together... I cannot succeed without your strength.~ */ GOTO 532
  IF ~~ THEN REPLY #56206 /* ~No, you're wrong! Everyone can change! We've been through so much—you can't just throw it away!~ */ GOTO 518
END

IF ~~ THEN BEGIN 518 // from: 512.0 517.2
  SAY #28323 /* ~But why?! Why would you wish to have me stay when you know this is doomed?! Doomed as my own black heart is doomed! Do not do this to yourself, <CHARNAME>!~ */
  IF ~~ THEN REPLY #28327 /* ~I want you to stay because I love you, Viconia. Because if you leave, I will die without you.~ */ GOTO 519
  IF ~~ THEN REPLY #28329 /* ~If... if you cannot love me, Viconia, is there no way for you to remain with me here?~ */ GOTO 517
  IF ~~ THEN REPLY #28330 /* ~Go, then. Go, Viconia, and do it quickly, or I will not be able to bear it.~ */ GOTO 514
END

IF ~~ THEN BEGIN 519 // from: 518.0
  SAY #28331 /* ~...~ */
  IF ~~ THEN GOTO 520
END

IF ~~ THEN BEGIN 520 // from: 519.0
  SAY #28332 /* ~...I love you, too, <CHARNAME>... in my fashion.~ */
  IF ~~ THEN REPLY #28335 /* ~But that is not enough, is it?~ */ GOTO 521
END

IF ~~ THEN BEGIN 521 // from: 520.0
  SAY #28345 /* ~I... I regret I am not a creature who can feel things as you do. The capacity... is just not within. I almost wish it were, but darkness and loss are my callings... Shar knows only too well.~ */
  IF ~~ THEN REPLY #56199 /* ~Well then, if you have to go... I suppose there is nothing more to be said.~ */ GOTO 514
  IF ~~ THEN REPLY #56200 /* ~Is there no way for you to stay, even if we are not together?~ */ GOTO 517
END

IF ~~ THEN BEGIN 522 // from: 18.0
  SAY #37360 /* ~You're a dreamer, bard. I'm sure you can imagine lots of wonderful scenes... but they would not exceed the truth in intensity, depravity, or tenure, I assure you.~ */
  IF ~~ THEN EXTERN ~BHAERDA~ 49
END

IF ~~ THEN BEGIN 523 // from: 5.0
  SAY #37443 /* ~Perhaps that peculiar urgency of yours could be put to better use passing out noonmeats to vagabonds and coins of the realm to every cutpurse, hmm?~ */
  IF ~~ THEN EXTERN ~BNALIA~ 34
END

IF ~~ THEN BEGIN 524 // from: 6.0
  SAY #37444 /* ~Your pity and endowments only serve to perpetuate their condition and diminish their motivation to improve their lot.~ */
  IF ~~ THEN EXTERN ~BNALIA~ 35
END

IF ~~ THEN BEGIN 525 // from: 8.0
  SAY #37445 /* ~Perhaps it's calculated ease, but your nimble wit belies something else, something unclean. I can't say I trust your balmy charm.~ */
  IF ~~ THEN EXTERN ~BYOSHIM~ 53
END

IF ~~ THEN BEGIN 526 // from: 9.0
  SAY #37446 /* ~Your joviality is a clever cloak to hide agenda and ambitions... but I'll be sure to armor my back to deflect the blade you'll surely aim there.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 527 // from: 14.0
  SAY #37447 /* ~The mandate of your loyal order is deception and ruse, so misery is just another disguise for your gang of holy thugs' agenda is my guess. Yes?~ */
  IF ~~ THEN EXTERN ~BKELDOR~ 131
END

IF ~~ THEN BEGIN 528 // from: 17.0
  SAY #37448 /* ~Have you any new and lewd burlesque tunes that you might regale me with, musician?~ */
  IF ~~ THEN EXTERN ~BHAERDA~ 40
END

IF ~~ THEN BEGIN 529 // from: 22.0
  SAY #37455 /* ~It seems to me, if memory serves, that our sphere of influence was quite close to your Bloodaxe clan's stronghold near Talthalra Wern'nt Szithla Har'oloth.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 82
END

IF ~~ THEN BEGIN 530 // from: 30.1
  SAY #37456 /* ~The past is part of the future, woman, and I think, somehow, that you have scaled the barest part of your fate... but that is only my opinion.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 531 // from:
  SAY #37809 /* ~Ha! You do not frighten me, tiny pretend-paladin. I've had taller footstools and am little concerned with whatever brawn your diminutive form could muster.~ [VICONI64] */
  IF ~~ THEN EXTERN ~BMAZZY~ 94
END

IF ~~ THEN BEGIN 532 // from: 517.1 536.1
  SAY #56209 /* ~I... I suppose I am being selfish. You are on a quest of great importance to you, and my leaving would be more than an inconvenience, perhaps.~ */
  IF ~~ THEN GOTO 533
END

IF ~~ THEN BEGIN 533 // from: 532.0
  SAY #56211 /* ~Very well, <CHARNAME>. It shall be... difficult to stay by your side, but I will. But there is nothing further between us... and we part once your task is complete.~ */
  IF ~~ THEN GOTO 534
END

IF ~~ THEN BEGIN 534 // from: 533.0
  SAY #56213 /* ~This is the way it must be if I am to help you. I... am sorry, <CHARNAME>. In my own way, I do... love you.~ */
  IF ~~ THEN GOTO 535
END

IF ~~ THEN BEGIN 535 // from: 534.0
  SAY #56214 /* ~Let us go now and put this behind us.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 536 // from:
  SAY #56216 /* ~I have no intention of throwing it away. I intend on holding it close within the chambers of my heart and letting it warm me as I travel alone, as I must.~ */
  IF ~~ THEN REPLY #56224 /* ~Then there is nothing more to be said. I hope we meet again.~ */ GOTO 514
  IF ~~ THEN REPLY #56227 /* ~But I need you here... even if we are not together, I need you within the party.~ */ GOTO 532
END

IF ~~ THEN BEGIN 537 // from:
  SAY #56242 /* ~Must you act so pathetically within the earshot of others? What is it that you expect him to say? That he thinks your scars add character? Ha. Are you truly so witless?~ [VICONIC5] */
  IF ~~ THEN EXTERN ~BAERIE~ 416
END

IF ~~ THEN BEGIN 538 // from:
  SAY #56244 /* ~Oh, did I hurt your feelings? Have I scarred our precious butterfly even worse now?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 417
END

IF ~~ THEN BEGIN 539 // from:
  SAY #56269 /* ~You think you are the only one who has met harshness in this world? Be glad that having your wings ripped from your back is the extent of your misery, fool!~ */
  IF ~~ THEN EXTERN ~BAERIE~ 423
END

IF ~~ THEN BEGIN 540 // from:
  SAY #56274 /* ~I will tell you what would make this journey more pleasant. Not having to listen to the constant whimpering of a wounded dove.~ [VICONIC6] */
  IF ~~ THEN EXTERN ~BAERIE~ 422
END

IF ~~ THEN BEGIN 541 // from:
  SAY #56282 /* ~Well, perhaps you will leap off the nearest cliff, then, and spare the rest of us the wretchedness of your company. Some of us have better things to do than listen to your bellyaches.~ [VICONIC7] */
  IF ~~ THEN EXTERN ~BAERIE~ 426
END

IF ~~ THEN BEGIN 542 // from:
  SAY #56284 /* ~Why should I care? Do you deny your own intentions? The "wounded bird" you play, floundering, crying to attract <CHARNAME>'s attention. It is pathetic.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 427
END

IF ~~ THEN BEGIN 543 // from:
  SAY #56286 /* ~If <CHARNAME> shows you the slightest attention, it is out of pity for a poor little dove. The same cannot be said for any male's interest in *me*.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 428
END

IF ~~ THEN BEGIN 544 // from:
  SAY #56306 /* ~Indeed you are. I have little idea why he even keeps you about.~ [VICONIC8] */
  IF ~~ THEN EXTERN ~BAERIE~ 431
END

IF ~~ THEN BEGIN 545 // from:
  SAY #56308 /* ~What if he will? Perhaps my charms appeal more than yours. You might amuse for a few moments, but <CHARNAME> deserves someone of vigor like me.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 432
END

IF ~~ THEN BEGIN 546 // from:
  SAY #56310 /* ~Like your wings? Oh, don't glare, little girl. You have nothing to offer <CHARNAME>, no matter how desperate you play. You cannot compete.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 433
END

IF ~~ THEN BEGIN 547 // from:
  SAY #56312 /* ~Perhaps we should ask him. What of it, <CHARNAME>? You don't actually see anything in this cripple, do you? Put her in her place, as it should be.~ */
  IF ~~ THEN REPLY #56313 /* ~Knock it off, Viconia! You don't hold a candle to Aerie when it comes to beauty in any form!~ */ GOTO 548
  IF ~~ THEN REPLY #56314 /* ~I like Aerie. I'm not going to put her in her place, and neither will you.~ */ GOTO 549
  IF ~~ THEN REPLY #56315 /* ~I may not be interested in Aerie, but I don't want to hurt her feelings, Viconia.~ */ GOTO 550
  IF ~~ THEN REPLY #56316 /* ~Of course I don't see anything in Aerie. It's a trial just having her around half the time.~ */ EXTERN ~BAERIE~ 436
END

IF ~~ THEN BEGIN 548 // from: 547.0
  SAY #56317 /* ~Obviously, I mistook you for something other than a spineless worm. So be it... snuggle with the sniveling cripple if you are truly so weak.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~BAERIE~ 434
END

IF ~~ THEN BEGIN 549 // from: 547.1
  SAY #56319 /* ~So be it. Crawl like some orphaned puppy; spend your time with the cripple if it pleases you. I do not know how I missed this weakness within you earlier.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXTERN ~BAERIE~ 434
END

IF ~~ THEN BEGIN 550 // from: 547.2
  SAY #56320 /* ~Why not? She cries and flaps about constantly like the walking wounded as it is. What more harm could you do?~ */
  IF ~~ THEN EXTERN ~BAERIE~ 435
END

IF ~~ THEN BEGIN 551 // from:
  SAY #56339 /* ~If I required commentary from you, mongrel, I would tug on your collar or blow a dog whistle to gain your attention. My words were for <CHARNAME> and <CHARNAME> alone.~ [VICONID1] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 440
END

IF ~~ THEN BEGIN 552 // from:
  SAY #56341 /* ~It was plenty to reduce my already poor view of rivvin, half-breed, which were my words to <CHARNAME>. Resume chewing cud and allow me to converse with him.~ */
  IF ~~ THEN REPLY #56342 /* ~I agree with Jaheira. I don't need to hear your commentary on humans when there's few enough qualities to redeem a drow.~ */ GOTO 178
  IF ~~ THEN REPLY #56343 /* ~You shouldn't judge all humans by the actions of a few, Viconia.~ */ GOTO 179
END

IF ~~ THEN BEGIN 553 // from:
  SAY #56345 /* ~If I need to hear from our resident wingless pigeon, I will bang on a drum. Otherwise, return to your pathetic cowering and let me speak.~ [VICONIC3] */
  IF ~~ THEN REPLY #56346 /* ~I agree with Aerie. I don't need to hear your commentary on humans when there's few enough qualities to redeem a drow.~ */ GOTO 178
  IF ~~ THEN REPLY #56347 /* ~You shouldn't judge all humans by the actions of a few, Viconia.~ */ GOTO 179
END

IF ~~ THEN BEGIN 554 // from:
  SAY #56349 /* ~As transparent, perhaps, as your need to muscle your way into the business of others. You have the temperament of a high-strung poodle, druid... I find it surprising that your husband lived as long as he did.~ [VICONID2] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 442
END

IF ~~ THEN BEGIN 555 // from:
  SAY #56351 /* ~Your memory of him seems selective and short, but I remember him well. A bag on his head and I might have shown him what pleasures he was missing by—~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 443
END

IF ~~ THEN BEGIN 556 // from:
  SAY #56353 /* ~Calm yourself, half-elf. You earned this anger by disrupting my words to <CHARNAME>. I was simply saying that I regret my earlier words to him... and I regret little.~ */
  IF ~~ THEN REPLY #56354 /* ~You treat everyone else like dirt. Why should I be any different?~ */ GOTO 209
  IF ~~ THEN REPLY #56355 /* ~Don't worry about it, Viconia.~ */ GOTO 209
  IF ~~ THEN REPLY #56356 /* ~Don't make me laugh. You're a bitch, plain and simple. Now get lost.~ */ GOTO 211
END

IF ~~ THEN BEGIN 557 // from:
  SAY #56358 /* ~Well, for starters, he is far more worthy of my respect than a mooning cripple like yourself. Perhaps you should flap helplessly a bit further away and allow your betters to speak.~ [VICONIC4] */
  IF ~~ THEN EXTERN ~BAERIE~ 443
END

IF ~~ THEN BEGIN 558 // from:
  SAY #56360 /* ~And I suppose a mewling kitten like yourself is? Do not make me laugh, wingless one. You are not even worthy of licking <CHARNAME>'s bootheel.~ */
  IF ~~ THEN EXTERN ~BAERIE~ 444
END

IF ~~ THEN BEGIN 559 // from:
  SAY #56362 /* ~It takes strength in a man to gain my attention, little fool. I am sure he has no interest in one who can barely pull herself together to utter a sentence.~ */
  IF ~~ THEN GOTO 560
END

IF ~~ THEN BEGIN 560 // from: 559.0
  SAY #56363 /* ~But do not take my word for it. What do you say, <CHARNAME>? Is there an attraction to this elf's constant whining? Maybe you find her helpless stuttering amusing?~ */
  IF ~~ THEN REPLY #56364 /* ~Leave her alone, Viconia. I like Aerie far more than I like you.~ */ GOTO 561
  IF ~~ THEN REPLY #56365 /* ~I enjoy Aerie's company, and that's all there is to it.~ */ GOTO 561
  IF ~~ THEN REPLY #56366 /* ~There is no attraction between me and Aerie, no.~ */ EXTERN ~BAERIE~ 445
  IF ~~ THEN REPLY #56367 /* ~She is annoying, that's true, but I've tolerated her so far.~ */ EXTERN ~BAERIE~ 445
END

IF ~~ THEN BEGIN 561 // from: 560.0 560.1
  SAY #56368 /* ~I see. Obviously, you are a weaker male than I thought. Enjoy the cripple, fool, but when you finally find her stale and slaver after me, you'll be left wanting.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 562 // from:
  SAY #56370 /* ~Now that the fool is dealt with, there is the matter of... my apology. I do not do so often, <CHARNAME>, but as I said... I may have been too harsh when we spoke last.~ */
  IF ~~ THEN REPLY #56371 /* ~You treat everyone else like dirt. Why should I be any different?~ */ GOTO 209
  IF ~~ THEN REPLY #56372 /* ~Don't worry about it, Viconia.~ */ GOTO 209
  IF ~~ THEN REPLY #56373 /* ~Give me a break! You're a bitch, and there's nothing more to it!~ */ GOTO 211
END

IF ~~ THEN BEGIN 563 // from:
  SAY #56375 /* ~I have no need of lies, half-breed. But obviously you find cause to be jealous of my relationship with your man.~ [VICONID3] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 445
END

IF ~~ THEN BEGIN 564 // from:
  SAY #56377 /* ~Then you fool yourself, elg'caress. I see your glances at <CHARNAME> even as you speak of the dead. You have abandoned Khalid, though you do not admit it.~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 446
END

IF ~~ THEN BEGIN 565 // from:
  SAY #56384 /* ~What would I want from such a pathetically weak fool as you? You let a mongrel dictate your actions. I'll not associate with you further, male.~ */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 566 // from:
  SAY #56394 /* ~Good, then. I was about to tell you the reasons behind my flight from the Underdark... do you still care to hear the tale, <CHARNAME>?~ */
  IF ~~ THEN REPLY #56395 /* ~Sure, why not?~ */ GOTO 279
  IF ~~ THEN REPLY #56396 /* ~No, I've lost interest.~ */ GOTO 282
END

IF ~~ THEN BEGIN 567 // from:
  SAY #56397 /* ~You worry too often. And speak your mind more than the rest of us would like to hear. Mongrels should be silent and respectful to their betters.~ [VICONIC9] */
  IF ~~ THEN EXTERN ~BJAHEIR~ 450
END

IF ~~ THEN BEGIN 568 // from:
  SAY #56399 /* ~Such fire! Did I step on your tail, perhaps? Or are you afraid precious <CHARNAME> will get wind of your true demeanor and stop paying you attention?~ */
  IF ~~ THEN EXTERN ~BJAHEIR~ 451
END

IF ~~ THEN BEGIN 569 // from:
  SAY #58592 /* ~If I am a dancer, then I dance for Shar. Take your leering eyes and turn them elsewhere, planesman.~ [VICONI59] */
  IF ~~ THEN EXTERN ~BHAERDA~ 33
END

IF ~~ THEN BEGIN 570 // from:
  SAY #58593 /* ~I have loyalties that bind me, yes... Do not make bravery your downfall, male. Return to your world above: These depths are not for you. Izil phor, ji harl.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 571 // from:
  SAY #58594 /* ~What's that, hargluk?~ [VICONI63] */
  IF ~~ THEN EXTERN ~BKORGAN~ 28
END

IF ~~ THEN BEGIN 572 // from:
  SAY #58595 /* ~Your tone, like your manners, is absent of charm, Korgan. Our kinship as Those Below should be celebrated, not ridiculed. Though equals we are not.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 29
END

IF ~~ THEN BEGIN 573 // from: 176.0
  SAY #61002 /* ~The attentions of a wide-eyed dog do little for me, however... so keep your eyes ahead of us.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 574 // from: 468.1
  SAY #61006 /* ~No. You and I do not consider time the same, and it will not kill you to listen to what I have to say, <CHARNAME>.~ */
  IF ~~ THEN GOTO 469
END

IF ~~ THEN BEGIN 575 // from:
  SAY #98924 /* ~There is nothing I wish to discuss with you.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 77
END

IF ~~ THEN BEGIN 576 // from:
  SAY #98926 /* ~I don't want to hear about your precious Sun Soul philosophy, monk.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 78
END

IF ~~ THEN BEGIN 577 // from:
  SAY #98928 /* ~Keep talking and I'll paint this place red with your inner light.~ */
  IF ~~ THEN EXTERN ~BRASAAD~ 79
END

IF ~~ THEN BEGIN 578 // from:
  SAY #99683 /* ~Why is it all your stories end with you hitting someone with an axe?~ */
  IF ~~ THEN EXTERN ~BDORN~ 55
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~BKORGAN~ 144
END

IF ~~ THEN BEGIN 579 // from:
  SAY #99689 /* ~You call that a tale? It was barely a sentence!~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 147
END

IF WEIGHT #42 /* Triggers after states #: 605 even though they appear after this state */
~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_viconia","GLOBAL",0)
~ THEN BEGIN 580 // from:
  SAY #99735 /* ~So here we are again. The distrusted, much-loathed outsiders.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_viconia","GLOBAL",1)
~ EXTERN ~BDORN~ 76
END

IF ~~ THEN BEGIN 581 // from:
  SAY #99737 /* ~You say only fools would trust us?~ */
  IF ~~ THEN EXTERN ~BDORN~ 77
END

IF ~~ THEN BEGIN 582 // from:
  SAY #99739 /* ~Then we're in the company of fools, I fear.~ */
  IF ~~ THEN EXTERN ~BDORN~ 78
END

IF ~~ THEN BEGIN 583 // from:
  SAY #99741 /* ~But what will we guide them to?~ */
  IF ~~ THEN EXTERN ~BDORN~ 79
END

IF ~~ THEN BEGIN 584 // from:
  SAY #99743 /* ~There's love.~ */
  IF ~~ THEN EXTERN ~BDORN~ 80
END

IF ~~ THEN BEGIN 585 // from:
  SAY #99746 /* ~I had you going, though.~ */
  IF ~~ THEN EXTERN ~BDORN~ 82
END

IF ~~ THEN BEGIN 586 // from:
  SAY #99748 /* ~I can't believe you fell for that.~ */
  IF ~~ THEN EXTERN ~BDORN~ 83
END

IF ~~ THEN BEGIN 587 // from:
  SAY #99750 /* ~A fool, at any rate.~ */
  IF ~~ THEN EXTERN ~BDORN~ 84
END

IF ~~ THEN BEGIN 588 // from:
  SAY #99752 /* ~I'll show you as much mercy as you show your enemies.~ */
  IF ~~ THEN EXTERN ~BDORN~ 85
END

IF ~~ THEN BEGIN 589 // from:
  SAY #102018 /* ~And yet, wizard, the sounds coming from your bedroll indicate you do not find fault with *all* that is a woman's privilege.~ */
  IF ~~ THEN EXTERN ~BEDWIN~ 120
END

IF ~~ THEN BEGIN 590 // from:
  SAY #99166 /* ~Oh, this should be good.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 59
END

IF ~~ THEN BEGIN 591 // from:
  SAY #99209 /* ~Get comfortable, Hexxat. This may take a while.~ */
  IF ~~ THEN EXTERN ~BJAN~ 138
END

IF ~~ THEN BEGIN 592 // from:
  SAY #99398 /* ~I have to.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 134
END

IF ~~ THEN BEGIN 593 // from:
  SAY #99400 /* ~And a drow triply so.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 135
END

IF ~~ THEN BEGIN 594 // from:
  SAY #99402 /* ~You don't do so badly yourself.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 136
END

IF ~~ THEN BEGIN 595 // from:
  SAY #99405 /* ~What are you suggesting, precisely...?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 138
END

IF ~~ THEN BEGIN 596 // from:
  SAY #99409 /* ~It is a shame your flesh is so cold, or for a moment, I might have been tempted.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 141
END

IF ~~ THEN BEGIN 597 // from:
  SAY #99411 /* ~I have heard such promises before. None have proved accurate.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 598 // from:
  SAY #102246 /* ~My kind are usually reviled, killed on sight, hated. Intrigue is not a typical reaction.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 167
END

IF ~~ THEN BEGIN 599 // from:
  SAY #102248 /* ~That much is abundantly obvious.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #47 /* Triggers after states #: 605 even though they appear after this state */
~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!Global("ViconiaRomanceActive","GLOBAL",1)
!Global("ViconiaRomanceActive","GLOBAL",2)
!Global("HexxatRomanceActive","GLOBAL",1)
!Global("HexxatRomanceActive","GLOBAL",2)
!AreaType(DUNGEON)
Global("OHH_viconia2","GLOBAL",1)
Global("OHH_viconia3","GLOBAL",0)
~ THEN BEGIN 600 // from:
  SAY #102249 /* ~I seem to have captured your attention, Hexxat. Is my neck particularly appetizing this <DAYNIGHTALL>?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viconia3","GLOBAL",1)
~ EXTERN ~BHEXXAT~ 168
END

IF ~~ THEN BEGIN 601 // from:
  SAY #102251 /* ~Tell me more.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #54 /* Triggers after states #: 605 even though they appear after this state */
~  IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
!Global("HexxatRomanceActive","GLOBAL",1)
!Global("HexxatRomanceActive","GLOBAL",2)
Global("OHH_viconia3","GLOBAL",1)
Global("OHH_viconia4","GLOBAL",0)
~ THEN BEGIN 602 // from:
  SAY #102252 /* ~We must talk, Hexxat.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_viconia4","GLOBAL",1)
~ EXTERN ~BHEXXAT~ 169
END

IF ~~ THEN BEGIN 603 // from:
  SAY #102254 /* ~This has been—amusing, vampire. But if you think it is more than that, you are mistaken.~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 170
END

IF ~~ THEN BEGIN 604 // from:
  SAY #102256 /* ~Will you be all right?~ */
  IF ~~ THEN EXTERN ~BHEXXAT~ 171
END

IF WEIGHT #40 ~  IfValidForPartyDialogue("NEERA")
IfValidForPartyDialogue("VICONIA")
CombatCounter(0)
See("NEERA")
!AreaType(DUNGEON)
Global("OHN_viconia","GLOBAL",0)
~ THEN BEGIN 605 // from:
  SAY #88663 /* ~I dislike you, half-elf. Your shrill voice, your grating humor, and your childish thinking offend me.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_viconia","GLOBAL",1)
~ EXTERN ~BNEERA~ 86
END

IF ~~ THEN BEGIN 606 // from:
  SAY #88665 /* ~I smell nothing.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 87
END

IF ~~ THEN BEGIN 607 // from:
  SAY #88667 /* ~You are ridiculous. Were it not for <CHARNAME>, you would be dead. I do not smell like cheese.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 88
END

IF ~~ THEN BEGIN 608 // from:
  SAY #88669 /* ~Be glad I do not still follow Lolth; if I did, you would be dying a painful death right now.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 89
END

IF ~~ THEN BEGIN 609 // from:
  SAY #88672 /* ~This conversation is over.~ */
  IF ~~ THEN EXTERN ~BNEERA~ 91
END

IF ~~ THEN BEGIN 610 // from:
  SAY #88752 /* ~I hate sweets, but—hmm. Candied violets with anise seeds are not bad. Make me some, human.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXAT~ 177
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~BNALIA~ 72
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY~ 153
END
