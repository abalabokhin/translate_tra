// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDYARR.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDYARR~

IF ~  Global("OHD_YARROW_START","LOCALS",0)
!AreaCheck("oh5200")
~ THEN BEGIN 0 // from:
  SAY #75742 /* ~Treadsoft! Let them go.~ [OH75742] */
  IF ~~ THEN DO ~SetGlobal("OHD_YARROW_START","LOCALS",1)
~ EXTERN ~OHDTREAD~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #75758 /* ~Treadsoft! I said withdraw. Do as I command.~ [OH75758] */
  IF ~~ THEN EXTERN ~OHDTREAD~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #75763 /* ~I am Yarrow, dryad of the great tree. Why have ye come here, <CHARNAME>?~ [OH75763] */
  IF ~~ THEN REPLY #75764 /* ~There is a summoning circle within the gorge. I have need of it.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #75765 /* ~To see the Great Tree, of course. When I told my friends I planned to tour Amn, all said the same thing: That Resurrection Gorge's Great Tree was a sight not to be missed!~ */ GOTO 4
  IF ~  !CheckStatGT(Player1,14,CHR)
~ THEN REPLY #75765 /* ~To see the Great Tree, of course. When I told my friends I planned to tour Amn, all said the same thing: That Resurrection Gorge's Great Tree was a sight not to be missed!~ */ GOTO 5
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75766 /* ~For fortune, power, and blood. Not necessarily in that order.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75766 /* ~For fortune, power, and blood. Not necessarily in that order.~ */ EXTERN ~DORNJ~ 515
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #75767 /* ~I know the circle ye seek, but I tell ye now your life will be longer and happier if ye find another to serve your purpose.~ [OH75767] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #75768 /* ~That was true once, but the days of the great tree's glory are long past.~ [OH75768] */
  IF ~~ THEN REPLY #75528 /* ~What happened?~ */ GOTO 6
  IF ~~ THEN REPLY #75769 /* ~When did sarcasm die, and why wasn't I informed?~ */ GOTO 5
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75770 /* ~Then ending your days would be doing you a favor.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75770 /* ~Then ending your days would be doing you a favor.~ */ EXTERN ~DORNJ~ 515
END

IF ~~ THEN BEGIN 5 // from: 2.2 4.1
  SAY #75771 /* ~Ye think yourself witty?~ [OH75771] */
  IF ~~ THEN REPLY #75772 /* ~I apologize, Yarrow. I thought to bring a little levity to proceedings, but I see now that was a mistake.~ */ GOTO 8
  IF ~~ THEN REPLY #75773 /* ~My mother did.~ */ GOTO 9
  IF ~~ THEN REPLY #75774 /* ~Oh, cheer up, you withered old hag. I was only having a bit of fun.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #75775 /* ~A druid—Vernus by name—made a grave error. Resurrection Gorge paid the price.~ [OH75775] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #75776 /* ~I find nothing amusing about the gorge's plight.~ [OH75776] */
  IF ~~ THEN REPLY #75777 /* ~Nor would I, in your place.~ */ GOTO 19
  IF ~~ THEN REPLY #75778 /* ~I'd tell you to look on the bright side, but it's clear you don't have one.~ */ GOTO 8
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75779 /* ~A life without laughter is not worth living. Ending yours will make at least one of us smile.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75779 /* ~A life without laughter is not worth living. Ending yours will make at least one of us smile.~ */ EXTERN ~DORNJ~ 515
END

IF ~~ THEN BEGIN 8 // from: 5.0 7.1 9.0
  SAY #75780 /* ~There is no place for frivolity here. Not anymore.~ [OH75780] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #75781 /* ~Yer mother was a kind woman, then, but a liar.~ [OH75781] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 10 // from:
  SAY #75784 /* ~Treadsoft, my good and faithful servant, my friend... Damn you, <PRO_RACE>! Ye didn't need to kill him.~ [OH75784] */
  IF ~~ THEN REPLY #75785 /* ~Nor did I want to kill him, but he left me precious little choice.~ */ GOTO 11
  IF ~~ THEN REPLY #75786 /* ~I fear your definition of "need" and mine differ quite drastically.~ */ GOTO 16
  IF ~  CheckStatGT(Player1,13,STR)
CheckStat(Player1,14,CHR)
~ THEN REPLY #75787 /* ~Needed? No. But it was a most pleasant distraction.~ */ GOTO 11
  IF ~  OR(2)
!CheckStatGT(Player1,13,STR)
!CheckStat(Player1,14,CHR)
~ THEN REPLY #75787 /* ~Needed? No. But it was a most pleasant distraction.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.2 16.0
  SAY #75788 /* ~Who are you? Why have ye come here?~ [OH75788] */
  IF ~~ THEN REPLY #75789 /* ~I am <CHARNAME>. I have need of the summoning circle within the gorge.~ */ GOTO 12
  IF ~~ THEN REPLY #75790 /* ~My name is <CHARNAME>. As for why I'm here—well, why does anyone come here?~ */ GOTO 17
  IF ~~ THEN REPLY #75791 /* ~You'll die without ever knowing. That would upset me. Does it bother you?~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 17.0
  SAY #75792 /* ~The gorge holds nothing but darkness and death for anyone foolish enough to enter it. Ye slew my friend—let me repay the favor by sending you to your doom.~ [OH75792] */
  IF ~~ THEN REPLY #75793 /* ~I am sorry about your servant's death, dryad. But I've come too far to stop now.~ */ GOTO 28
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75794 /* ~A too generous offer. What's the catch?~ */ GOTO 14
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #75794 /* ~A too generous offer. What's the catch?~ */ GOTO 15
  IF ~~ THEN REPLY #75795 /* ~Perhaps the gorge does hold my doom—you'll not live long enough to see it.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 10.3 11.2 12.3 15.2 16.1
  SAY #75796 /* ~Blood will be repaid with blood!~ [OH75796] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdtread",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #75797 /* ~You are shrewd, <PRO_RACE>, I'll give ye that.~ [OH75797] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #75798 /* ~There is no catch, other than that I would see you die for your murderous ways.~ [OH75798] */
  IF ~~ THEN REPLY #75799 /* ~I'll admit I deserve no better. Very well. Show us to the gorge's floor.~ */ GOTO 28
  IF ~~ THEN REPLY #75800 /* ~Then you will be sorely disappointed.~ */ GOTO 28
  IF ~~ THEN REPLY #75801 /* ~And with those words, you've sealed your fate. Clearly, you cannot be allowed to live.~ */ GOTO 13
END

IF ~~ THEN BEGIN 16 // from: 10.1
  SAY #75802 /* ~Your glib tongue adds insult to injury.~ [OH75802] */
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,14,CHR)
~ THEN GOTO 11
  IF ~  OR(2)
!CheckStatGT(Player1,13,STR)
!CheckStatGT(Player1,14,CHR)
~ THEN GOTO 13
END

IF ~~ THEN BEGIN 17 // from: 11.1
  SAY #75803 /* ~They come for many reasons, but all meet the same end.~ [OH75803] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 18 // from:
  SAY #75822 /* ~You fought valiantly and well, little one. But ye need battle no more. I am satisfied: These warriors are worthy to enter the gorge.~ [OH75822] */
  IF ~~ THEN REPLY #75823 /* ~So this was a test?~ */ GOTO 19
  IF ~~ THEN REPLY #75824 /* ~"Worthy to enter the gorge"? What are you on about? We're talking about a demon-infested gorge, not Athkatla's newest public house.~ */ GOTO 24
  IF ~~ THEN REPLY #75825 /* ~Your satisfaction is of little concern to me, dryad. Let me pass.~ */ GOTO 26
END

IF ~~ THEN BEGIN 19 // from: 3.0 6.0 7.0 8.0 18.0
  SAY #75826 /* ~The gorge is a place of darkness and death. Any who can be turned away must be turned away—for their own sake.~ [OH75826] */
  IF ~~ THEN REPLY #75827 /* ~I see. Well... Thanks, I guess.~ */ GOTO 21
  IF ~~ THEN REPLY #75828 /* ~Protecting the gorge makes about as much sense as wanting to go into it, so I'm in no position to judge you.~ */ GOTO 20
  IF ~~ THEN REPLY #75829 /* ~Your servant tried and failed to turn us away. Now stand aside and let us be about our business.~ */ GOTO 26
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #75830 /* ~So you would enter it, though you know what awaits you?~ [OH75830] */
  IF ~~ THEN REPLY #75831 /* ~I would.~ */ GOTO 22
  IF ~~ THEN REPLY #75832 /* ~The gods alone know what awaits me, but yes, I am going there. Can you help?~ */ GOTO 21
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75833 /* ~Oh, I will enter it—but not before you find what awaits you.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75833 /* ~Oh, I will enter it—but not before you find what awaits you.~ */ EXTERN ~DORNJ~ 515
END

IF ~~ THEN BEGIN 21 // from: 19.0 20.1 24.0
  SAY #75834 /* ~If you cannot be swayed from your course, I'll help ye.~ [OH75834] */
  IF ~~ THEN REPLY #75835 /* ~My path is chosen.~ */ GOTO 22
  IF ~~ THEN REPLY #75836 /* ~Uhh, let me get back to you on that, all right?~ */ EXIT
  IF ~~ THEN REPLY #75837 /* ~A wise choice.~ */ GOTO 28
END

IF ~~ THEN BEGIN 22 // from: 20.0 21.0
  SAY #75838 /* ~So be it.~ [OH75838] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 23 // from: 2.3 4.2 7.2 20.2 25.0
  SAY #75840 /* ~Worms will dine upon your flesh! The crows will feast upon your bones!~ [OH75840] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdtread",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 18.1
  SAY #75841 /* ~Yet ye fought to enter it.~ [OH75841] */
  IF ~~ THEN REPLY #75842 /* ~All right, you've got me there. ~ */ GOTO 21
  IF ~~ THEN REPLY #75843 /* ~The gorge holds something I desire. Nothing will steer me from my path.~ */ GOTO 26
  IF ~~ THEN REPLY #75844 /* ~And will continue to do so. A question: If a dryad falls in the forest with no one there to hear, does she truly make a sound?~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.2
  SAY #75845 /* ~I don't understand.~ [OH75845] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75846 /* ~Eh, it matters not. I am here, and I will hear your screams.~ */ GOTO 23
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75846 /* ~Eh, it matters not. I am here, and I will hear your screams.~ */ EXTERN ~DORNJ~ 516
END

IF ~~ THEN BEGIN 26 // from: 18.2 19.2 24.1
  SAY #75848 /* ~You reek of violence and death, <PRO_GIRLBOY>. If you want more of it, I'll gladly let ye pass. More, even—I'll help you into the gorge. Given your taste, you should find it most accommodating.~ [OH75848] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 45.1 45.2
  SAY #75849 /* ~I can help you with that.~ [OH75849] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 12.0 15.0 15.1 21.2 26.0 27.0 32.0 63.0
  SAY #75850 /* ~Simply step upon this branch and the great tree will deliver you to your fate.~ [OH75850] */
  IF ~~ THEN DO ~AddJournalEntry(91334,INFO)
StartCutSceneMode()
StartCutScene("ohdcut11")
~ EXIT
END

IF ~  GlobalGT("OHD_YARROW_START","LOCALS",0)
!AreaCheck("oh5200")
~ THEN BEGIN 29 // from:
  SAY #75852 /* ~Why have you returned here, <PRO_RACE>?~ [OH75852] */
  IF ~~ THEN REPLY #75853 /* ~I would enter the gorge.~ */ GOTO 30
  IF ~~ THEN REPLY #75854 /* ~Just passing by.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #75855 /* ~To what end? ~ [OH75855] */
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75856 /* ~There's a circle of summoning in the tree that my friend has need of.~ */ EXTERN ~DORNJ~ 517
  IF ~~ THEN REPLY #75857 /* ~Whatever's within the gorge is poisoning the land. For the greater good, it must be dealt with.~ */ GOTO 33
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75858 /* ~Fortune, glory, you know. The usual stuff.~ */ GOTO 37
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75858 /* ~Fortune, glory, you know. The usual stuff.~ */ EXTERN ~DORNJ~ 520
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75859 /* ~To your end and beyond, if you fail to assist me.~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75859 /* ~To your end and beyond, if you fail to assist me.~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 31 // from:
  SAY #75862 /* ~Stay your hand, noble Treadsoft. I'll not see ye die today.~ [OH75862] */
  IF ~~ THEN REPLY #75863 /* ~Listen to your mistress, halfling. ~ */ GOTO 32
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75864 /* ~I wouldn't be so sure of that.~ */ EXTERN ~DORNJ~ 518
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #75865 /* ~You stink of blood and horror, half-orc. I'll not stand in your way—in fact, I'll help you into the gorge. I'm sure you'll find it most accommodating.~ [OH75865] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 33 // from: 30.1
  SAY #75867 /* ~Truly?~ [OH75867] */
  IF ~~ THEN REPLY #75868 /* ~Why would I lie?~ */ GOTO 38
  IF ~~ THEN REPLY #75869 /* ~What other reason could there be to venture into so grim a place?~ */ GOTO 38
  IF ~~ THEN REPLY #75870 /* ~Nah, not really. But it sounded good for a second there, didn't it?~ */ GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.2
  SAY #75871 /* ~Deceiver! Why are you here, truly?~ [OH75871] */
  IF ~  InPartyAllowDead("DORN")
~ THEN REPLY #75872 /* ~We need the circle of summoning within the tree.~ */ GOTO 37
  IF ~  !InPartyAllowDead("DORN")
~ THEN REPLY #75873 /* ~Therein lies a tale. A lengthy tale that's really too depressing to get into. Boy meets girl, boy loses girl, boy and girl get cut down by sadistic half-orc, you get the picture.~ */ GOTO 37
  IF ~~ THEN REPLY #75874 /* ~Fortune and glory. Mostly fortune. It's hard to imagine there being much glory to be found in so dismal a place.~ */ GOTO 39
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75875 /* ~You'll die without ever knowing.~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75875 /* ~You'll die without ever knowing.~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 35 // from: 30.4 34.3 44.3 46.2 48.2
  SAY #75878 /* ~Die that the great tree might live!~ [OH75878] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdtread",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 36 // from:
  SAY #75880 /* ~Anything that threatens the tree is my concern.~ [OH75880] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 30.2 34.0 34.1 36.0
  SAY #75881 /* ~You make light of the danger, but there is nothing funny about the gorge.~ [OH75881] */
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75882 /* ~I beg to differ. There's something funny in everything. Take my friend Dorn here, for instance. Just two days ago, he ate a jester. Now he jingles when he passes wind.~ */ EXTERN ~DORNJ~ 522
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75883 /* ~I believe there's something funny about everything. More often than not, it's a smell, which is regrettable.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 33.0 33.1 37.1
  SAY #75885 /* ~I do not pretend to understand the intricacies of the mortal mind.~ [OH75885] */
  IF ~~ THEN REPLY #75886 /* ~Let me put you at your ease, then. Our intent is at worst innocuous, with aspirations toward the noble. We're here to help.~ */ GOTO 41
END

IF ~~ THEN BEGIN 39 // from: 34.2
  SAY #75887 /* ~Neither fortune nor glory await those who enter the gorge. Only death and destruction.~ [OH75887] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 40 // from:
  SAY #75888 /* ~You'll smile forever when the flesh has fallen from your skull. Only death awaits those who enter the gorge.~ [OH75888] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 38.0
  SAY #75889 /* ~I want to believe you, <CHARNAME>. Desperately.~ [OH75889] */
  IF ~~ THEN GOTO 43
END

IF ~~ THEN BEGIN 42 // from: 39.0 40.0
  SAY #75890 /* ~It was not always so. Once my tree was mighty, a lord of the forest.~ [OH75890] */
  IF ~~ THEN REPLY #75891 /* ~How the mighty have fallen.~ */ GOTO 43
  IF ~~ THEN REPLY #75892 /* ~By the gods. What happened?~ */ GOTO 52
  IF ~~ THEN REPLY #75893 /* ~Your mighty lord has become a withered husk.~ */ GOTO 44
  IF ~~ THEN REPLY #75894 /* ~I sense a story here. So I'll be going now.~ */ EXIT
END

IF ~~ THEN BEGIN 43 // from: 41.0 42.0
  SAY #75895 /* ~The tree has not fallen—not yet. We are bent, it and I, but we are not broken. How much longer I'll be able to say that, I don't know.~ [OH75895] */
  IF ~~ THEN REPLY #75896 /* ~Perhaps we can help restore you and your tree to your former state.~ */ GOTO 46
  IF ~~ THEN REPLY #75897 /* ~What happened?~ */ GOTO 52
  IF ~~ THEN REPLY #75898 /* ~Not much longer now, I think. You and the oak are both fit only for burning.~ */ GOTO 48
END

IF ~~ THEN BEGIN 44 // from: 42.2
  SAY #75912 /* ~In the fullness of time, there are few things that don't age and die. That's nature's way. But what happened to my noble tree is anything but natural.~ [OH75912] */
  IF ~~ THEN REPLY #75913 /* ~What is the source of such diabolical change?~ */ GOTO 52
  IF ~~ THEN REPLY #75914 /* ~Any more of this story and I'm the one who'll age and die.~ */ GOTO 45
  IF ~~ THEN REPLY #75915 /* ~Aging and dying are bad enough on their own. To age and die UNnaturally? A cruel jest of the gods.~ */ GOTO 49
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75916 /* ~Take heart, tree-hag. Your days of suffering near their end. Dorn here shall put you out of your misery.~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75916 /* ~Take heart, tree-hag. Your days of suffering near their end. Dorn here shall put you out of your misery.~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 45 // from: 44.1
  SAY #75917 /* ~Does my tale bore you, <PRO_RACE>? Perhaps I should embellish it with dragons and courtesans for your benefit.~ [OH75917] */
  IF ~~ THEN REPLY #75918 /* ~That's all right, I'm not sticking around to hear any more of it.~ */ EXIT
  IF ~~ THEN REPLY #75919 /* ~I'm just anxious to see it finished. I know the tale won't end until I enter the gorge.~ */ GOTO 27
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #75920 /* ~Hey, I've heard that one before.~ */ GOTO 27
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #75920 /* ~Hey, I've heard that one before.~ */ EXTERN ~NEERAJ~ 16
END

IF ~~ THEN BEGIN 46 // from: 43.0
  SAY #75922 /* ~Many have thought as much. None have returned from the gorge. I no longer have the strength to hope. It takes everything I have just to keep myself going from day to day.~ [OH75922] */
  IF ~~ THEN REPLY #75923 /* ~That will change soon, I promise you.~ */ GOTO 47
  IF ~~ THEN REPLY #75924 /* ~I feel the same way before my morning ale. Tell me, what is the nature of the blight that struck your tree?~ */ GOTO 52
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75925 /* ~Take heart, crone. Your suffering is at an end.~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75925 /* ~Take heart, crone. Your suffering is at an end.~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 47 // from: 46.0 50.0
  SAY #75926 /* ~A hollow promise.~ [OH75926] */
  IF ~~ THEN REPLY #75927 /* ~I speak only the truth. You'll see. Tell us, what happened to you? And how can things be reversed?~ */ GOTO 52
END

IF ~~ THEN BEGIN 48 // from: 43.2
  SAY #75928 /* ~Were it not for the creature that stalks the gorge, I'd light the torch myself.~ [OH75928] */
  IF ~~ THEN REPLY #75929 /* ~What is this creature you speak of?~ */ GOTO 52
  IF ~~ THEN REPLY #75930 /* ~A little extreme. Maybe you could let us try and help first?~ */ GOTO 50
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75931 /* ~I will spare you the effort.~ */ GOTO 35
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75931 /* ~I will spare you the effort.~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 49 // from: 44.2
  SAY #75943 /* ~There is nothing divine in our suffering. Quite the opposite, in fact.~ [OH75943] */
  IF ~~ THEN GOTO 52
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #75944 /* ~Many have tried. All have failed. I cannot bring myself to hope that you will be any different.~ [OH75944] */
  IF ~~ THEN REPLY #75945 /* ~It'll be different this time, I promise you.~ */ GOTO 47
  IF ~~ THEN REPLY #75946 /* ~I don't ask you to hope—only to hang on a little longer. Give us a chance to do what we can.~ */ GOTO 51
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75947 /* ~Take heart, crone. Your suffering is at an end. Dorn?~ */ EXTERN ~DORNJ~ 519
END

IF ~~ THEN BEGIN 51 // from: 50.1
  SAY #75948 /* ~With each passing day, I grow more weak while the foul thing within the gorge gains strength. I'll let go of life neither easily nor gracefully, but I do not know how much longer I have.~ [OH75948] */
  IF ~~ THEN REPLY #75949 /* ~Then we must act quickly. Tell me, what is the nature of the monster within the gorge?~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 42.1 43.1 44.0 46.1 47.0 48.0 49.0 51.0
  SAY #75952 /* ~A druid—Vernus was his name—sought to create a portal into the Beastlands. He failed. Instead of the Beastlands, he created an opening into the Abyss. The druid closed the portal, but it was too late—a tanar'ri had already escaped its infernal prison.~ [OH75952] */
  IF ~~ THEN REPLY #75953 /* ~And it remains in the gorge? Why?~ */ GOTO 54
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75954 /* ~"It escaped its infernal prison." Perhaps you could learn something from this tanar'ri, Dorn.~ */ EXTERN ~DORNJ~ 532
  IF ~~ THEN REPLY #75955 /* ~I assume he paid the price for his foolishness.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.2
  SAY #75956 /* ~His body lays tangled in the roots of the great tree.~ [OH75956] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN GOTO 54
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 533
END

IF ~~ THEN BEGIN 54 // from: 52.0 53.0
  SAY #75957 /* ~The demon is too dangerous to be allowed to roam free. I and the tree contain it within the gorge, but it has taken a heavy toll.~ [OH75957] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 55 // from:
  SAY #75963 /* ~Your arrogance will be your undoing, half-orc.~ [OH75963] */
  IF ~~ THEN REPLY #75964 /* ~Don't think of it as arrogance. Think of it as aggressive optimism.~ */ GOTO 56
  IF ~~ THEN REPLY #75965 /* ~His arrogance? Nah. It's his mindless pursuit of power that's the problem.~ */ EXTERN ~DORNJ~ 536
  IF ~~ THEN REPLY #75966 /* ~And your tongue is yours, dryad.~ */ EXTERN ~DORNJ~ 535
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #75967 /* ~I think of it as foolishness. The kind of foolishness that's cost countless others before you their lives.~ [OH75967] */
  IF ~~ THEN EXTERN ~DORNJ~ 534
END

IF ~~ THEN BEGIN 57 // from:
  SAY #75970 /* ~Hold, Treadsoft. I like this rabble no more than you, but my time runs short and our options are limited.~ [OH75970] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 58 // from:
  SAY #76004 /* ~A noble sentiment, <PRO_RACE>, but such sentiments rarely survive the reality of the gorge.~ [OH76004] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 59 // from:
  SAY #76013 /* ~Capriciousness will serve you ill in the gorge.~ [OH76013] */
  IF ~~ THEN REPLY #76014 /* ~It's not served me that well outside the gorge, but it is what it is. You were telling us about a tanar'ri, I believe?~ */ GOTO 61
END

IF ~~ THEN BEGIN 60 // from:
  SAY #76025 /* ~I care not for your tone, but you may be my final chance to see the demon that afflicts us destroyed.~ [OH76025] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 54.0 57.0 59.0 60.0
  SAY #76036 /* ~Both I and my tree are dying. We hold the tanar'ri within the gorge at the cost of our own lives. Its malign influence is a disease, eating away at our bodies from within.~ [OH76036] */
  IF ~~ THEN REPLY #76037 /* ~Well then, we shall have to cure the disease.~ */ GOTO 62
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76038 /* ~We'll get to the root of this problem. Root? Get it?~ */ GOTO 89
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76038 /* ~We'll get to the root of this problem. Root? Get it?~ */ EXTERN ~DORNJ~ 562
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76039 /* ~Better a quick death in battle than a slow crawl to an ignominious end.~ */ GOTO 64
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76039 /* ~Better a quick death in battle than a slow crawl to an ignominious end.~ */ EXTERN ~DORNJ~ 563
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #76040 /* ~Bold words. But words will serve you ill against a tanar'ri.~ [OH76040] */
  IF ~~ THEN REPLY #76041 /* ~Rest assured, I'll have more than words to offer the demon. What more can you tell us of the gorge?~ */ GOTO 69
  IF ~~ THEN REPLY #76042 /* ~Words are the least I'll have to offer the demon. Can you help us get into the gorge?~ */ GOTO 89
  IF ~~ THEN REPLY #76043 /* ~The tanar'ri will fall, like all who oppose me.~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.2
  SAY #76044 /* ~You reek of violence and death, <PRO_RACE>. If you want more of it, I'll help you into the gorge. Given your taste, you should find it most accommodating.~ [OH76044] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 64 // from: 61.3
  SAY #76046 /* ~Life is a gift. I'll hold on to it as long as I may.~ [OH76046] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN GOTO 69
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 563
END

IF ~~ THEN BEGIN 65 // from:
  SAY #76051 /* ~The circle of summoning lies within the great tree's bole. My advice to you is to go there as quickly as possible. The rest of the gorge holds naught but death.~ [OH76051] */
  IF ~~ THEN REPLY #76052 /* ~Pray continue.~ */ GOTO 69
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76053 /* ~Who named this place "Resurrection Gorge"? 'Tis an ill fit for the reality within.~ */ EXTERN ~DORNJ~ 566
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76054 /* ~My hands hold naught but death for any that would stand against me.~ */ EXTERN ~DORNJ~ 568
END

IF ~~ THEN BEGIN 66 // from:
  SAY #76059 /* ~You'll find it difficult to enter the gorge without my help.~ [OH76059] */
  IF ~~ THEN REPLY #76060 /* ~If there's one thing I try to avoid, it's difficulties. What more can you tell us of the gorge?~ */ GOTO 69
  IF ~~ THEN REPLY #76061 /* ~The fact that we're here should tell you we're not accustomed to doing things the easy way. ~ */ GOTO 67
  IF ~  Range("OHDTREAD",30)
!StateCheck("OHDTREAD",CD_STATE_NOTVALID)
~ THEN REPLY #76062 /* ~You'll find it difficult to breathe without any lungs.~ */ EXTERN ~OHDTREAD~ 10
END

IF ~~ THEN BEGIN 67 // from: 66.1
  SAY #76063 /* ~I didn't say your way would be easy—far from it. But without me, you'll find your task nigh impossible.~ [OH76063] */
  IF ~~ THEN REPLY #76064 /* ~Will you help us, then?~ */ GOTO 76
END

IF ~~ THEN BEGIN 68 // from:
  SAY #76069 /* ~Bold words. I hope you have the strength to back them up.~ [OH76069] */
  IF ~~ THEN REPLY #76070 /* ~Let there be no doubt as to our strength, dryad.~ */ EXTERN ~DORNJ~ 569
END

IF ~~ THEN BEGIN 69 // from: 58.0 62.0 64.0 65.0 66.0
  SAY #76072 /* ~At the base of the great tree are the remains of those who came before you. But there is no rest, no peace to be found in death, not in the gorge. Beware the bones of your predecessors lest yours join them.~ [OH76072] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN GOTO 71
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 570
END

IF ~~ THEN BEGIN 70 // from:
  SAY #76077 /* ~Then you may well join them.~ [OH76077] */
  IF ~~ THEN REPLY #76078 /* ~We shall see. Is that all you can tell us of what the gorge holds?~ */ GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 69.0 70.0
  SAY #76092 /* ~Countless creatures make their home in the sunless southeast corner of the gorge. What isn't covered in fungi is streaked in slime, and vile creatures burrow beneath the earth. A veritable swarm of ankhegs hibernate beneath the soil—waking them would be ill-advised.~ [OH76092] */
  IF ~~ THEN GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #76093 /* ~A clutch of faerie dragons nest in the northeast. If you encounter them, ask for the Great and Magnificent Filbert. He's the most sociable of the bunch and may be willing to assist you. In any event, I'm sure he'd be glad for the company.~ [OH76093] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #76094 /* ~As clean water still feeds the great tree, I can only assume my nereid friend Winterbrook yet lives. She guards a waterfall in the southwest corner of the gorge. She may be able to assist you in your quest, but be warned—her time in the gorge has changed her. She was always fickle; when last we spoke, she barely knew her own mind. I fear for what's become of her.~ [OH76094] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0
  SAY #76095 /* ~At all times, you must be wary of the tanar'ri. It strikes without warning or mercy, its ebon blade cutting down all in its path.~ [OH76095] */
  IF ~~ THEN GOTO 77
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 577
END

IF ~~ THEN BEGIN 75 // from:
  SAY #76097 /* ~The blade or yer death, one or the other.~ [OH76097] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 67.0
  SAY #76098 /* ~I'll help you only because you offer the slimmest hope that you'll be able to help me.~ [OH76098] */
  IF ~~ THEN GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 14.0 22.0 74.0 75.0 76.0
  SAY #76099 /* ~Know this: Once you enter the gorge, there will be no escape, not until the tanar'ri is slain. Vernus opened a portal; the demon slipped through, and you see the result before you. I will not make the same mistake.~ [OH76099] */
  IF ~~ THEN REPLY #76100 /* ~I would never leave the job unfinished.~ */ GOTO 81
  IF ~~ THEN REPLY #76101 /* ~I once stayed at a hostel where you could check out any time you liked, but you could never leave.~ */ GOTO 78
  IF ~~ THEN REPLY #76102 /* ~You would sacrifice us?~ */ GOTO 82
END

IF ~~ THEN BEGIN 78 // from: 77.1
  SAY #76103 /* ~Yet you must have escaped.~ [OH76103] */
  IF ~~ THEN REPLY #76104 /* ~I escaped the fire that burnt the place to the ground.~ */ GOTO 80
  IF ~~ THEN REPLY #76105 /* ~It was a metaphor, Yarrow. The hostel is life. You see?~ */ GOTO 79
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76106 /* ~No hostel can hold <CHARNAME>. Nor do I fear Resurrection Gorge.~ */ EXTERN ~DORNJ~ 578
END

IF ~~ THEN BEGIN 79 // from: 78.1
  SAY #76107 /* ~I must admit I don't.~ [OH76107] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76108 /* ~...Yeah. Me neither. It made sense when the bard explained it, but I was pretty drunk by that point.~ */ GOTO 89
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76108 /* ~...Yeah. Me neither. It made sense when the bard explained it, but I was pretty drunk by that point.~ */ EXTERN ~DORNJ~ 578
END

IF ~~ THEN BEGIN 80 // from: 78.0
  SAY #76110 /* ~Play with fire in the gorge, and all will burn. You'll find the circle of little use to you then.~ [OH76110] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76111 /* ~I wasn't suggesting anything, Yarrow. You asked how I escaped the hostel; I told you.~ */ GOTO 81
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76111 /* ~I wasn't suggesting anything, Yarrow. You asked how I escaped the hostel; I told you.~ */ EXTERN ~DORNJ~ 579
END

IF ~~ THEN BEGIN 81 // from: 77.0 80.0 82.3 87.0 90.0 91.1
  SAY #76113 /* ~Very well.~ [OH76113] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 82 // from: 77.2
  SAY #76114 /* ~Your loss is hardly a sacrifice. Consider what I've lost already, limiting the demon's damage to the gorge.~ [OH76114] */
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76115 /* ~You put your life on the line to contain the evil. We can do no less to destroy it.~ */ EXTERN ~DORNJ~ 582
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76116 /* ~It's nice to know where we stand in the scheme of things. Wait, no, it isn't.~ */ EXTERN ~DORNJ~ 579
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76117 /* ~I admire the singular focus of your obsession. You are not so different from Dorn and me.~ */ GOTO 83
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76118 /* ~Ice water runs through your veins. I admire the singular focus of your obsession. But the time for talk is over; I would enter the gorge.~ */ GOTO 81
END

IF ~~ THEN BEGIN 83 // from: 82.2
  SAY #76119 /* ~Don't compare me to the half-orc. His motives are clearly selfish.~ [OH76119] */
  IF ~~ THEN EXTERN ~DORNJ~ 580
END

IF ~~ THEN BEGIN 84 // from:
  SAY #76129 /* ~Through all the years of my affliction, Treadsoft has stood at my side, loyal and true. He has only my interests at heart, and so I must take his advice. I'm sorry, but I will not allow you to enter the gorge.~ [OH76129] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdtread",Enemy())
~ EXIT
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORNJ~ 581
END

IF ~~ THEN BEGIN 85 // from:
  SAY #76130 /* ~Treadsoft, you are a loyal and true friend. I understand your reluctance—indeed, I share it. But this motley assortment may be our last hope to see the tanar'ri destroyed.~ [OH76130] */
  IF ~~ THEN EXTERN ~OHDTREAD~ 14
END

IF ~~ THEN BEGIN 86 // from:
  SAY #76133 /* ~I don't like it either. But we're out of options!~ [OH76133] */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 87 // from:
  SAY #76153 /* ~For all our sakes, I hope you're right. Are you ready to enter the gorge now?~ [OH76153] */
  IF ~~ THEN REPLY #76154 /* ~Yes.~ */ GOTO 81
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76155 /* ~Not really.~ */ GOTO 91
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76155 /* ~Not really.~ */ EXTERN ~DORNJ~ 579
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76156 /* ~No.~ */ EXIT
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76156 /* ~No.~ */ EXTERN ~DORNJ~ 586
END

IF ~~ THEN BEGIN 88 // from:
  SAY #76178 /* ~I can help you with that.~ [OH76178] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 61.1 62.1 79.0 81.0 88.0
  SAY #76179 /* ~Simply step upon the branch and the great tree will deliver you to your fate.~ [OH76179] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHDCUT11")
~ EXIT
END

IF ~~ THEN BEGIN 90 // from: 86.0
  SAY #76180 /* ~Are you ready to enter the gorge, <CHARNAME>?~ [OH76180] */
  IF ~~ THEN REPLY #76154 /* ~Yes.~ */ GOTO 81
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76155 /* ~Not really.~ */ GOTO 91
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76155 /* ~Not really.~ */ EXTERN ~DORNJ~ 579
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #76156 /* ~No.~ */ EXIT
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #76156 /* ~No.~ */ EXTERN ~DORNJ~ 586
END

IF ~~ THEN BEGIN 91 // from: 87.1 90.1
  SAY #76182 /* ~I understand. It's not a decision to be made lightly.~ [OH76182] */
  IF ~~ THEN REPLY #76183 /* ~I'll need to think on this.~ */ EXIT
  IF ~~ THEN REPLY #76184 /* ~I've come this far. It'd be a shame to turn back now...~ */ GOTO 81
END

IF ~  Global("OHD_Yarrow_init","oh5200",1)
~ THEN BEGIN 92 // from:
  SAY #77184 /* ~When I first saw you, I'll admit I had doubts about you, <CHARNAME>. But in slaying the glabrezu, you have done Resurrection Gorge a great service.~ [OH77184] */
  IF ~~ THEN REPLY #77185 /* ~All in a day's work, madam.~ */ DO ~SetGlobal("OHD_Yarrow_init","oh5200",2)
~ GOTO 96
  IF ~  OR(2)
Global("OHD_END_REWARD","GLOBAL",1)
!IfValidForPartyDialogue("dorn")
~ THEN REPLY #77186 /* ~Great. Now get me the hell out of here.~ */ DO ~SetGlobal("OHD_Yarrow_init","oh5200",2)
~ GOTO 95
  IF ~  !Global("OHD_END_REWARD","GLOBAL",1)
IfValidForPartyDialogue("dorn")
~ THEN REPLY #77186 /* ~Great. Now get me the hell out of here.~ */ DO ~SetGlobal("OHD_Yarrow_init","oh5200",2)
~ EXTERN ~DORNJ~ 721
  IF ~  OR(2)
Global("OHD_END_REWARD","GLOBAL",1)
!IfValidForPartyDialogue("dorn")
~ THEN REPLY #77187 /* ~The gorge means nothing to me. Slaying the glabrezu was its own reward.~ */ DO ~SetGlobal("OHD_Yarrow_init","oh5200",2)
~ GOTO 94
  IF ~  !Global("OHD_END_REWARD","GLOBAL",1)
IfValidForPartyDialogue("dorn")
~ THEN REPLY #77187 /* ~The gorge means nothing to me. Slaying the glabrezu was its own reward.~ */ DO ~SetGlobal("OHD_Yarrow_init","oh5200",2)
~ EXTERN ~DORNJ~ 723
END

IF ~~ THEN BEGIN 93 // from: 96.0
  SAY #77191 /* ~As you wish. Take this acorn. When you are ready to depart, use it to summon me.~ [OH77191] */
  IF ~~ THEN DO ~GiveItemCreate("ohdacorn",Player1,100,1,1)
AddJournalEntry(92462,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 94 // from: 92.3
  SAY #77193 /* ~Be that as it may, you still have my thanks. Now, at last, the great tree can begin to heal itself and the gorge.~ [OH77193] */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 92.1 96.1
  SAY #77194 /* ~Nothing would make me happier.~ [OH77194] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHDCUT13")
~ EXIT
END

IF ~~ THEN BEGIN 96 // from: 92.0 94.0
  SAY #77195 /* ~While Xachrimos lived, I had no choice but to keep all who entered the gorge contained within it. With the demon gone, you are free to leave whenever you want.~ [OH77195] */
  IF ~~ THEN REPLY #77196 /* ~I don't think we'll be much longer, but there's still some business I need to attend to down here.~ */ GOTO 93
  IF ~  OR(2)
Global("OHD_END_REWARD","GLOBAL",1)
!IfValidForPartyDialogue("dorn")
~ THEN REPLY #77197 /* ~Why are we still talking? Get me out of this place.~ */ GOTO 95
  IF ~  !Global("OHD_END_REWARD","GLOBAL",1)
IfValidForPartyDialogue("dorn")
~ THEN REPLY #77197 /* ~Why are we still talking? Get me out of this place.~ */ EXTERN ~DORNJ~ 721
  IF ~~ THEN REPLY #77198 /* ~I will leave this place when I'm sure it holds nothing more of value to me.~ */ GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.3
  SAY #77199 /* ~Even with Xachrimos gone, you'll not find the gorge a welcoming place. But do as you will. Take this acorn; when you're ready to leave, use it to summon me.~ [OH77199] */
  IF ~~ THEN DO ~GiveItemCreate("ohdacorn",Player1,100,1,1)
AddJournalEntry(92462,INFO)
EscapeArea()
~ EXIT
END

IF ~  Global("Summoned","LOCALS",1)
~ THEN BEGIN 98 // from:
  SAY #77200 /* ~So, <CHARNAME>, you're ready to take your leave of Resurrection Gorge?~ [OH77200] */
  IF ~~ THEN REPLY #77201 /* ~Yes. I've seen enough of this place.~ */ DO ~SetGlobal("ohd_summon_yarrow","oh5200",2)
~ GOTO 99
  IF ~~ THEN REPLY #77202 /* ~Not really, no. I was just checking to make sure you'd actually come.~ */ DO ~SetGlobal("ohd_summon_yarrow","oh5200",2)
~ GOTO 100
  IF ~~ THEN REPLY #77203 /* ~I'll leave the gorge on my own time, dryad.~ */ DO ~SetGlobal("ohd_summon_yarrow","oh5200",2)
~ GOTO 102
END

IF ~~ THEN BEGIN 99 // from: 98.0 100.0 102.0
  SAY #77204 /* ~As you wish.~ [OH77204] */
  IF ~~ THEN DO ~SetGlobal("Summoned","LOCALS",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("ohdcut13")
~ EXIT
END

IF ~~ THEN BEGIN 100 // from: 98.1
  SAY #77205 /* ~I have come, as you can plainly see. Did I waste my time and energy, or do you wish to leave the gorge?~ [OH77205] */
  IF ~~ THEN REPLY #77206 /* ~I'd hate to have wasted your time. Please, get me out of here.~ */ GOTO 99
  IF ~~ THEN REPLY #77207 /* ~I'm staying.~ */ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.1 102.1
  SAY #77208 /* ~Very well. I'll see you again when you're prepared to go.~ [OH77208] */
  IF ~~ THEN DO ~SetGlobal("Summoned","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 102 // from: 98.2
  SAY #77209 /* ~And is this the time you choose?~ [OH77209] */
  IF ~~ THEN REPLY #77210 /* ~It is.~ */ GOTO 99
  IF ~~ THEN REPLY #77211 /* ~Not yet.~ */ GOTO 101
END
