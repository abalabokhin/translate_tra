// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TREVIL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TREVIL01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #50414 /* ~You there! Hold! I would speak with you!~ */
  IF ~~ THEN DO ~Dialogue([PC])
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #50477 /* ~So you are the mercenary that Logan has hired to save us? Are you capable of defeating the druids?~ */
  IF ~~ THEN REPLY #50480 /* ~That remains to be seen but, yes, I'm sure that I'll be successful.~ */ GOTO 2
  IF ~~ THEN REPLY #50481 /* ~Who in the Hells are you to be questioning me?~ */ GOTO 3
  IF ~~ THEN REPLY #50483 /* ~I've only recently agreed to do so. How is it that you are already aware of my arrangement?~ */ GOTO 4
  IF ~~ THEN REPLY #50515 /* ~Get out of my way, halfling.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.0 3.2
  SAY #50484 /* ~What is it, then, that our "noble" High Merchant has asked you to do?~ */
  IF ~~ THEN REPLY #50485 /* ~I don't see how that is your business.~ */ GOTO 3
  IF ~!InParty("Cernd")~ THEN REPLY #50486 /* ~He has asked me to talk to the druid Cernd and discover why the druids and the animals are attacking the town.~ */ GOTO 5
  IF ~InParty("Cernd")~ THEN REPLY #56411 /* ~He has asked me to discover why the druids and the animals are attacking the town.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0 4.0 7.0
  SAY #50487 /* ~Mind your tongue, youngster, when you speak to your betters. I'm Lord Khellon Menold, future High Merchant of this town!~ */
  IF ~~ THEN REPLY #50488 /* ~Really? Is Logan aware that you desire his position?~ */ GOTO 7
  IF ~~ THEN REPLY #50489 /* ~It is you who should be mindful of your tongue's dangerous wagging. Get out of my way.~ */ GOTO 8
  IF ~~ THEN REPLY #50490 /* ~A halfling of high standing? What is it that I can do for you?~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #50491 /* ~Those with money have power. Those with power can easily obtain such information. Tell me, what did our "noble" Logan ask of you?~ */
  IF ~~ THEN REPLY #50492 /* ~I don't see how that is your business.~ */ GOTO 3
  IF ~  !InParty("Cernd")
~ THEN REPLY #50493 /* ~He has asked me to talk to the druid Cernd and discover why the druids and the animals are attacking the town.~ */ GOTO 5
  IF ~  InParty("Cernd")
~ THEN REPLY #56411 /* ~He has asked me to discover why the druids and the animals are attacking the town.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.1 2.2 4.1 4.2 7.1 7.2
  SAY #50495 /* ~Any drooling idiot can see why they attack! They want our land. They are mad with lust for it, and the evil spirit of the "grove" has made them so!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #50496 /* ~Tell me, do you truly wish to end our troubles, or has Logan and his asinine approach to the situation infected you as well?~ */
  IF ~~ THEN REPLY #50501 /* ~Why should I listen to you? Logan is the leader of this town.~ */ GOTO 9
  IF ~~ THEN REPLY #50502 /* ~Certainly I am interested in a permanent solution.~ */ GOTO 10
  IF ~~ THEN REPLY #50503 /* ~I tire of your rambling. Get out of my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #50505 /* ~I shall soon be High Merchant. All of those with power in this town back me. Logan's days are numbered. What is it that Logan has asked you to do?~ */
  IF ~~ THEN REPLY #50507 /* ~I don't see how that is your business.~ */ GOTO 3
  IF ~  !InParty("Cernd")
~ THEN REPLY #50508 /* ~He has asked me to talk to the druid Cernd and discover why the druids and the animals are attacking the town.~ */ GOTO 5
  IF ~  InParty("Cernd")
~ THEN REPLY #56411 /* ~He has asked me to discover why the druids and the animals are attacking the town.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 1.3 3.1 6.2 9.1 11.1 13.1 17.1 18.1 25.1
  SAY #50511 /* ~Ingrate! Peasant! You know not your place in the world! It is better that you don't work for me, scum! Hmph!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #50516 /* ~The real powers in this town tire of Logan's posturing and paladin nonsense. I will soon be High Merchant, and you would do well to get on my good side.~ */
  IF ~~ THEN REPLY #50522 /* ~Very well. I will listen to what you have to say.~ */ GOTO 10
  IF ~~ THEN REPLY #50523 /* ~I will listen to no more of this! Begone!~ */ GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 6.1 9.0
  SAY #50535 /* ~I'm glad to hear it. The fact of the matter is, Logan's lily-footing ways will fail. I wonder if the fool even wants to stop the mad druids!~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #50539 /* ~Allow me to present a bit of background to you. It will help you understand the trials ahead and what you must do.~ */
  IF ~~ THEN REPLY #50549 /* ~I'm listening.~ */ GOTO 12
  IF ~~ THEN REPLY #50551 /* ~I don't feel like hearing your sad little tale. Get out of my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #50590 /* ~This is not the first problem we've had with these freaks, these tree-huggers. Far from it. Last year, my company was to open a caravan route through the forest. ~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #50593 /* ~It was to be a grand road, paved and straight. In short, it would've been the finest caravan route on the Sword Coast!~ */
  IF ~~ THEN REPLY #50594 /* ~It sounds very ambitious. What happened?~ */ GOTO 14
  IF ~~ THEN REPLY #50595 /* ~This was a mistake. I grow tired of your self-serving rant. Leave me be.~ */ GOTO 8
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #50598 /* ~My crew and I began construction, but as soon as the first tree fell, a druid came running out of the bushes, screaming like a banshee!~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #50599 /* ~He was going on about the spirit of the grove, the sacredness of nature, and some other nonsense. We gave him a knock on the head just to shut him up.~ */
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")~ THEN GOTO 16
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 489
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERNDJ~ 123
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 93
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #50603 /* ~Within moments, more druids burst in casting spells at my men! They trussed me up with vines and roots! Kept us tied up all afternoon, lecturing about nature and other garbage.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #50608 /* ~The insult was too much! When they did let us go, we killed a bunch of them before they ran off. The druid Verthan came to Trademeet and blamed ME for instigation and murder!~ */
  IF ~~ THEN REPLY #50609 /* ~The churl!~ */ GOTO 18
  IF ~~ THEN REPLY #50610 /* ~This is idiotic! Get out of my way!~ */ GOTO 8
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #50616 /* ~Logan sided with them and forbade my company from entering the grove on penalty of death. I lost 20,000 gold pieces!~ */
  IF ~~ THEN REPLY #50617 /* ~How does this relate to the present situation?~ */ GOTO 19
  IF ~~ THEN REPLY #50618 /* ~You are a cruel and selfish person. I will hear no more of this!~ */ GOTO 8
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #50619 /* ~The druids grow more aggressive with each passing day. If they have their way, the entire population will be slaughtered, even their tool Logan.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #50620 /* ~Logan would try to make peace with the devils. I intend to end their evil. You are obviously no stranger to battle. I would wish to hire you to make my plan a reality.~ */
  IF ~~ THEN REPLY #50623 /* ~What is your plan, and how do I fit within it?~ */ GOTO 22
  IF ~~ THEN REPLY #50624 /* ~I see where this is going. I will not be party to slaughter. I shall surely report this to Logan!~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.1 23.1
  SAY #50626 /* ~Fool! You have nothing to take to Logan. Run away to your master, lapdog. It will do you no good.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.0
  SAY #50628 /* ~There is an evil spirit in the grove that desires nothing less than the destruction of this town and all within it. Logan, that fool, ignores this!~ */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #50631 /* ~We must decide whether we are the masters of nature or slaves to it. I, for one, do not intend to be a slave. There is only one way to handle a situation such as this. ~ */
  IF ~~ THEN REPLY #50632 /* ~That way is?~ */ GOTO 24
  IF ~~ THEN REPLY #50633 /* ~I shall not partake in your evil. Logan shall hear of your plan!~ */ GOTO 21
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #50634 /* ~We must kill the druids before they can kill us. We must destroy their source of power so that this can never happen again. We must exorcise the grove of its evil spirit.~ */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #50635 /* ~The grove derives its evil magic from a "holy font" within the druid's lair. You, my friend, shall destroy the source and weaken the druids. Mopping up will be simple when the font is gone.~ */
  IF ~~ THEN REPLY #50636 /* ~The plan has merit. Do you have a plan for destroying this "holy font"?~ */ GOTO 26
  IF ~~ THEN REPLY #50637 /* ~That is monstrous! How could you suggest such a thing? I will have no part of it! You are an evil little halfling!~ */ GOTO 8
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #50638 /* ~I have obtained a bottle of sulfurous poison. Find the font and pour the poison into it. The druids will be weakened and easily disposed of. Will you do it?~ */
  IF ~~ THEN REPLY #50661 /* ~Why don't you simply do it yourself?~ */ GOTO 27
  IF ~~ THEN REPLY #50662 /* ~Who are these concerned citizens that you claim to represent?~ */ GOTO 28
  IF ~~ THEN REPLY #50663 /* ~I'll be happy to do it. You mentioned something about a reward?~ */ GOTO 30
  IF ~~ THEN REPLY #50666 /* ~I'm not interested. I refuse to poison the grove.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.0 28.0
  SAY #50677 /* ~Are you deaf? The "honorable" High Merchant has threatened to kill me if I approach the grove. In any case, you are more suited to this sort of work than one of my high breeding.~ */
  IF ~~ THEN REPLY #50682 /* ~Who are these concerned citizens that you claim to represent?~ */ GOTO 28
  IF ~~ THEN REPLY #50686 /* ~Very well, I will do what you ask. You mentioned something about a reward?~ */ GOTO 30
  IF ~~ THEN REPLY #50688 /* ~I'm not interested. I refuse to poison the grove.~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 26.1 27.0
  SAY #50689 /* ~Noblemen, supporters, lackeys, well-wishers... what do you care? Do you want the job or not?~ */
  IF ~~ THEN REPLY #50690 /* ~Why don't you simply do it yourself?~ */ GOTO 27
  IF ~~ THEN REPLY #50691 /* ~Give me the poison, and the druids will trouble you no more. What was that about a reward?~ */ GOTO 30
  IF ~~ THEN REPLY #50692 /* ~I'm not interested. I refuse to poison the grove.~ */ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 26.3 27.2 28.2 30.2 31.1 32.1
  SAY #50694 /* ~Hmph. I misjudged you, coward. Run along then and play by Logan's lily-livered rules. When I come to power, you shall no longer be welcome in Trademeet.~ */
  IF ~~ THEN DO ~EscapeArea()~ UNSOLVED_JOURNAL #55513 /* ~Animal trouble in Trademeet: A foul offer

Lord Khellon Menold approached me about poisoning the entire druid grove. The deal was not to my liking. I turned him down.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 26.2 27.1 28.1
  SAY #50716 /* ~Ah, yes. A reward. You shall be well paid in gold. If you do the job well, I am also prepared to offer an enchanted shield.~ */
  IF ~~ THEN REPLY #50717 /* ~It sounds fair. Give me the poison, and I shall do as you ask.~ */ GOTO 33
  IF ~CheckStatLT(LastTalkedToBy,14,CHR)
~ THEN REPLY #50718 /* ~I demand higher pay for the job.~ */ GOTO 31
  IF ~~ THEN REPLY #50720 /* ~I'm not interested. Find someone else.~ */ GOTO 29
  IF ~CheckStatGT(LastTalkedToBy,13,CHR)
~ THEN REPLY #50736 /* ~I demand higher pay for the job.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #50722 /* ~This is all that we're prepared to offer. You should feel privileged for the offer.~ */
  IF ~~ THEN REPLY #50723 /* ~Very well. Give me the poison, and I shall take care of the druids.~ */ GOTO 33
  IF ~~ THEN REPLY #50724 /* ~In that case, you shall have to find someone else.~ */ GOTO 29
END

IF ~~ THEN BEGIN 32 // from: 30.3
  SAY #50732 /* ~I shall offer 200 gold pieces up front. Will you take the job?~ */
  IF ~~ THEN REPLY #50734 /* ~Yes. Give me the gold and the poison, and the druids shall be gone.~ */ GOTO 34
  IF ~~ THEN REPLY #50735 /* ~That isn't enough. Find someone else to slaughter the druids.~ */ GOTO 29
END

IF ~~ THEN BEGIN 33 // from: 30.0 31.0
  SAY #50737 /* ~Good. Take the poison. The druids have a lair in the northwest section of the grove. The font will be there. I shall be at the tavern when you have completed the task. Hurry!~ */
  IF ~~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXIT
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~JAHEIRAJ~ 490
  IF ~  !IsValidForPartyDialogue("Jaheira")
IsValidForPartyDialogue("Cernd")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~CERNDJ~ 124
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Cernd")
IsValidForPartyDialogue("Valygar")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~VALYGARJ~ 94
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Cernd")
!IsValidForPartyDialogue("Valygar")
IsValidForPartyDialogue("Minsc")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~MINSCJ~ 186
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Cernd")
!IsValidForPartyDialogue("Valygar")
!IsValidForPartyDialogue("Minsc")
IsValidForPartyDialogue("Keldorn")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~KELDORJ~ 220
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Cernd")
!IsValidForPartyDialogue("Valygar")
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Keldorn")
IsValidForPartyDialogue("Korgan")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~KORGANJ~ 162
  IF ~  !IsValidForPartyDialogue("Jaheira")
!IsValidForPartyDialogue("Cernd")
!IsValidForPartyDialogue("Valygar")
!IsValidForPartyDialogue("Minsc")
!IsValidForPartyDialogue("Keldorn")
!IsValidForPartyDialogue("Korgan")
IsValidForPartyDialogue("HaerDalis")
~ THEN DO ~GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(W)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~HAERDAJ~ 130
END

IF ~~ THEN BEGIN 34 // from: 32.0
  SAY #50738 /* ~Good! Take the poison and the gold. The druids have a lair in the northwest section of the grove. The font will be there. Find me at the tavern when you have completed the task. Hurry!~ */
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Korgan")
!IsValidForPartyDialog("HaerDalis")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)
~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXIT
  IF ~IsValidForPartyDialog("Jaheira")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~JAHEIRAJ~ 490
  IF ~!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Cernd")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~CERNDJ~ 124
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
IsValidForPartyDialog("Valygar")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~VALYGARJ~ 94
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
IsValidForPartyDialog("Minsc")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~MINSCJ~ 186
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Keldorn")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~KELDORJ~ 220
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Korgan")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~KORGANJ~ 162
  IF ~!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Cernd")
!IsValidForPartyDialog("Valygar")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Korgan")
IsValidForPartyDialog("HaerDalis")~ THEN DO ~GiveGoldForce(200)
GiveItemCreate("MISCA2",LastTalkedToBy,0,0,0)
SetGlobal("trevil01Job","GLOBAL",1)
RevealAreaOnMap("AR1900")
MoveToPointNoInterrupt([2090.2320])
Face(4)~ UNSOLVED_JOURNAL #50733 /* ~Animal trouble in Trademeet: An alternate offer

Lord Khellon Menold has asked that I rid Trademeet of its druidic problem. He gave me a bottle of sulfurous poison to pour into the druids' "holy font." This should weaken them enough that I will be able to kill them. Lord Khellon will be at the local tavern when I am done.~ */ EXTERN ~HAERDAJ~ 130
END

IF ~Global("trevil01Job","GLOBAL",1)
~ THEN BEGIN 35 // from:
  SAY #50739 /* ~You return, my barbaric employee. The bearer of good tidings, I trust?~ */
  IF ~Dead("cefald01")
Global("GrovePoisoned","GLOBAL",1)
~ THEN REPLY #50741 /* ~The deed is done. The grove is poisoned, and the leader of the druids, Faldorn, is dead.~ */ GOTO 38
  IF ~~ THEN REPLY #50742 /* ~I have not yet completed the task.~ */ GOTO 36
  IF ~~ THEN REPLY #50744 /* ~What was it that you wanted me to do again?~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.1
  SAY #50743 /* ~Well, get to it, <MANWOMAN>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.2
  SAY #50745 /* ~Are you daft, <MANWOMAN>? Go to the druid grove, poison the font, and kill the druids. Now stop wasting my time and get to it!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from: 35.0
  SAY #50746 /* ~Well done, <GABBER>! Well deserved is this reward! We shall have no problem from the nature-lovers after this, shall we?~ */
  IF ~~ THEN REPLY #50747 /* ~Most assuredly not, Lord Khellon. You are free to build your road or do whatever else you wish to do.~ */ GOTO 39
  IF ~~ THEN REPLY #55521 /* ~I have done your deed, but for the sake of the town, not for any road you might build.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0 38.1
  SAY #50748 /* ~That is exactly what I intend to do. Logan shall not stand in my way either! Farewell, my friend! You have done the town of Trademeet a great service!~ */
  IF ~~ THEN DO ~EraseJournalEntry(49258)
EraseJournalEntry(50733)
EraseJournalEntry(54895)
EraseJournalEntry(54924)
EraseJournalEntry(54925)
EraseJournalEntry(54926)
EraseJournalEntry(54927)
EraseJournalEntry(54929)
EraseJournalEntry(54930)
EraseJournalEntry(54946)
EraseJournalEntry(54947)
EraseJournalEntry(54948)
EraseJournalEntry(54949)
EraseJournalEntry(54950)
EraseJournalEntry(54951)
EraseJournalEntry(54952)
EraseJournalEntry(55128)
EraseJournalEntry(55203)
EraseJournalEntry(55232)
EraseJournalEntry(55265)
EraseJournalEntry(55291)
EraseJournalEntry(55363)
EraseJournalEntry(55497)
EraseJournalEntry(55499)
EraseJournalEntry(55503)
EraseJournalEntry(55504)
EraseJournalEntry(55505)
EraseJournalEntry(55506)
EraseJournalEntry(55507)
EraseJournalEntry(55508)
EraseJournalEntry(55513)
GiveGoldForce(1000)
GiveItemCreate("shld25",LastTalkedToBy,0,0,0)
EscapeArea()~ SOLVED_JOURNAL #50749 /* ~Animal trouble in Trademeet: A foul deed done

I have slaughtered the druids and poisoned their font. Lord Khellon intends to begin construction on a road through the area as soon as he can get the necessary funds together.~ */ EXIT
END
