// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6DRIZZ1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6DRIZZ1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 57 even though they appear after this state */
~Global("BG1DrizztItem","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #53289 /* ~You there! I recognize you! You are the scoundrel that attacked me for no good reason near Baldur's Gate and made off with my equipment!~ [DRIZZT02] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #53294 /* ~Know you that I am Drizzt Do'Urden, and that I have done nothing in the surface lands but fight against evil that I see... including bandits such as yourself!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Viconia")~ THEN GOTO 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 204
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 473
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 272
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 145
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #53295 /* ~It took me a long time to track down my scimitars, and an equally long time to track down you... and now I have done so.~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #53300 /* ~Do not worry, Cattie-Brie, I did not bring you here to join me in vengeance... though this <PRO_RACE> may deserve such. I came seeking a simple answer.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 49.0
  SAY #53301 /* ~Why did you attack me, <PRO_RACE>? Are you truly a simple bandit, greedy and nothing more? If that is the case, I shall be disappointed.~ */
  IF ~~ THEN REPLY #53304 /* ~Then prepare to be disappointed, because I did not give up those lovely weapons of yours voluntarily... and I am pleased to see them once again!~ */ EXTERN ~C6BRUEN1~ 1
  IF ~~ THEN REPLY #53305 /* ~I killed you because I wanted to, fool, and I intend to do so again!~ */ EXTERN ~C6BRUEN1~ 1
  IF ~See("Viconia")
InParty("Viconia")~ THEN REPLY #53312 /* ~I attacked you because you are drow, and I didn't want to wait for you to attack me once you were done with the gnolls.~ */ GOTO 6
  IF ~OR(2)
!See("Viconia")
!InParty("Viconia")~ THEN REPLY #53321 /* ~I attacked you because you are drow, and I didn't want to wait for you to attack me once you were done with the gnolls.~ */ GOTO 7
  IF ~~ THEN REPLY #53313 /* ~I did kill you, and I'll not explain myself further. Leave now and you'll leave this place alive.~ */ EXTERN ~C6WULF1~ 1
  IF ~~ THEN REPLY #53315 /* ~That was a long time ago, and I've changed since then. Perhaps my assault on you was in error.~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #53320 /* ~Very well. I gave you your chance, whoever you are. It is obvious that you are the contemptible sort that nothing but death will suffice... so be it.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #53322 /* ~Ah. So you attacked because of the reputation of my people? Why, then, do you have a drow amongst your number? I do not see you attacking this one.~ */
  IF ~~ THEN REPLY #53323 /* ~Viconia is an outcast, but proven trustworthy. I am careful though. She might kill me if it suited her. ~ */ GOTO 11
  IF ~!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN REPLY #53324 /* ~Viconia is as evil as any drow, and I trust her no more than I trust you. She is with me because she is useful.~ */ GOTO 12
  IF ~Global("ViconiaRomanceActive","GLOBAL",2)~ THEN REPLY #53325 /* ~Viconia is with me because I love her. She is unique amongst the drow, and I trust her implicitly.~ */ GOTO 13
  IF ~~ THEN REPLY #53326 /* ~I said I felt that way. I no longer do. I know now that there can be exceptions even amongst the drow.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 4.3
  SAY #53327 /* ~Ah, the legacy of the drow follows me. Fair enough. I tell you, however, that I am not like other drow. You attacked without reason; I had no quarrel with you.~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 0
END

IF ~~ THEN BEGIN 8 // from:
  SAY #53330 /* ~Wulfgar and Regis are friends, and they mean well. But they are right in that I fight for what is right and good. Can you claim the same, <PRO_RACE>?~ */
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #53331 /* ~I can. I also fight for what is right.~ */ GOTO 16
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #53332 /* ~I can. I also fight for what is right.~ */ GOTO 17
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #53333 /* ~No, not really. I have no intention of making such a claim about myself.~ */ GOTO 19
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #53334 /* ~No, not really. I have no intention of making such a claim about myself.~ */ GOTO 20
  IF ~!Alignment(Player1,MASK_EVIL)~ THEN REPLY #53335 /* ~Not at all. I fight for myself and for whatever other reasons I prefer. Good is irrelevant.~ */ GOTO 19
  IF ~Alignment(Player1,MASK_EVIL)~ THEN REPLY #53336 /* ~Not at all. I fight for myself and for whatever other reasons I prefer. Good is irrelevant.~ */ GOTO 26
  IF ~~ THEN REPLY #53337 /* ~All I can claim is that your death will bring me great pleasure, drow!~ */ EXTERN ~C6BRUEN1~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #53340 /* ~Indeed. This time, <PRO_RACE>, I am neither alone nor preoccupied by a battle with gnolls. Let us see where a fair battle takes you!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 10 // from: 4.5 6.3
  SAY #53341 /* ~Perhaps. I believe people can change... perhaps you have. I have made mistakes in my life, but always have I attempted to make up for them.~ */
  IF ~~ THEN EXTERN ~C6WULF1~ 0
END

IF ~~ THEN BEGIN 11 // from: 6.0
  SAY #53349 /* ~So she is drow, but you do not butcher her. How, then, was I deserving? I have abandoned my people... you will find me much different even than your drow friend.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN EXTERN ~C6WULF1~ 0
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 147
END

IF ~~ THEN BEGIN 12 // from: 6.1
  SAY #53350 /* ~A response that speaks volumes of the <PRO_MANWOMAN> who attacked without reason while I was vulnerable. I am not your drow... I have fought to deserve better.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN EXTERN ~C6WULF1~ 0
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 148
END

IF ~~ THEN BEGIN 13 // from: 6.2
  SAY #53351 /* ~You... love this drow? Interesting. Perhaps you are not the same man I encountered. Much can change in a relatively short period... this I know well.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN GOTO 14
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 149
END

IF ~~ THEN BEGIN 14 // from: 13.0 16.0 19.0
  SAY #53352 /* ~Tell me then, <PRO_RACE>, that there is no quarrel between us—that I can let you live without worrying you will prey on others or seek another fight with me.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #53353 /* ~Tell me that, <PRO_RACE>, and I shall be content. What do you say?~ */
  IF ~~ THEN REPLY #53354 /* ~I'd say it's time for you to die now. I'm not about to suffer any more of this lecture.~ */ EXTERN ~C6BRUEN1~ 1
  IF ~~ THEN REPLY #53355 /* ~I'll do as I wish, drow, and I see no need for me to assure you of anything.~ */ EXTERN ~C6CATTI1~ 2
  IF ~~ THEN REPLY #53356 /* ~There is no quarrel between us, drow. I apologize for what happened the last time, and you needn't fear for me performing the deed on others.~ */ GOTO 28
END

IF ~~ THEN BEGIN 16 // from: 8.0
  SAY #53357 /* ~That is good. I sense no real deception from you. Perhaps this has been a misunderstanding after all, and nothing more.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 17 // from: 8.1
  SAY #53359 /* ~You are a liar. I have known evil enough to see it in others. That you actually believe you are in the right disturbs me more than anything else, I think.~ */
  IF ~~ THEN EXTERN ~C6CATTI1~ 1
END

IF ~~ THEN BEGIN 18 // from:
  SAY #53361 /* ~Perhaps you are right. Let us end this now, then.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 19 // from: 8.2 8.4
  SAY #53362 /* ~But I sense no true evil in you. I do not claim that all must fight for good, just not against it. Perhaps there is no real reason for me to be concerned, then.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 20 // from: 8.3
  SAY #53363 /* ~Of course not, since there is great evil in your heart, <PRO_MANWOMAN>. I have seen enough to recognize it in others... and I see it in you.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 26.0
  SAY #53364 /* ~But I am not here to exact vengeance. I do, however, think that you need to be taught a lesson... the exact nature of which, however, puzzles me.~ */
  IF ~~ THEN EXTERN ~C6REGIS1~ 1
END

IF ~~ THEN BEGIN 22 // from:
  SAY #53366 /* ~Ha... fair enough, Regis. Perhaps you are right. If this evil <PRO_MANWOMAN> can swallow <PRO_HISHER> pride enough to apologize on <PRO_HISHER> knees, then I shall be satisfied.~ */
  IF ~!IsValidForPartyDialog("HaerDalis")
!IsValidForPartyDialog("Anomen")~ THEN EXTERN ~C6BRUEN1~ 3
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERDAJ~ 116
  IF ~!IsValidForPartyDialog("HaerDalis")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 273
END

IF ~~ THEN BEGIN 23 // from:
  SAY #53378 /* ~It is enough for me. Bruenor, my friend, you may back away from the <PRO_MANWOMAN>.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #53380 /* ~So, our dealings are done then. Continue your travels, <PRO_RACE>, and I shall return to the Ten Towns. If I hear any more of you, however, we shall meet again.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #53381 /* ~Come, then, my friends. Let us be off.~ */
  IF ~~ THEN REPLY #53393 /* ~You're not getting away that easy! I've just decided it's time for you and your self-righteous friends to die!~ */ EXTERN ~C6BRUEN1~ 1
  IF ~ReactionGT(Player1,14)~ THEN REPLY #53394 /* ~Hold on, Drizzt. I have a proposal for you, if you are the hero you say you are.~ */ GOTO 31
  IF ~ReactionLT(Player1,15)~ THEN REPLY #53395 /* ~Hold on, Drizzt. I have a proposal for you, if you are the hero you say you are.~ */ GOTO 30
  IF ~~ THEN REPLY #53396 /* ~Very well. Another time, perhaps.~ */ DO ~Shout(81)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 8.5
  SAY #53384 /* ~Is it? I am disturbed to see such evil embraced so openly. You do not act with hostility, but I wonder how many others you have treated as you have myself.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 27 // from:
  SAY #53386 /* ~I am not here for vengeance, Cattie-Brie, but if this <PRO_RACE> will not make assurances that <PRO_HESHE> will not repeat these acts, I am unsure what to do.~ */
  IF ~~ THEN EXTERN ~C6REGIS1~ 1
END

IF ~~ THEN BEGIN 28 // from: 15.2
  SAY #53391 /* ~Fair enough. I am content that there is no need for violence between us and that I have no cause to protect the welfare of others from you.~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #53392 /* ~My friends and I shall return to the Ten Towns now, and I wish you safe travels as you continue your journey. Perhaps we shall meet again one day.~ */
  IF ~~ THEN REPLY #53398 /* ~Very well. Another day, perhaps.~ */ DO ~Shout(81)
EscapeArea()
~ EXIT
  IF ~ReactionGT(Player1,7)~ THEN REPLY #53399 /* ~Hold on, Drizzt... I have a proposal for you, if you are the hero you say you are.~ */ GOTO 31
  IF ~ReactionLT(Player1,8)~ THEN REPLY #53400 /* ~Hold on, Drizzt... I have a proposal for you, if you are the hero you say you are.~ */ GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 25.2 29.2 50.1
  SAY #53397 /* ~There is no proposal you might have, <PRO_RACE>, that I would be interested in hearing. If you were more trustworthy, perhaps... but not today.~ */
  IF ~~ THEN DO ~Shout(81)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 25.1 29.1 50.2 53.1
  SAY #53401 /* ~A proposal? I will hear you out, <PRO_RACE>, but I will be wary. Speak, if you wish.~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN REPLY #53402 /* ~I am <CHARNAME> and I seek to defeat a vampire in Athkatla too powerful to face alone. Will you help?~ */ GOTO 32
  IF ~Global("WorkingForBodhi","GLOBAL",0)~ THEN REPLY #53404 /* ~I am <CHARNAME> and I seek to defeat a vampire in Athkatla too powerful to face alone. Will you help?~ */ GOTO 33
  IF ~~ THEN REPLY #53408 /* ~Never mind. I will be on my way.~ */ GOTO 34
END

IF ~~ THEN BEGIN 32 // from: 31.0 56.0
  SAY #53405 /* ~I have heard rumors of a vampire. They say she was responsible for the destruction of the Shadow Thieves in the capitol. Is this the same creature?~ */
  IF ~~ THEN REPLY #53412 /* ~Yes. I destroyed the Thieves for her, but now she is my enemy and too powerful to defeat alone.~ */ GOTO 35
  IF ~~ THEN REPLY #53413 /* ~It is. I had to destroy the Shadow Thieves for her, but now I know her true nature. I must destroy her, but I can't do it alone.~ */ GOTO 38
  IF ~~ THEN REPLY #53415 /* ~It is the same one. She is incredibly powerful and must be destroyed.~ */ GOTO 38
END

IF ~~ THEN BEGIN 33 // from: 31.1 56.1
  SAY #53406 /* ~I had heard rumors of this creature, but I also heard that she and her cohorts were destroyed. Are you claiming that this is untrue, that she yet exists?~ */
  IF ~~ THEN REPLY #53416 /* ~I was the one who destroyed her guild, but she got away. She has returned now and is stronger even than before.~ */ GOTO 38
END

IF ~~ THEN BEGIN 34 // from: 31.2
  SAY #53410 /* ~As you wish. Another time, perhaps.~ */
  IF ~~ THEN DO ~Shout(81)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 32.0
  SAY #53417 /* ~You worked for her, you say? Then I shall keep an eye on you for signs of treachery. Still, if what you say is true, she must be destroyed.~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0 38.0
  SAY #53418 /* ~I will join you in your battle, <CHARNAME>, although there are things that we must do before that time. Where does this creature reside in Athkatla?~ */
  IF ~~ THEN REPLY #53419 /* ~In the crypts beneath the Graveyard District.~ */ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #53420 /* ~I think I know the area you speak of. Very well... we will meet you there when you are ready to venture beneath the surface. Until that time, <CHARNAME>...~ */
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("DrizztFightBodhi","GLOBAL",1)
Shout(81)
EscapeArea()
~ UNSOLVED_JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXIT
  IF ~IsValidForPartyDialog("Jan")~ THEN DO ~SetGlobal("DrizztFightBodhi","GLOBAL",1)
Shout(81)
EscapeArea()
~ UNSOLVED_JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXTERN ~JANJ~ 166
  IF ~!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Jaheira")~ THEN DO ~SetGlobal("DrizztFightBodhi","GLOBAL",1)
Shout(81)
EscapeArea()
~ UNSOLVED_JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXTERN ~JAHEIRAJ~ 475
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Keldorn")~ THEN DO ~SetGlobal("DrizztFightBodhi","GLOBAL",1)
Shout(81)
EscapeArea()
~ UNSOLVED_JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXTERN ~KELDORJ~ 206
  IF ~!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Viconia")~ THEN DO ~SetGlobal("DrizztFightBodhi","GLOBAL",1)
Shout(81)
EscapeArea()
~ UNSOLVED_JOURNAL #15784 /* ~Drizzt Do'Urden joins the fight

I encountered the famed ranger, Drizzt Do'Urden, and several of his companions on the way back from the Forest of Tethir. I managed to get him to agree to join in my fight against Bodhi. He will meet me in the catacombs beneath the Graveyard District when I am ready to face the vampire.~ */ EXTERN ~VICONIJ~ 150
END

IF ~~ THEN BEGIN 38 // from: 32.1 32.2 33.0
  SAY #53421 /* ~I have had experience with such creatures in the past, and I know well their power. If what you say is true, we cannot allow it to continue to exist.~ */
  IF ~~ THEN GOTO 36
END

IF WEIGHT #2 /* Triggers after states #: 57 even though they appear after this state */
~Global("BG1DrizztItem","GLOBAL",0)
~ THEN BEGIN 39 // from:
  SAY #53422 /* ~I tell you, Bruenor, we've been on this path previously. Are you sure you know where you left it? I have no desire to keep traveling about in circles.~ [DRIZZT07] */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 5
END

IF ~~ THEN BEGIN 40 // from:
  SAY #53430 /* ~Peace, my friends, there is no need for us to fight over this. Ho there, travelers! I am Drizzt Do'Urden, most recently of the Ten Towns. Are you friend or foe?~ */
  IF ~~ THEN REPLY #53431 /* ~Foe! Put up your swords and defend yourselves, fools!~ */ GOTO 41
  IF ~~ THEN REPLY #53432 /* ~I've no reason to fight with you just yet, drow.~ */ GOTO 42
  IF ~ReactionGT(Player1,14)~ THEN REPLY #53433 /* ~I am a friend, Drizzt. I have heard of you.~ */ GOTO 43
  IF ~ReactionLT(Player1,15)~ THEN REPLY #53434 /* ~I am a friend, Drizzt. I have heard of you.~ */ GOTO 44
END

IF ~~ THEN BEGIN 41 // from: 40.0 50.4
  SAY #53435 /* ~A bandit, are you? Well, now... the last time I was defeated was when a fiend took me by surprise and alone. You'll find no easy target here, fool.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 42 // from: 40.1
  SAY #53436 /* ~I'll keep that in mind. Tell me, have you seen a, ah... a pink war hammer in the vicinity during your travels?~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 9
END

IF ~~ THEN BEGIN 43 // from: 40.2
  SAY #53437 /* ~Well met, then, friend. Tell me, have you perhaps seen a, ah... a pink war hammer in the vicinity during your travels?~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 9
END

IF ~~ THEN BEGIN 44 // from: 40.3
  SAY #53438 /* ~I cannot say the same, but as you are not violent, I'll not push the matter. Tell me, have you perhaps seen a, ah... a pink war hammer in the vicinity?~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 9
END

IF ~~ THEN BEGIN 45 // from:
  SAY #53443 /* ~Red, then. Might you have seen something like it, stranger?~ */
  IF ~~ THEN REPLY #53444 /* ~No, I haven't.~ */ EXTERN ~C6BRUEN1~ 11
  IF ~~ THEN REPLY #53445 /* ~Yes, uh... I have. But I don't remember where.~ */ EXTERN ~C6BRUEN1~ 12
END

IF ~~ THEN BEGIN 46 // from:
  SAY #53448 /* ~We'll look for it a while longer then, Bruenor, have no fear. We are not expected back in the Ten Towns for a fortnight yet.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #53449 /* ~Tell me, though, stranger... have we met before? I feel as though your face is familiar, but I cannot attach a time or place to it. Should I know you?~ */
  IF ~~ THEN REPLY #53450 /* ~I killed you near Baldur's Gate the last time we met, and it's a shame you didn't stay dead. Time to rectify that!~ */ GOTO 48
  IF ~~ THEN REPLY #53451 /* ~Actually, the last time we met, I attacked you, near Baldur's Gate.~ */ GOTO 49
  IF ~~ THEN REPLY #53452 /* ~No, I don't think so. We've never met.~ */ GOTO 50
  IF ~ReactionGT(Player1,14)~ THEN REPLY #53453 /* ~We met only briefly. I helped you defeat some gnolls near Baldur's Gate.~ */ GOTO 52
  IF ~ReactionLT(Player1,15)~ THEN REPLY #53460 /* ~We met only briefly. I helped you defeat some gnolls near Baldur's Gate.~ */ GOTO 51
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #53454 /* ~You?! The last time we fought, I was distracted and alone. Let us see how you do in a fair fight then, fiend!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 49 // from: 47.1
  SAY #53455 /* ~That was you?! You ambushed me and stole my equipment, as I recall! It took a long time to track down my swords. I have a question, then, if that was truly you.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 50 // from: 47.2
  SAY #53456 /* ~No? Perhaps I saw you near Baldur's Gate. Well, it matters not. A safe journey, stranger. If you are in need of nothing, my friends and I shall be on our way.~ */
  IF ~~ THEN REPLY #53466 /* ~No, I do not need anything. Farewell.~ */ GOTO 54
  IF ~ReactionLT(Player1,8)~ THEN REPLY #53468 /* ~I have a proposal for you, Drizzt, if you will hold a moment.~ */ GOTO 30
  IF ~ReactionGT(Player1,7)
ReactionLT(Player1,15)~ THEN REPLY #53469 /* ~I have a proposal for you, Drizzt, if you will hold a moment.~ */ GOTO 31
  IF ~ReactionGT(Player1,14)~ THEN REPLY #53470 /* ~I have a proposal for you, Drizzt, if you will hold a moment.~ */ GOTO 56
  IF ~~ THEN REPLY #53471 /* ~Hold on there, drow... you are not getting away from me so easily. I have decided that it is time for you to die.~ */ GOTO 41
END

IF ~~ THEN BEGIN 51 // from: 47.4
  SAY #53457 /* ~That was you? Well met, then. Forgive my apprehension... one must be wary in these parts, especially with the rumors that have been flying about.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 52 // from: 47.3
  SAY #53458 /* ~That was you? Glad I am to meet you again, friend. It is good to see others of decent nature travel these roads, especially with all the rumors of danger.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 51.0 52.0
  SAY #53459 /* ~If you are in need of assistance, I will be glad to offer it. If not, I will wish you well and we shall be on our way back to the far north.~ */
  IF ~~ THEN REPLY #53461 /* ~I am in need of nothing at the moment. Farewell.~ */ GOTO 54
  IF ~ReactionLT(Player1,8)~ THEN REPLY #53463 /* ~I have a proposal for you, Drizzt, if you will wait for a moment.~ */ GOTO 31
  IF ~ReactionGT(Player1,7)~ THEN REPLY #53464 /* ~I have a proposal for you, Drizzt, if you will wait for a moment.~ */ GOTO 56
  IF ~~ THEN REPLY #53465 /* ~Hold on there, drow... you are not getting away from me so easily. I have decided that it is time for you to die.~ */ GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 50.0 53.0 56.2
  SAY #53472 /* ~Perhaps another time then. Come, my friends... the Ten Towns await our arrival.~ */
  IF ~~ THEN DO ~Shout(81)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.3
  SAY #53474 /* ~Have you changed so much since we met, or was that a lie? Either way, it matters not. Come, my friends... this <PRO_MANWOMAN> mistakes us for easy targets.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)
~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~KELDORJ~ 205
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Mazzy")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MAZZYJ~ 177
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Jaheira")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~JAHEIRAJ~ 474
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Minsc")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~MINSCJ~ 172
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Viconia")~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 56 // from: 50.3 53.2
  SAY #53476 /* ~A proposal? Very well, stranger... I have no objections to hearing you out. If I can assist you, I will.~ */
  IF ~Global("WorkingForBodhi","GLOBAL",1)~ THEN REPLY #53477 /* ~I am <CHARNAME> and I seek to defeat a vampire in Athkatla too powerful to face alone. Will you help?~ */ GOTO 32
  IF ~Global("WorkingForBodhi","GLOBAL",0)~ THEN REPLY #53478 /* ~I am <CHARNAME> and I seek to defeat a vampire in Athkatla too powerful to face alone. Will you help?~ */ GOTO 33
  IF ~~ THEN REPLY #53479 /* ~Actually, forget I said anything.~ */ GOTO 54
END

IF WEIGHT #0 ~OR(2)
CharName("Drizzt",Player1)
CharName("Drizzt Do'Urden",Player1)
Race(Player1,ELF)
ReputationLT(Player1,12)~ THEN BEGIN 57 // from:
  SAY #58657 /* ~You there! Finally, we meet... I've had enough of you wandering about pretending to be me! Earn your own reputation... my name is my own!~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #58658 /* ~My name is Drizzt Do'Urden, once of Menzoberranzan and now of the Ten Towns... and you are an imposter!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
CreateCreatureObjectEffect("C6GUEN","SPANISUM",Myself)~ EXIT
END
