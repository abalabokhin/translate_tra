// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BHAERD25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BHAERD25~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #68201 /* ~I find myself unable to tear my eyes away. In the Doomguard, we appreciate the forces of entropy that bring destruction in their wake... and with each passing day, I see a personification of that force taking shape before me!~ [HAER2508] */
  IF ~~ THEN EXTERN ~BAERIE25~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #68203 /* ~Oh, no, no. That's not what I mean at all, my mourning dove. I think it is the most magnificent transformation I have ever witnessed!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 25
END

IF ~~ THEN BEGIN 2 // from:
  SAY #68205 /* ~Aye. The image of the Slayer still rings in my mind... and the thought of what <CHARNAME> could become next thrills the very essence of my being! Can you not picture it?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 26
END

IF ~~ THEN BEGIN 3 // from:
  SAY #68207 /* ~Oh, without question, my dove. Without question.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #68210 /* ~If we ever gaze upon the marvels of the City of Doors, my dove, it will be because we are meant to. One often arrives in Sigil without meaning to—or never finds it, even after an exhaustive search.~ [HAER2509] */
  IF ~~ THEN EXTERN ~BAERIE25~ 28
END

IF ~~ THEN BEGIN 5 // from:
  SAY #68212 /* ~Were I you, I would not speak so lightly about gateways, dear Aerie. It is your innocence that speaks, I know, but one must always be cautious when approaching the planes, as it were.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 29
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68217 /* ~No matter how powerful you are, my dove, there is always one more powerful yet. And this is doubly true of the planes.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 30
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68595 /* ~Ah, Viconia, my dusky jewel... I was merely admiring your natural grace, your striking beauty, and your exotic voice. You could surely have made a fine career on the stage.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68604 /* ~What greater purpose could there be? 'Tis truly noble to court the approval of the audience.~ */
  IF ~~ THEN EXTERN ~BVICON25~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68606 /* ~No use for theater? Please excuse this wounded sparrow's flight, but I must retreat beneath the onslaught of pain such a harsh and unimaginable world brings to my heart.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("HaerDalisRomanceActive","GLOBAL",2)
Global("ExpBHaer1","LOCALS",0)~ THEN BEGIN 10 // from:
  SAY #68607 /* ~The way you look at me, my mourning dove, I expect you've something on your mind. Come... ask the sparrow what you wish and put your mind at ease.~ [HAER2502] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer1","LOCALS",1)~ EXTERN ~BAERIE25~ 59
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68609 /* ~Oh? 'Tis not so at all. I find all of this a marvel to behold indeed. 'Twould be rare to find something to compare even on the planes.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 60
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68611 /* ~I am a Doomguard, my dove. The forces of entropy seek to destroy all of the universe, and it is our place to hasten the process when we can... and marvel at its effect.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 61
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68613 /* ~Only through destruction and death is rebirth possible, my dove. 'Tis the natural way of things.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 62
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68615 /* ~And who says such a process is evil? 'Tis a narrow view you've founded for yourself, my dove, though not unexpected. Perhaps with experience and travel, your eyes will be opened a little.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 63
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68617 /* ~Indeed. Come, let us proceed apace before the others continue on without us.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~InParty("Aerie")
See("Aerie")
!StateCheck("Aerie",STATE_SLEEPING)
Global("HaerDalisRomanceActive","GLOBAL",2)
GlobalGT("chapter","GLOBAL",8)
Global("ExpBHaer1","LOCALS",1)~ THEN BEGIN 16 // from:
  SAY #68618 /* ~Why the shudder, Aerie? My love, you look completely distraught! What is wrong?~ [HAER2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer1","LOCALS",2)~ EXTERN ~BAERIE25~ 64
END

IF WEIGHT #2 ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
Global("ExpBHaer3","LOCALS",0)~ THEN BEGIN 17 // from:
  SAY #68619 /* ~My great and noble hound, I sense your spirit is heavy. What troubles the mighty paladin?~ [HAER2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer3","LOCALS",1)~ EXTERN ~BKELDO25~ 34
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68621 /* ~Aye, 'tis a wonder to behold, is it not?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 65
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68623 /* ~I understand your sympathy for the townsfolk, my dove, and I love you for it all the more. But 'tis nothing to shy one's gaze from. Entropy is a good thing... the forces we are witnessing are completely enthralling...~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 66
END

IF ~~ THEN BEGIN 20 // from:
  SAY #68626 /* ~I don't chide you for your beliefs, my dove. The Doomguard philosophy does not deserve your spite.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 67
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68628 /* ~But shall your shining example not guide us down the proper path, Sir Keldorn? ~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 35
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68629 /* ~My assistance was not required in this case, but in essence, you are correct. All things are torn down to create the new. 'Tis a cycle that we are part of and must accept.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 68
END

IF ~~ THEN BEGIN 23 // from:
  SAY #68632 /* ~But... my love, are you sure that—~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 69
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68634 /* ~Aye, we are but mere players in this tragedy, reading our lines from a grim and heavy script. Though I myself still hold out hope for a happy ending.~ */
  IF ~~ THEN EXTERN ~BKELDO25~ 36
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68635 /* ~*sigh* As you wish, my mourning dove. Entropy affects even love, so this was not unexpected. It is good to see you have grown as a result.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 70
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68647 /* ~Not strange, my tiny hawk... amazing. A great actor may play a giant, and though he stands no taller, he seems to tower over his fellows on the stage.~ [HAER2511] */
  IF ~~ THEN EXTERN ~BMAZZY25~ 21
END

IF WEIGHT #3 ~InParty("Imoen2")
See("Imoen2")
!StateCheck("Imoen2",STATE_SLEEPING)
!Global("HaerDalisRomanceActive","GLOBAL",2)
Global("ExpBHaer4","LOCALS",0)~ THEN BEGIN 27 // from:
  SAY #68649 /* ~Ahh, Imoen, my wildflower. Have I ever told you that you've a most natural grace and innocent beauty about you? 'Tis something any man would find most charming.~ [HAER2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer4","LOCALS",1)~ EXTERN ~BIMOEN25~ 45
END

IF ~~ THEN BEGIN 28 // from:
  SAY #68651 /* ~ 'Twas not meant as such. I've no intention of offending you.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 46
END

IF ~~ THEN BEGIN 29 // from:
  SAY #68653 /* ~ 'Tis only that I see you in an unguarded moment at times... and I see the ache in your heart reflected in your eyes. It saddens this sparrow to know there is no one to hold you close, Imoen.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 47
END

IF ~~ THEN BEGIN 30 // from:
  SAY #68654 /* ~Not in the physical sense. But recently, when I look at you, I see not only a valiant halfling, but also a warrior-giantess of virtue striding the earth.~ */
  IF ~~ THEN EXTERN ~BMAZZY25~ 22
END

IF ~~ THEN BEGIN 31 // from:
  SAY #68656 /* ~But no doubt I overstep my bounds by saying so. It has only ever been my hope that you might one day give me the chance to be the one that comforts you. It would be an honor, my wildflower.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 48
END

IF ~~ THEN BEGIN 32 // from:
  SAY #68658 /* ~Yes, I know. 'Tis an art form that has served this sparrow well at times.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 49
END

IF WEIGHT #5 /* Triggers after states #: 61 even though they appear after this state */
~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)
Global("ExpBHaer5","LOCALS",0)~ THEN BEGIN 33 // from:
  SAY #68676 /* ~Anomen... a moment of your time, if I may. I have been observing your... combat tactics recently, and I wish to ask you a question.~ [HAER2506] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer5","LOCALS",1)~ EXTERN ~BANOME25~ 59
END

IF ~~ THEN BEGIN 34 // from:
  SAY #68682 /* ~On the contrary, dear Anomen. It is your style I now most admire and wish to emulate.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 60
END

IF ~~ THEN BEGIN 35 // from:
  SAY #68685 /* ~Combat? Oh no, you misunderstand. I would use your style for my stage performances... it is far too florid and grandiose for effective use in battle.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #68689 /* ~You see, even in my fanciest spins, there is always efficiency and conservation of movement... as there is in any fighting style. Except yours. Perhaps your overblown thrusts and stabs are the result of your overblown ego?~ */
  IF ~~ THEN EXTERN ~BANOME25~ 61
END

IF ~~ THEN BEGIN 37 // from:
  SAY #68691 /* ~Very well. I shall watch you from afar, good hound, and learn what I may from mere observation.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #68693 /* ~I truly wish you would call me by my proper name, Jan. But I shall be happy to collaborate with you on such an epic subject.~ [HAER2510] */
  IF ~~ THEN EXTERN ~BJAN25~ 51
END

IF ~~ THEN BEGIN 39 // from:
  SAY #68696 /* ~Ah well... perhaps you are focusing too much on colors, Jan. Mayhaps we could take this ballad in a different direction.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 52
END

IF ~~ THEN BEGIN 40 // from:
  SAY #68705 /* ~One does spring readily to mind... Listen, my would-be sparrow, I do not mean to give offense, but perhaps you could let me work with the composition and add my own brand of subtle wit to the mix.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 53
END

IF ~~ THEN BEGIN 41 // from:
  SAY #68713 /* ~Normally, I would encourage an artist such as yourself to branch out, but in this case, abandoning the genre may be for the best.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #68794 /* ~Forgive this sparrow's curiosity, my fierce hound, but my eyes are drawn of their own accord. You have walked where every mortal must eventually go, though precious few return as you have.~ [HAER2514] */
  IF ~~ THEN EXTERN ~BSAREV25~ 31
END

IF ~~ THEN BEGIN 43 // from:
  SAY #68796 /* ~Nay, I am far too busy living life to wonder at its meaning. But perchance you could share your experiences with me... it could make a most fascinating dramatic work.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 32
END

IF ~~ THEN BEGIN 44 // from:
  SAY #68799 /* ~Such passion in your suffering! Imagine a story in which you take me, the author, on a journey through these levels of the Abyss... it is the stuff of a literary masterpiece! Tell me more, Sarevok!~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 33
END

IF ~~ THEN BEGIN 45 // from:
  SAY #68801 /* ~Ah, your decision is a great loss to literature. Should you change your mind, my armor-plated hawk, come and find me. I already have the perfect title for the work: Dalis's Inferno.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 61 even though they appear after this state */
~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)
Global("ExpBHaer6","LOCALS",0)~ THEN BEGIN 46 // from:
  SAY #68901 /* ~Edwin! You continue to be the most dour of companions. I worry for your humor.~ [HAER2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBHaer6","LOCALS",1)~ EXTERN ~BEDWIN25~ 25
END

IF ~~ THEN BEGIN 47 // from:
  SAY #68903 /* ~Ah, great and future plans, but is not tomorrow uncertain? Could not the end of all just as likely occur today as in a millennium?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 26
END

IF ~~ THEN BEGIN 48 // from:
  SAY #68905 /* ~Edwin, do you remember the name of the ancient Netherese god of the sea?~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 27
END

IF ~~ THEN BEGIN 49 // from:
  SAY #68912 /* ~Everything ends, Edwin. Everything dies. The dust of a god looks much the same as yours and mine will. ~ */
  IF ~~ THEN EXTERN ~BEDWIN25~ 28
END

IF ~~ THEN BEGIN 50 // from:
  SAY #68948 /* ~Ask, my pretty lark, and I shall do my best to satisfy your burning curiosity.~ [HAER2513] */
  IF ~~ THEN EXTERN ~BNALIA25~ 19
END

IF ~~ THEN BEGIN 51 // from:
  SAY #68953 /* ~Ah, that is truly a question for the ages and the sages. Perhaps tragedy is the noblest of dramatic forms, and as such demands a noble subject?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 20
END

IF ~~ THEN BEGIN 52 // from:
  SAY #68961 /* ~Your explanation lacks the soaring wings of poetry, Nalia, dear. It is far too rooted in the troubles of the real world. The stage is our escape from mundane life.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 21
END

IF ~~ THEN BEGIN 53 // from:
  SAY #68966 /* ~Nalia, escapism has its place—as does dramatic social commentary. But attempting to determine their relative worth is an argument that will last far beyond our own lifetimes.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 22
END

IF ~~ THEN BEGIN 54 // from:
  SAY #69002 /* ~*chuckle* Oh, my dear Minsc, you and Boo are wonderful, make no mistake. So chaotic, so unpredictable. Such a fist in the eye of sense and reason.~ [HAER2512] */
  IF ~~ THEN EXTERN ~BMINSC25~ 32
END

IF ~~ THEN BEGIN 55 // from:
  SAY #69010 /* ~HA! Yes, Minsc, mostly a fist in the eyes of evil. Do not let me change a thing you do.~ */
  IF ~~ THEN EXTERN ~BMINSC25~ 33
END

IF ~~ THEN BEGIN 56 // from:
  SAY #69013 /* ~I must keep it in tune, good sir, lest I strike a sour note with my listeners.~ [HAER2515] */
  IF ~~ THEN EXTERN ~BVALYG25~ 38
END

IF ~~ THEN BEGIN 57 // from:
  SAY #69015 /* ~A thrust of wit from the dark hawk's rapier! I had not thought it in you, dear Valygar. Have you been practicing your verbal exchanges with the trees? Alas, they do not strike back.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 39
END

IF ~~ THEN BEGIN 58 // from:
  SAY #69017 /* ~"Bark"? "Leave"? Yet more jests, building on my tree remark? Or just lucky puns, like wisdom tumbling from the lips of a fool?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 40
END

IF ~~ THEN BEGIN 59 // from:
  SAY #69020 /* ~Oh mercy, great punsman, I beg thee! Your life of solitude has done nothing to dull the stinging points of your stabbing words. I shall retire to a safe distance and resume my plucking beyond your earshot.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 47
END

IF ~~ THEN BEGIN 60 // from:
  SAY #69918 /* ~Ah, <CHARNAME>... had you not kept young Aerie's condition secret, I would have composed a sonnet to celebrate this great occasion!~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 161
  IF ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)~ THEN EXTERN ~BVALYG25~ 65
END

IF WEIGHT #4 ~  IfValidForPartyDialogue("Haerdalis")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_haerdalis25","GLOBAL",0)
~ THEN BEGIN 61 // from:
  SAY #101925 /* ~Yours is a story as old as time, but still as enthralling as the first time it was told.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_haerdalis25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 15
END

IF ~~ THEN BEGIN 62 // from:
  SAY #101927 /* ~The narrative shares many similarities with great plays and poems from times past. A stalwart soldier of light, his beliefs thrown into question by forces beyond his control, seeking revenge against those forces in an attempt to right that which was wronged. Classic.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 16
END

IF ~~ THEN BEGIN 63 // from:
  SAY #101929 /* ~The endings are many and varied, Rasaad, but all share one element.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 17
END

IF ~~ THEN BEGIN 64 // from:
  SAY #101931 /* ~Tragedy.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~  IfValidForPartyDialogue("Haerdalis")
IfValidForPartyDialogue("Dorn")
CombatCounter(0)
See("Dorn")
!AreaType(DUNGEON)
Global("OHD_haerdalis25","GLOBAL",0)
~ THEN BEGIN 65 // from:
  SAY #102035 /* ~You are a delight to behold, Dorn Il-Khan.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_haerdalis25","GLOBAL",1)
~ EXTERN ~BDORN25~ 31
END

IF ~~ THEN BEGIN 66 // from:
  SAY #102037 /* ~No witty repartee? I had hoped to find a mind behind the monster.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 32
END

IF ~~ THEN BEGIN 67 // from:
  SAY #102039 /* ~Hah! I am not sure about that, my friend.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 33
END

IF ~~ THEN BEGIN 68 // from:
  SAY #102041 /* ~Then what are you?~ */
  IF ~~ THEN EXTERN ~BDORN25~ 34
END

IF WEIGHT #8 ~  IfValidForPartyDialogue("Haerdalis")
IfValidForPartyDialogue("Hexxat")
CombatCounter(0)
See("Hexxat")
!AreaType(DUNGEON)
!Global("OHH_cabkorkleave","GLOBAL",1)
!Global("OHH_finaljournal","GLOBAL",1)
Global("OHH_haerdalis25","GLOBAL",0)
~ THEN BEGIN 69 // from:
  SAY #102168 /* ~Why is it you still travel with <CHARNAME>, my ebon dove?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_haerdalis25","GLOBAL",1)
~ EXTERN ~BHEXXA25~ 18
END

IF ~~ THEN BEGIN 70 // from:
  SAY #102170 /* ~A task you could complete on your own, I would imagine.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 19
END

IF ~~ THEN BEGIN 71 // from:
  SAY #102172 /* ~Why are you here, truly, Hexxat? What part of the story have you left untold?~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 20
END

IF ~~ THEN BEGIN 72 // from:
  SAY #88626 /* ~My sparrows have ceased their twittering? It is good; the cat was ready to pounce.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
  IF ~  IfValidForPartyDialogue("MAZZY")
~ THEN EXTERN ~BMAZZY25~ 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDORN25~ 70
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~BVALYG25~ 66
  IF ~  IfValidForPartyDialogue("SAREVOK")
~ THEN EXTERN ~BSAREV25~ 170
END

IF ~~ THEN BEGIN 73 // from:
  SAY #101835 /* ~Such an experience is... not easily forgotten.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 65
END

IF ~~ THEN BEGIN 74 // from:
  SAY #101837 /* ~And what would you have of me, my duck? A night under the stars? A taste of what lies beyond this mortal plane?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 66
END
