// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LATLARA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LATLARA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("SpokenToLara","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
!Global("TalonWar","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #35975 /* ~Hello there, I am Lara, and I shall be your tutor. Not that you need schooling, but you might be unfamiliar with the duties you are to perform.~ */
  IF ~~ THEN DO ~SetGlobal("SpokenToLara","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #35976 /* ~In exchange for the many benefits you will enjoy as a favored of Lathander, you will have a few tasks to perform while here. They are humble, but very important.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #35977 /* ~You are to lend your wisdom to the wounded and afflicted, those that are suffering from a misdirection of the heart. Guide them in the light of the Morninglord's glory.~ */
  IF ~~ THEN REPLY #35978 /* ~I am but a humble <PRO_MANWOMAN>. What could I offer?~ */ GOTO 3
  IF ~~ THEN REPLY #35979 /* ~How long must I render such service?~ */ GOTO 4
  IF ~~ THEN REPLY #35980 /* ~It will be a joy to serve.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #35981 /* ~You were placed above others for a reason. I am sure that you have the experience to guide others through their troubles. It's an honor to be asked.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #35982 /* ~We all take our turns, <CHARNAME>, so it is not a permanent designation. It is considered an honor to be asked though.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #35983 /* ~I'm sure it will. We have all done it in the past, and will do so again. It is an honor to be asked.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #35984 /* ~We shall introduce you slowly to the work. I shall send you someone that needs the guidance of Lathander, and then we shall evaluate how you have done. I will return when appropriate.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut81a")
~ UNSOLVED_JOURNAL #55570 /* ~Cleric stronghold: I am to serve the faithful

In exchange for the honor of my position, I am to hear questions from the faithful and advise them as the dictates of the church require. I must pay particular attention to how my faith should properly handle the situation.~ */ EXIT
END

IF WEIGHT #1 ~OR(4)
Global("Cuckold","GLOBAL",5)
Global("Cuckold","GLOBAL",6)
Global("Cuckold","GLOBAL",7)
Global("Cuckold","GLOBAL",9)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 7 // from:
  SAY #35985 /* ~Well, <CHARNAME>, shall we see how you have done with your task? What was the result of your meeting with the troubled Glinden?~ */
  IF ~Global("Cuckold","GLOBAL",5)
~ THEN REPLY #35986 /* ~I advised him to forgive his wife her transgressions. They are happy now.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55571)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55577 /* ~Cleric stronghold: Lathander was well served

Stressing self-sacrifice for the love of another was in the true spirit of the teachings of Lathander, and Glinden and his wife have benefited. I have served the church well.~ */ GOTO 8
  IF ~Global("Cuckold","GLOBAL",6)
~ THEN REPLY #35987 /* ~I advised him to remind his wife of her duty to their vows. It seems to have worked.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55571)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55578 /* ~Cleric stronghold: Lathander was not served

I have not done well in the eyes of Lathander. I should have stressed that Glinden adopt a more self-sacrificing love for his wife. Instead, they are unhappy and church doctrine is unsatisfied.~ */ GOTO 10
  IF ~Global("Cuckold","GLOBAL",7)
~ THEN REPLY #35988 /* ~I told him to not make a big production about his wife's infidelity. They still despair.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55571)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55578 /* ~Cleric stronghold: Lathander was not served

I have not done well in the eyes of Lathander. I should have stressed that Glinden adopt a more self-sacrificing love for his wife. Instead, they are unhappy and church doctrine is unsatisfied.~ */ GOTO 11
  IF ~Global("Cuckold","GLOBAL",9)
~ THEN REPLY #35989 /* ~I advised him to murder his wife and her lover. This seemed best.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55571)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
EraseJournalEntry(55567)
EraseJournalEntry(55570)~ SOLVED_JOURNAL #55579 /* ~Cleric stronghold: My church has rejected me

My actions were so contrary to church teachings that I have been cast out. I no longer have the sanctuary I was granted. ~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #35990 /* ~This was best, in Lathander's eyes. Forgiveness is a great healing agent, and it can conquer the hardest heart. You have done very well in this matter. Your judgment is sound.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0 11.0
  SAY #35991 /* ~I shall have another young worshipper sent to you soon. You will continue to school them in the ways of Lathander. I know you will not fail us. I will return to evaluate you once again.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut81b")
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1
  SAY #35992 /* ~Ahh, but such a reliance on the vows themselves may make strains upon the heart. If they can function as a unit by following this course, then all is well, but perhaps it could have been better.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #35993 /* ~As well they might. Ignoring the problem will not cause it to go away. I shall have some counseling arranged for them. In the future, please advise more active solutions.~ */
  IF ~~ THEN DO ~AddexperienceParty(8000)
~ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 7.3
  SAY #35994 /* ~By the Morninglord! In whose estimation did you think this best?! I cannot imagine a greater lapse in judgment! You are not fit to guide people in the ways of Lathander!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 16.0 17.0 26.0
  SAY #35995 /* ~Consider yourself stripped of the title of Morninglord! You are no longer a priest of this or any other temple. Get out!~ */
  IF ~~ THEN DO ~SetGlobal("Stripped","GLOBAL",3)
SetGlobal("Duelmurder","GLOBAL",0)
SetGlobal("Faithless","GLOBAL",0)
SetGlobal("Cuckold","GLOBAL",0)
SetGlobal("Challenge","GLOBAL",0)
SetGlobal("Talonwar","GLOBAL",0)
~ SOLVED_JOURNAL #55579 /* ~Cleric stronghold: My church has rejected me

My actions were so contrary to church teachings that I have been cast out. I no longer have the sanctuary I was granted. ~ */ EXIT
END

IF WEIGHT #2 ~Global("Stripped","GLOBAL",3)
~ THEN BEGIN 14 // from:
  SAY #35996 /* ~Do not darken the eternal dawn of this place with your presence. Get out.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Global("Duelmurder","GLOBAL",5)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 15 // from:
  SAY #35997 /* ~Once more I have come to examine the advice you have given those in need. Tell me, how did you fare with Ti'Vael the dwarf? How did you advise him?~ */
  IF ~Dead("cltiva01")
~ THEN REPLY #35998 /* ~I told him to kill the witnesses of a crime he committed. Then I killed him for it.~ */ DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ GOTO 16
  IF ~!Dead("cltiva01")
~ THEN REPLY #35999 /* ~I told him to kill the witnesses of a crime he committed and never return here.~ */ DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ GOTO 16
  IF ~Dead("cltiva01")
~ THEN REPLY #36000 /* ~It... uh... worked out for the best. Yes, he's much better now.~ */ DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ GOTO 17
  IF ~!Dead("cltiva01")
~ THEN REPLY #36001 /* ~It... uh... worked out for the best. Yes, he's much better now.~ */ DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0 15.1
  SAY #36002 /* ~But... that is monstrous! Do you claim to walk in Lathander's light while dispensing such direction?! No, we will not tolerate this behavior... this lack of judgment!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 17 // from: 15.2 15.3
  SAY #36003 /* ~I had hoped you would at least reveal the ugliness you have perpetrated, but no, you choose to lie! You have been watched, albeit too late to change what you have wrought!~ */
  IF ~~ THEN GOTO 13
END

IF WEIGHT #4 ~Global("Duelmurder","GLOBAL",2)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 18 // from:
  SAY #36019 /* ~I have been speaking with some followers that belong to the guard, and they tell me that the dwarf Ti'Vael turned himself in on your advice. ~ */
  IF ~~ THEN DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55592 /* ~Cleric stronghold: Not the best for Lathander

Ti'Vael was perhaps not served as well as he could have. I should seek the more compassionate paths in my advice if I am to truly espouse the wisdom of the Morninglord.~ */ GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #36020 /* ~While the law is served in this case, I cannot help but wonder if the actual victims could not have been better provided for. Still, Ti'Vael will pay what penalty he thinks he must. ~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0 21.0 24.0
  SAY #36021 /* ~I shall have another of the faithful sent to you soon. School them in the ways of Lathander. I will return in a few days to see the outcome.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut81c")
~ EXIT
END

IF WEIGHT #5 ~Global("Duelmurder","GLOBAL",7)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 21 // from:
  SAY #36025 /* ~You are a fine sight for my eyes, <CHARNAME>. I heard of what you did for Ti'Vael, and I can't think of a more fitting end to this scenario. You have done Lathander proud.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55591 /* ~Cleric stronghold: Lathander is pleased

The advice I have given is well in line with the teachings of the Morninglord. Ti'Vael is a fine success of faith.~ */ GOTO 20
END

IF WEIGHT #6 ~Global("Duelmurder","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 22 // from:
  SAY #36027 /* ~I have spoken to some of the faithful that work in the city guard, and they tell me that Ti'Vael, the dwarf you counseled, has turned up dead.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55592 /* ~Cleric stronghold: Not the best for Lathander

Ti'Vael was perhaps not served as well as he could have. I should seek the more compassionate paths in my advice if I am to truly espouse the wisdom of the Morninglord.~ */ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #36030 /* ~He was killed by a group of mercenaries. The kin of the man he murdered apparently could not afford professionals, and their cut-rate cutthroats got a little overzealous in gathering facts.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #36031 /* ~Really, <CHARNAME>, the advice you gave him could have been a little more proactive and could have prevented this. If he had taken responsibility... well, what is done is done.~ */
  IF ~~ THEN DO ~AddexperienceParty(8000)
~ GOTO 20
END

IF WEIGHT #7 ~OR(4)
Global("Faithless","GLOBAL",1)
Global("Faithless","GLOBAL",2)
Global("Faithless","GLOBAL",3)
Global("Faithless","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 25 // from:
  SAY #36158 /* ~Word has reached me, <CHARNAME>, of how you dealt with the troubled girl that expressed doubt in her faith. I thought I should have a few words with you over it.~ */
  IF ~Global("Faithless","GLOBAL",1)
~ THEN DO ~EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
EraseJournalEntry(55570)
EraseJournalEntry(55567)~ JOURNAL #55579 /* ~Cleric stronghold: My church has rejected me

My actions were so contrary to church teachings that I have been cast out. I no longer have the sanctuary I was granted. ~ */ GOTO 26
  IF ~Global("Faithless","GLOBAL",2)
~ THEN DO ~EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55599 /* ~Cleric stronghold: Lathander prefers empathy

The Morninglord is appreciative of the importance of duty, but a more compassionate front would have served poor Rania better. ~ */ GOTO 27
  IF ~Global("Faithless","GLOBAL",3)
~ THEN DO ~EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55600 /* ~Cleric stronghold: Lathander is pleased

The compassionate way that I advised Rania has garnered me some respect among my peers. The Morninglord is well pleased. ~ */ GOTO 28
  IF ~Global("Faithless","GLOBAL",4)
~ THEN DO ~EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55601 /* ~Cleric stronghold: Lathander is disappointed

I was far too harsh on poor Rania. The Morninglord would have me act more compassionately to those in distress.~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #36159 /* ~I cannot imagine a more vile act than what you have done! This is unimaginable! You ordered the death of someone that sought our understanding? I question whether you comprehend Lathander's teachings at all.~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",0)
~ GOTO 13
END

IF ~~ THEN BEGIN 27 // from: 25.1
  SAY #36160 /* ~You did well in reminding her of the responsibility that comes with service to the church, but a more caring approach might have yielded better results. If we are not right for her, then we should see her provided for by another.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 25.2
  SAY #36161 /* ~I wanted to thank you for the caring way in which you advised the young lady. Even if she decides that service to Lathander is not for her, she will remember the charity she received.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
~ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 25.3
  SAY #36162 /* ~I was shocked to hear that you demanded her exile. Such a harsh stance is not the way of Lathander, and I should like you to consider carefully how you advise people from now on.~ */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 27.0 28.0 29.0
  SAY #36163 /* ~I will have another seeker sent to you shortly. Please be sure that your advice is consistent with the Morninglord's wont. I will return to see what has come of this in a few days.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut81d")
~ EXIT
END

IF WEIGHT #8 ~Global("Challenge","GLOBAL",2)
!Dead("clcoti01")
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 31 // from:
  SAY #36240 /* ~Please! What is the yelling about? The Morninglord's home should be tranquil; you will drive away the prayers of the needy with your current noise. Cotirso, I thought our problem settled.~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 20
END

IF ~~ THEN BEGIN 32 // from:
  SAY #36242 /* ~If you were the better choice, you would have the position. You were denied it fairly, not for any conspiratorial reason. Now you have drawn <CHARNAME> into a matter that should not have been their problem.~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 21
END

IF ~~ THEN BEGIN 33 // from:
  SAY #36244 /* ~No, Cotirso, <PRO_HESHE> has wisely chosen not to fight. You will not have your battle fought here today, nor will you have an easy out for your bruised ego. Cotirso, you should go home.~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 22
END

IF ~~ THEN BEGIN 34 // from:
  SAY #36246 /* ~Ahh, but it should be. Go home, Cotirso. We will speak when you have calmed.~ */
  IF ~~ THEN DO ~SetGlobal("Challenge","GLOBAL",5)
ActionOverride("clcoti01",EscapeArea())
~ EXIT
END

IF WEIGHT #9 ~Global("Challenge","GLOBAL",4)
!Dead("clcoti01")
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 35 // from:
  SAY #36247 /* ~Please! What is the yelling about? The Morninglord's home should be tranquil; you will drive away the prayers of the needy with your current noise. Cotirso, I thought our problem settled.~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 23
END

IF ~~ THEN BEGIN 36 // from:
  SAY #36249 /* ~<CHARNAME> has no need to fight you, though <PRO_HESHE> could have spared you the aggravation of demanding arbitration. So be it. If it is a clear and final decision, then you have it.~ */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #36250 /* ~Things stay as they are. Go home, Cotirso. ~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 24
END

IF ~~ THEN BEGIN 38 // from:
  SAY #36252 /* ~But it should be! Cotirso, your pride makes you vulnerable, and you will not serve the Morninglord by railing against what you cannot change. Go, please, and we will speak another time.~ */
  IF ~~ THEN DO ~SetGlobal("Challenge","GLOBAL",6)
ActionOverride("clcoti01",EscapeArea())
~ EXIT
END

IF WEIGHT #10 ~OR(2)
Global("Challenge","GLOBAL",1)
Dead("clcoti01")
Global("Talonwar","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 39 // from:
  SAY #36268 /* ~An unfortunate turn, this event with Cotirso. He chose the path he wished and followed it far from the light of Lathander. You had little choice in the matter, though it is still a shame. Such a shame.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55610 /* ~Cleric stronghold: A challenge

Cotirso's fate was his own, and the church has accepted that he took his life into his hands when he challenged me. ~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0 41.0 42.0
  SAY #36269 /* ~Now there is a more serious matter to attend to. There is trouble ahead for the entire temple if we do not act. I'm sure you will agree when you hear what I have to say. ~ */
  IF ~~ THEN GOTO 43
END

IF WEIGHT #11 ~Global("Challenge","GLOBAL",5)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 41 // from:
  SAY #36270 /* ~You were wise not to fall into the hole that Cotirso has dug for himself. He will need plenty of time to find his way back up to the light of Lathander. You may have saved him in the long run.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55611 /* ~Cleric stronghold: Cotirso is quieted

Lathander viewed my lack of offense against Cotirso as a good example of restraint. I am restored, and Cotirso has been sent to think about what transpired.~ */ GOTO 40
END

IF WEIGHT #12 ~Global("Challenge","GLOBAL",6)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 42 // from:
  SAY #36271 /* ~Well, that was unpleasant. <CHARNAME>, in the future, please do not aggravate those that are clearly not in control of all their wits. Cotirso needs a guide to the light of Lathander, not a shovel to help him dig.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55612 /* ~Cleric stronghold: Cotirso is pacified

Lathander viewed my lack of offense against Cotirso as a good example of restraint, though I should not have goaded him by threatening to take the matter up with our superiors. A calm front would have accomplished more.~ */ GOTO 40
END

IF ~~ THEN BEGIN 43 // from: 40.0
  SAY #36276 /* ~You are familiar with the teachings of Talos, are you not? Do not cringe at the name; Lathander prevents the Stormlord from seeing within these walls. Unfortunately, we have a more direct intrusion to worry about.~ */
  IF ~~ THEN REPLY #36291 /* ~From the Stormlord? They have coexisted with us for so long...~ */ GOTO 44
  IF ~~ THEN REPLY #36292 /* ~No doubt it shall be murderous in nature if the Raging One is involved.~ */ GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0 43.1
  SAY #36277 /* ~We have received word that we are to be attacked. In the spirit of true destruction, the Talassans have planned an all-out assault upon the Dawnbringer's house! We must move to prevent this at all costs!~ */
  IF ~~ THEN REPLY #36278 /* ~I certainly agree! What can I do?~ */ GOTO 45
  IF ~~ THEN REPLY #36279 /* ~What can we possibly do against an invasion of such a sort?~ */ GOTO 45
  IF ~~ THEN REPLY #36280 /* ~Should we seek a peaceful solution? Would they even listen?~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0 44.1 44.2
  SAY #36281 /* ~We must move against them in a way they will respect and fear. We must destroy their plans before they are finished. We must counter attack as a preliminary move.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #36282 /* ~This duty falls to you, <CHARNAME>. It is a task I had hoped I would never give, but it seems our two temples are destined to collide. The unfortunate thing is that the Talassans will delight in the destruction whether they win or not.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #36283 /* ~Tonight, <CHARNAME>, You must enter the Talassan temple and... and remove the threat to the coming of dawn. Kill Weathermistress Ada. She longs for our destruction, and she has given the order. You have little time, and the odds are great. Perhaps if Ada is struck down in the middle of their temple, they will think twice before attacking us. Be careful.~ */
  IF ~~ THEN DO ~SetGlobal("Challenge","GLOBAL",0)
SetGlobal("TalonWar","GLOBAL",1)
SetGlobal("TempleShout0904","GLOBAL",1)
~ UNSOLVED_JOURNAL #55619 /* ~Cleric stronghold: A strong offense

I have been directed to bring the fury of the Morninglord to bear upon the house of Talos. They were to attack the Dawnbringer's home, and we cannot allow it. I am to enter the den of the enemy and wreak horrible justice. This is my holy crusade. ~ */ EXIT
END

IF WEIGHT #17 /* Triggers after states #: 57 53 52 49 even though they appear after this state */
~Global("TalonWar","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
!Dead("talmiss")
Global("JoinLathander","GLOBAL",1)
~ THEN BEGIN 48 // from:
  SAY #36284 /* ~You must eliminate every threat to the Morninglord. It is not a pretty job, but this once, it is vital to our survival! Weathermistress Ada must be struck down!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~Global("TalonWar","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
OR(2)
Dead("talmiss")
Dead("talmiss2")
Global("JoinLathander","GLOBAL",1)
~ THEN BEGIN 49 // from:
  SAY #36285 /* ~<CHARNAME>. <CHARNAME>, you bear the wounds of battle and a great weight on your shoulders. I fear we set you a gruesome task, one that we had to wish on our gravest enemy.~ */
  IF ~~ THEN REPLY #36286 /* ~To serve is the finest of honors, despite the horrible ordeal of the job.~ */ GOTO 50
  IF ~~ THEN REPLY #36287 /* ~It is a great pleasure to destroy evil! Talos shall not trouble us again for some time.~ */ GOTO 50
  IF ~~ THEN REPLY #36288 /* ~It was far more taxing on the soul than the body. The dawn is stained red.~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.0 49.1 49.2
  SAY #36289 /* ~And through it all, you maintain the gait of a chosen of Lathander. You have earned some time for yourself. You need not concern yourself with duties here for a time.~ */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #36290 /* ~Please continue to enjoy the safety and convenience of the temple. I would ask that, though you are free of servitude for a time, keep the values of Lathander close to your heart and actions.~ */
  IF ~~ THEN DO ~AddexperienceParty(35000)
GiveGoldForce(1000)
SetGlobal("TalonWar","GLOBAL",2)
EraseJournalEntry(55617)
EraseJournalEntry(55619)
EraseJournalEntry(55621)
EraseJournalEntry(55622)
EraseJournalEntry(55623)
~ SOLVED_JOURNAL #55620 /* ~Cleric stronghold: A terrible toll

My vengeance has been brought down upon the house of Talos. They have been wiped out for now, and the house of the Morninglord will see the dawn in peace. I have been given time to... recover from my efforts, though I eagerly await a future call to service. ~ */ EXIT
END

IF WEIGHT #14 ~Global("TalonWar","GLOBAL",2)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 52 // from:
  SAY #36310 /* ~You have served beyond the call. You are welcome in the light of the Morninglord like few others.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 ~Global("TalonWar","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
NumDeadGT("talkni02",3)
Global("JoinHelm","GLOBAL",1)
~ THEN BEGIN 53 // from:
  SAY #36312 /* ~Your help has been greatly appreciated here, servant of Helm, but now that the brunt of the assault is over, it is time for the dawn to bring retribution. We shall kill that foul Weathermistress! Such evil cannot be permitted!~ */
  IF ~~ THEN REPLY #36313 /* ~Neither can this continuing slaughter. The Great Guard must step in to stop this!~ */ GOTO 54
  IF ~~ THEN REPLY #36314 /* ~I agree, but an assassination is not the answer. This is a city, not the frontier. Innocents will die.~ */ GOTO 54
  IF ~~ THEN REPLY #36377 /* ~I agree! I was supposed to stop you from retaliating, but this crime demands revenge!~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 53.0 53.1
  SAY #36316 /* ~You cannot condone what they have tried to do! You would stand in the way of righteousness? Of justice? Does not Helm stand for justice?~ */
  IF ~~ THEN REPLY #36317 /* ~There is no justice in slaughter. Due process applies to the divine like all others.~ */ GOTO 55
  IF ~~ THEN REPLY #36318 /* ~Helm stands for protection, and in this case, we must protect you from yourselves.~ */ GOTO 55
  IF ~~ THEN REPLY #36381 /* ~Perhaps we should destroy them, to protect more in the long term.~ */ GOTO 56
END

IF ~~ THEN BEGIN 55 // from: 54.0 54.1
  SAY #36319 /* ~Then we shall stand down for now, though we shall be vigilant where once we trusted. You are a voice of reason, and I thank you. <CHARNAME>, isn't it? May Lathander smile upon you for your wisdom.~ */
  IF ~~ THEN DO ~SetGlobal("TalonWar","GLOBAL",3)
EraseJournalEntry(55616)
EraseJournalEntry(55617)
EscapeArea()
~ SOLVED_JOURNAL #55621 /* ~Cleric stronghold: A terrible toll avoided

I have succeeded in appeasing Lathander's faithful such that they will not march on their enemy this night. Further bloodshed has been avoided.~ */ EXIT
END

IF ~~ THEN BEGIN 56 // from: 53.2 54.2
  SAY #36379 /* ~Then we will march on the Talassan temple this night! They shall fall before the wrath of the Morninglord! Stand aside and let the light batter down the darkness!~ */
  IF ~~ THEN DO ~SetGlobal("Talonwar","GLOBAL",4)
EscapeArea()
~ UNSOLVED_JOURNAL #55622 /* ~Cleric stronghold: A terrible toll to come

I have failed to appease the followers of Lathander. They march against Talos in anger tonight. While they may succeed this day, I can only see escalation on the horizon. ~ */ EXIT
END

IF WEIGHT #16 ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 57 // from:
  SAY #61127 /* ~May the Dawnlord bless you! Please excuse me, but my duties require me to talk to <CHARNAME>.~ */
  IF ~~ THEN EXIT
END
