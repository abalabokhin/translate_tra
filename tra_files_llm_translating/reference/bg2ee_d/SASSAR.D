// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SASSAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SASSAR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #21876 /* ~Mmph, be wary, my friends. Someone has come before us; I can sense it!~ [SASSAR02] */
  IF ~~ THEN REPLY #21877 /* ~More of you with no eyes! Are you followers of the Unseeing Eye, then?~ */ DO ~SetGlobal("TalkedToSassar","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #21878 /* ~Do not excite yourselves. I am here to retrieve this rod for your god.~ */ DO ~SetGlobal("TalkedToSassar","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #21879 /* ~More cultists? I'll end your existence here and now!~ */ DO ~SetGlobal("TalkedToSassar","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0 3.1 21.0
  SAY #21842 /* ~No, my <PRO_LADYLORD>, we are not. Or perhaps it is more correct to say that we are worshippers no longer. What brings you to this place?~ */
  IF ~~ THEN REPLY #21880 /* ~First, tell me what you mean when you say you are no longer worshippers?~ */ GOTO 4
  IF ~~ THEN REPLY #21881 /* ~The church has bid me investigate the cult, but I also seek a rod from below.~ */ GOTO 2
  IF ~~ THEN REPLY #21882 /* ~What I am about here is my business.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 5.0 6.0
  SAY #21883 /* ~No! You must not do this! You cannot give the rod to the beholder, my <PRO_LADYLORD>! It is an artifact of immense power!~ */
  IF ~~ THEN REPLY #21885 /* ~But your eyes are gone. Why do you say this if you are servants of the cult?~ */ GOTO 1
  IF ~~ THEN REPLY #21886 /* ~Why not? What do you know about this rod?~ */ GOTO 7
  IF ~~ THEN REPLY #21887 /* ~I'll do as I like, fools. Leave me be.~ */ GOTO 10
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21888 /* ~Wait! Stay your sword! We are no longer followers of the Unseeing Eye! We beg your mercy, my <PRO_LADYLORD>!~ */
  IF ~~ THEN REPLY #21893 /* ~What are you doing here if you are no longer members of the beholder cult?~ */ GOTO 4
  IF ~~ THEN REPLY #21894 /* ~I'll not harm you then, so long as you are not followers of that cult.~ */ GOTO 1
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")~ THEN REPLY #21896 /* ~I don't believe you! Prepare to die!~ */ GOTO 11
  IF ~IsValidForPartyDialog("Keldorn")~ THEN REPLY #50102 /* ~I don't believe you! Prepare to die!~ */ EXTERN ~KELDORJ~ 165
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN REPLY #50103 /* ~I don't believe you! Prepare to die!~ */ EXTERN ~JAHEIRAJ~ 426
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0 12.0 21.1
  SAY #21897 /* ~My name is Sassar. I was once the One God's high priest. When I discovered the true depth of his evil, I escaped and met up with others who had left the cult.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #21900 /* ~We tried to stop the beholder, but we have lost the senses he gifted to us for taking our eyes. We are truly blind, stumbling in our efforts to stop this evil!~ */
  IF ~~ THEN REPLY #21902 /* ~I am here for the same purpose, though I must retrieve a rod from below first.~ */ GOTO 2
  IF ~~ THEN REPLY #21903 /* ~Just how were you planning on stopping the beholder?~ */ GOTO 7
  IF ~~ THEN REPLY #21904 /* ~That's very nice, but I have business to attend to.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.2 5.2 12.2 21.2
  SAY #21908 /* ~As you wish, my <PRO_LADYLORD>. There is little we could do to stop you. I pray your task is not to retrieve the rod from below only to give it to the beholder!~ */
  IF ~~ THEN REPLY #21910 /* ~And if I were here to do just that?~ */ GOTO 2
  IF ~~ THEN REPLY #21911 /* ~I may get the rod, but that doesn't mean I'm going to give it to the beholder.~ */ GOTO 12
  IF ~PartyHasItem("MISC5A")~ THEN REPLY #37737 /* ~I have already retrieved the rod from below, in fact.~ */ GOTO 37
  IF ~~ THEN REPLY #21913 /* ~Out of my way. As I said, I'll do as I wish.~ */ GOTO 13
END

IF ~~ THEN BEGIN 7 // from: 2.1 5.1 12.1
  SAY #21916 /* ~When I was the high priest for the Unseeing Eye, I discovered that its purpose for coming here was to gain the powerful artifact below.~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 8 // from: 32.0
  SAY #21918 /* ~It is protected against intrusion by powerful magic and beasts that live in the caverns. Many of the beholder's followers have perished trying to retrieve it.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #21924 /* ~I know, my <PRO_LADYLORD>, that the beholder has the other half of the rod! If he were to acquire this half, he would be capable of wreaking terrible destruction!~ */
  IF ~~ THEN REPLY #21932 /* ~If this is true, then the cult must be destroyed. I shall not retrieve the rod.~ */ GOTO 14
  IF ~~ THEN REPLY #21934 /* ~What have you done here if you can't stop the beholder from trying to get the rod?~ */ GOTO 15
END

IF ~~ THEN BEGIN 10 // from: 2.2
  SAY #21929 /* ~We are but blind men now, and can do nothing to stop you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 3.2 21.3
  SAY #22131 /* ~Run, my brothers! Save yourselves!~ */
  IF ~~ THEN DO ~ActionOverride("Garuk",EscapeArea())
ActionOverride("Zaelas",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.1
  SAY #22132 /* ~Would you do this? The beholder is a creature of great power and must be stopped! Listen to my plan, my friend, and we may have a chance at stopping him!~ */
  IF ~~ THEN REPLY #22133 /* ~First, tell me who you are and what you are doing here.~ */ GOTO 4
  IF ~~ THEN REPLY #22134 /* ~Very well... what is your plan?~ */ GOTO 7
  IF ~~ THEN REPLY #22135 /* ~I have my own plans... Out of my way.~ */ GOTO 6
END

IF ~~ THEN BEGIN 13 // from: 6.3 17.2 18.1 37.1 39.1
  SAY #22136 /* ~I... I see, my <PRO_LADYLORD>. Very well.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.0
  SAY #22153 /* ~No, my <PRO_LADYLORD>, the exact opposite is true! If you are able to retrieve this rod, you must do so!~ */
  IF ~~ THEN REPLY #22154 /* ~Why? I thought you said the beholder cannot get ahold of this item?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 9.1 14.0
  SAY #22155 /* ~We tried to get the second half of the rod ourselves, to use its destructive power to defeat the beholder. That is the only way to destroy the creature.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #22156 /* ~The beholder has failed to acquire the rod because the gods have cursed the item. This lets you determine the artifact's true worth... or threat. ~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #22157 /* ~Would you... would you be willing to go below and retrieve the artifact, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #22158 /* ~Can this half of the rod work without the other half?~ */ GOTO 18
  IF ~~ THEN REPLY #22159 /* ~Very well... I will go below and see if I can locate this rod.~ */ GOTO 19
  IF ~~ THEN REPLY #22160 /* ~No. I will be leaving now.~ */ GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #22161 /* ~No, that is true. The beholder's half must be stolen for the power to be used. I know of a way to do this. Retrieve the first half and I shall tell you of it.~ */
  IF ~~ THEN REPLY #22162 /* ~Very well... I shall return as soon as I am able.~ */ GOTO 19
  IF ~~ THEN REPLY #22163 /* ~No, I don't trust you. I shall be on my way.~ */ GOTO 13
END

IF ~~ THEN BEGIN 19 // from: 17.1 18.0
  SAY #22164 /* ~I am most grateful, my <PRO_LADYLORD>. We have tried, but our blindness limits us. This chamber we are in is safe... so long as the sarcophagus is not opened.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 20 // from: 34.0
  SAY #22165 /* ~Be careful in the levels below, and remember that the gods will likely not allow one to take the artifact for themselves for long. Remember that! Godspeed!~ */
  IF ~~ THEN DO ~SetGlobal("SassarJob","GLOBAL",1)~ UNSOLVED_JOURNAL #34420 /* ~Investigate and destroy the cult of the eyeless

I've stumbled across Sassar, who was once the high priest for the beholder until he learned of the creature's true intentions. It has come to this place to recover a piece of a powerful rod that lies in the dungeons below, the match to the piece it already has. Many in the cult have been sent below to make the attempt, and all have apparently failed.

Sassar claims that the gods cursed the rod because of its great power, but he couldn't tell me more. He did say, however, that the only way to destroy the beholder would be to use the rod against it. I must retrieve the part of the rod below, and then Sassar will tell me how to steal the other half from the beholder.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 43 40 36 35 even though they appear after this state */
~Global("SassarJob","GLOBAL",0)
!Dead("UnseeingEye")~ THEN BEGIN 21 // from:
  SAY #22166 /* ~Please do not hurt us, noble one!~ [SASSAR11] */
  IF ~~ THEN REPLY #22167 /* ~You have no eyes... are you members of the Unseeing Eye's flock, then?~ */ GOTO 1
  IF ~~ THEN REPLY #22168 /* ~Who are you, and what are you doing here?~ */ GOTO 4
  IF ~~ THEN REPLY #22169 /* ~I shall leave you be, blind one.~ */ GOTO 6
  IF ~~ THEN REPLY #22170 /* ~Prepare to die!~ */ GOTO 11
  IF ~PartyHasItem("misc5a")
~ THEN REPLY #61244 /* ~I have the rod half. What do you know of it?~ */ GOTO 24
END

IF WEIGHT #6 /* Triggers after states #: 43 40 36 35 even though they appear after this state */
~Global("SassarJob","GLOBAL",1)
!Global("KnowPassword","GLOBAL",1)
!Dead("UnseeingEye")~ THEN BEGIN 22 // from:
  SAY #22171 /* ~I-is that you? Have you returned successful?~ [SASSAR12] */
  IF ~PartyHasItem("MISC5A")
~ THEN REPLY #22175 /* ~Yes... I have half of the rod here with me.~ */ GOTO 24
  IF ~!PartyHasItem("MISC5A")~ THEN REPLY #61241 /* ~No, I have not.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #22176 /* ~Ah... that is sad news, indeed. I urge you to return to the levels below, my <LADYLORD>, as soon as you are able! The beholder must be stopped!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.4 22.0 39.0
  SAY #22178 /* ~Most excellent, my <LADYLORD>! Most wonderful! Let me tell you, then, how the second half of the rod can be acquired.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #22183 /* ~The Unseeing Eye is in a great pit in the center of the cult compound. You cannot enter the pit by the stairs—the beholder's minions would slay you.~ */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #22184 /* ~But you must get into the pit. There is a niche where the beholder stores his treasures... including the rod. There is a safe way to get to that niche. ~ */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #22191 /* ~One of our friends is still in the cult. You must approach him and say the phrase "the eye is blind." He will then know who you are and be able to help you.~ */
  IF ~~ THEN DO ~SetGlobal("KnowPassword","GLOBAL",1)~ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #22195 /* ~You will find him by the Pit of the Faithless... do hurry, my <LADYLORD>! The beholder continues to mesmerize and murder the innocent even as we speak!~ */
  IF ~~ THEN REPLY #22197 /* ~I shall go immediately and locate this man you speak of.~ */ GOTO 29
  IF ~~ THEN REPLY #22198 /* ~No, this is too dangerous!~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #22199 /* ~Praise the gods! I wish you well, my <LADYLORD>! Remember, do not speak to Gaal. If he senses that you have half of the rod, the plan is doomed. Speak only to Tad!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #22200 /* ~Please, my <LADYLORD>... reconsider! The creature must be stopped, and with the piece of the rod, you are the only one who can do it!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Minsc")~ THEN UNSOLVED_JOURNAL #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN UNSOLVED_JOURNAL #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */ EXTERN ~KELDORJ~ 166
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("HaerDalis")~ THEN UNSOLVED_JOURNAL #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */ EXTERN ~HAERDAJ~ 86
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Minsc")~ THEN UNSOLVED_JOURNAL #2028 /* ~Investigate and destroy the cult of the eyeless

Now that I have returned with half of the rod, Sassar has told me of how to steal the other half from the beholder. The beholder lives in a great pit in the cult's temple that cannot be entered directly. I am to find a friend of Sassar's who stands near the Pit of the Faithless and, through him, gain access to a secret entrance to the pit and a niche where the beholder keeps his treasures... including the other half of the rod.~ */ EXTERN ~MINSCJ~ 139
END

IF WEIGHT #7 /* Triggers after states #: 43 40 36 35 even though they appear after this state */
~Dead("UnseeingEye")
!PartyHasItem("MISC5Z")
!PartyHasItem("MISC5C")~ THEN BEGIN 31 // from:
  SAY #22201 /* ~You are a great and wonderful being for what you have done. May the gods smile upon you forever for doing this for that creature.~ [SASSAR13] */
  IF ~~ THEN DO ~ActionOverride("Garuk",EscapeArea())
ActionOverride("Zaelas",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 7.0
  SAY #33153 /* ~It is an item of such destructive power that the gods themselves determined it should not be used again. It was split in two, and this half was secreted here.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 33 // from: 19.0
  SAY #35807 /* ~I would ask that you do not try to open it yourself... I sense great evil from it. And I do wish my brethren and I to remain safe here.~ */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #35808 /* ~Oh, I pray that my god will someday forgive my great trespass and restore my sight!~ */
  IF ~~ THEN GOTO 20
END

IF WEIGHT #1 ~Global("Crypt","AR0202",2)
~ THEN BEGIN 35 // from:
  SAY #35809 /* ~I warned you not to open the sarcophagus! Run, my friends, run!~ [SASSAR07] */
  IF ~~ THEN DO ~SetGlobal("Crypt","AR0202",3)
CreateCreature("BHCRYPT",[1630.569],0)
MoveToPointNoInterrupt([2190.377])
~ EXIT
END

IF WEIGHT #2 ~Global("KnowPassword","GLOBAL",1)
!Dead("UnseeingEye")~ THEN BEGIN 36 // from:
  SAY #37736 /* ~Please... now that you have half of the device, you must go at once and destroy the creature before he kills us all!~ [SASSAR08] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 6.2
  SAY #37738 /* ~It... it is true, I can sense it! Oh, by the mercy of the gods... you must use the artifact to destroy the beholder! You must!~ */
  IF ~~ THEN REPLY #37739 /* ~How do I do that?~ */ GOTO 38
  IF ~~ THEN REPLY #37740 /* ~I have no intention of doing anything of the sort.~ */ GOTO 13
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #37741 /* ~You... must retrieve the second half of the rod. It was split apart long ago by the gods... in order to keep the world safe from its power.~ */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #37742 /* ~I will tell you how to gain the second half... if you agree to use it to destroy the beholder. The device cannot be taken from here lest its curse strike you down.~ */
  IF ~~ THEN REPLY #37743 /* ~I agree. I will use the device to kill the beholder, if you will tell me where the other half is.~ */ GOTO 24
  IF ~~ THEN REPLY #37744 /* ~Pfah! I do not need your help. I will do as I will.~ */ GOTO 13
END

IF WEIGHT #3 ~Dead("UnseeingEye")
PartyHasItem("MISC5C")~ THEN BEGIN 40 // from:
  SAY #37745 /* ~You... you have killed the creature who has enslaved so many. Of that, I am thankful. But... I see you still hold the rod... the Rift Device... yet unused. ~ [SASSAR09] */
  IF ~~ THEN GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0
  SAY #37746 /* ~Be warned, my <LADYLORD>... the device cannot be taken above the ground. My findings here have taught me that. It will surely destroy you if you do...~ */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #37747 /* ~Far better if you returned it whence you came, my friend. Do not toy with the power of the gods...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Dead("UnseeingEye")
PartyHasItem("MISC5Z")~ THEN BEGIN 43 // from:
  SAY #37748 /* ~You have destroyed the creature who has enslaved so many, and for that, I am more grateful than I can say.~ [SASSAR10] */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #37749 /* ~I sense you have the Rift Device... the rod. You have used it? I must caution you not to take it to the lands above... its power would consume you.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #37750 /* ~Far better that you return it whence it came, for the safety of us all, my <LADYLORD>...~ */
  IF ~~ THEN EXIT
END
