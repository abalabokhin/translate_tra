// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TALVILON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TALVILON~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #16 /* Triggers after states #: 61 60 56 55 49 48 47 44 41 34 31 30 27 21 15 7 even though they appear after this state */
~Global("SpokenToVilon","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #35581 /* ~<CHARNAME>! Over here! I have words for you about your duties within the church!~ */
  IF ~~ THEN DO ~SetGlobal("SpokenToVilon","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #35582 /* ~You will have new tasks now that you are among the true faithful. You have many perks within the church, and payment in service is the exchange. We shall try you on some basic duties first.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #35583 /* ~As a favored of Talos, you will hear questions from the mewling dogs that seek the guidance of the Storm Lord. These weaklings seek guidance, and you are to give it.~ */
  IF ~~ THEN REPLY #35585 /* ~What if I do not want to help them?~ */ GOTO 3
  IF ~~ THEN REPLY #35586 /* ~How long will this service last?~ */ GOTO 4
  IF ~~ THEN REPLY #35587 /* ~A pleasure to serve in any way I can.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #35584 /* ~None of us do, of course! These worms are barely worthy of stepping upon the floor of the house of the Storm Lord! Nevertheless, you will hear them! ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #35588 /* ~We all take our turn guiding the foolish. I shall send a few your way, and if you do well, perhaps you will not need to speak to any more. We shall see.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #35589 /* ~You will not think so after a few whining fools try to beg for gold or some other paltry service. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #35590 /* ~For now, guide them in the way of Talos. You must do what is best for the church, and that is all. Anything less and you will have your honors stripped. Clear? I will check on you after each one.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut82a")
~ UNSOLVED_JOURNAL #55570 /* ~Cleric stronghold: I am to serve the faithful

In exchange for the honor of my position, I am to hear questions from the faithful and advise them as the dictates of the church require. I must pay particular attention to how my faith should properly handle the situation.~ */ EXIT
END

IF WEIGHT #0 ~OR(5)
Global("Cuckold","GLOBAL",5)
Global("Cuckold","GLOBAL",6)
Global("Cuckold","GLOBAL",7)
Global("Cuckold","GLOBAL",9)
Global("Cuckold","GLOBAL",10)
~ THEN BEGIN 7 // from:
  SAY #35591 /* ~Well, let's just see how you've managed to stumble along, shall we? How does the wisdom you dispense measure up to Talos and his goals?~ */
  IF ~Global("Cuckold","GLOBAL",5)
~ THEN REPLY #35660 /* ~I advised a merchant to forgive his wife her transgressions. They are happy now.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
EraseJournalEntry(55567)
EraseJournalEntry(55570)~ SOLVED_JOURNAL #55579 /* ~Cleric stronghold: My church has rejected me

My actions were so contrary to church teachings that I have been cast out. I no longer have the sanctuary I was granted. ~ */ GOTO 8
  IF ~Global("Cuckold","GLOBAL",6)
~ THEN REPLY #35661 /* ~I advised a man to remind his wife of her duty to their vows. It seems to have worked.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55581 /* ~Cleric stronghold: Not the best result for Talos

My advice to Glinden was not what Talos would have liked to see. Talos is the destroyer, and I should stress this in the future.~ */ GOTO 9
  IF ~Global("Cuckold","GLOBAL",7)
~ THEN REPLY #35662 /* ~I told a man to not make a big production about his wife's infidelity. They still despair.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55581 /* ~Cleric stronghold: Not the best result for Talos

My advice to Glinden was not what Talos would have liked to see. Talos is the destroyer, and I should stress this in the future.~ */ GOTO 10
  IF ~Global("Cuckold","GLOBAL",9)
~ THEN REPLY #35663 /* ~I advised a man to murder his wife and her lover. This seemed best.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55583 /* ~Cleric stronghold: Talos is pleased

My actions have pleased the church, being well in line with the dark teachings they espouse. Talos the Destroyer can well appreciate the misery I have caused.~ */ GOTO 11
  IF ~Global("Cuckold","GLOBAL",10)
~ THEN REPLY #35664 /* ~I advised a man to murder his wife and her lover, and then turned him in for the reward.~ */ DO ~EraseJournalEntry(55570)
EraseJournalEntry(55572)
EraseJournalEntry(55573)
EraseJournalEntry(55574)
~ SOLVED_JOURNAL #55583 /* ~Cleric stronghold: Talos is pleased

My actions have pleased the church, being well in line with the dark teachings they espouse. Talos the Destroyer can well appreciate the misery I have caused.~ */ GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #35653 /* ~Yes, yes, that's all very nice and happy. WHAT IN THE HELLS ARE YOU DOING?! Do you speak for Talos or do you not?! Talos is the Destroyer, the Raging One!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #35654 /* ~And you consider this a success? Do you understand the faith you are to promote? Talos is the god of destruction, of conflict! Where is the conflict in your solution?~ */
  IF ~~ THEN DO ~AddexperienceParty(8000)
~ GOTO 16
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #35655 /* ~Yes, that was a desirable choice. Their petty problems are hardly worth the ear of the church. Still, I'm sure there could have been greater destruction in the result. Keep this in mind in future. ~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 18
END

IF ~~ THEN BEGIN 11 // from: 7.3
  SAY #35656 /* ~Excellent. A lovely bit of destruction in the name of Talos, and I am sure the Storm Lord is pleased, though you did not take it the final step.~ */
  IF ~~ THEN DO ~AddexperienceParty(18000)
~ GOTO 19
END

IF ~~ THEN BEGIN 12 // from: 7.4
  SAY #35657 /* ~Ha HA! Marvelous! Death, destruction of vows, and coin for the church coffers on top! A fine coup against the forces of order. You will make a fine Stormlord. Here is your share of the reward.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
SetGlobal("Inspector","GLOBAL",1)
GiveGoldForce(200)~ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 8.0
  SAY #35675 /* ~Nowhere did Talos mention this "They are happy now"! No, I really do not think you understand the edicts of the Talassan faith!~ */
  IF ~~ THEN DO ~SetGlobal("Cuckold","GLOBAL",0)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0 30.0 37.0
  SAY #35676 /* ~I am sorry to say that it is my recommendation that you be stripped of your specialty priest status! You are no Stormlord!~ */
  IF ~~ THEN DO ~SetGlobal("Stripped","GLOBAL",1)
SetGlobal("Duelmurder","GLOBAL",0)
SetGlobal("Faithless","GLOBAL",0)
SetGlobal("Cuckold","GLOBAL",0)
SetGlobal("Challenge","GLOBAL",0)
SetGlobal("Talonwar","GLOBAL",0)
EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
EraseJournalEntry(55568)
EraseJournalEntry(55570)~ SOLVED_JOURNAL #55579 /* ~Cleric stronghold: My church has rejected me

My actions were so contrary to church teachings that I have been cast out. I no longer have the sanctuary I was granted. ~ */ EXIT
END

IF WEIGHT #1 ~Global("Stripped","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #35681 /* ~You disgust me. Get out of my sight.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 9.0
  SAY #35682 /* ~This is not a total loss, for I am sure they chafe within the confines of their duty and will eventually succumb to their inner sorrow. That will have to do, I guess.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #35684 /* ~Still, I would have you remember that you are a servant of Talos, and his will must be demonstrated in yours. Do try harder. ~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 10.0 12.0 17.0 20.0
  SAY #35686 /* ~I will summon another supplicant that wishes the church's ear. Listen well, and guide him in Talos's will. I will speak with you again in three days. You can tell me of the outcome then.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut82b")
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.0
  SAY #35694 /* ~I had arranged for Inspector Ardis to meet with you. He has in the past been most cooperative, especially in dealing with those that confess to certain acts.~ */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #35699 /* ~Still, a fine result and one to be proud of. You begin to seem more a Stormlord each day.~ */
  IF ~~ THEN GOTO 18
END

IF WEIGHT #2 ~Global("Duelmurder","GLOBAL",5)
~ THEN BEGIN 21 // from:
  SAY #35931 /* ~I have returned to evaluate your performance with those that seek the advice of our lord Talos. What have you to tell me about Ti'Vael the dwarf? How did his problem work out?~ */
  IF ~Dead("cltiva01")
!Global("Tattlemurder","GLOBAL",8)
!Global("Tattlemurder","GLOBAL",9)
~ THEN REPLY #35932 /* ~I told him to kill the witnesses of a crime he committed. Then I killed him for it.~ */ DO ~EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55589 /* ~Cleric stronghold: The spoils of wisdom

Talos is well pleased with how I handled Ti'Vael and his little murder problem. Right in line with the scripture.~ */ GOTO 22
  IF ~!Global("Tattlemurder","GLOBAL",8)
!Global("Tattlemurder","GLOBAL",9)
~ THEN REPLY #35933 /* ~I am not done with him just yet. I have plans to speak with Inspector Ardis.~ */ GOTO 24
  IF ~Global("Tattlemurder","GLOBAL",8)
~ THEN REPLY #35934 /* ~I told him to kill the witnesses to his crime, then turned him in for the reward.~ */ DO ~EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55589 /* ~Cleric stronghold: The spoils of wisdom

Talos is well pleased with how I handled Ti'Vael and his little murder problem. Right in line with the scripture.~ */ GOTO 25
  IF ~Global("Tattlemurder","GLOBAL",9)
~ THEN REPLY #35935 /* ~I told him to kill the witnesses to his crime, then killed him and gave his head to the guards.~ */ DO ~EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55589 /* ~Cleric stronghold: The spoils of wisdom

Talos is well pleased with how I handled Ti'Vael and his little murder problem. Right in line with the scripture.~ */ GOTO 26
  IF ~!Dead("cltiva01")
!Global("Tattlemurder","GLOBAL",8)
!Global("Tattlemurder","GLOBAL",9)
~ THEN REPLY #35936 /* ~I told him to kill the witnesses of a crime he committed, then told him to never return.~ */ DO ~EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
~ SOLVED_JOURNAL #55589 /* ~Cleric stronghold: The spoils of wisdom

Talos is well pleased with how I handled Ti'Vael and his little murder problem. Right in line with the scripture.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0 21.4
  SAY #35937 /* ~Interesting solution, and quite favorable in the eyes of Talos, I am sure. I wonder if there couldn't have been a way to profit more from it, but the destruction of the man's life is reward enough.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0 25.0 26.0
  SAY #35938 /* ~You have done well in service to the Storm Lord. I will have another young hopeful sent to you as soon as possible. I will return in a few days to review your accomplishments.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut82c")
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1
  SAY #35939 /* ~Be quick about it. I have to report on your value as a "servant" of the people. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from: 21.2
  SAY #35940 /* ~Well done! Death and destruction all around, a man's life ruined, and profit for the church as well. That he lives to suffer is even more fitting. ~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
GiveGoldForce(500)
~ GOTO 23
END

IF ~~ THEN BEGIN 26 // from: 21.3
  SAY #35941 /* ~Excellent! Destruction, death, and the damning of a soul to torment. Talos surely approves. ~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
GiveGoldForce(500)
~ GOTO 23
END

IF WEIGHT #3 ~Global("Duelmurder","GLOBAL",2)
~ THEN BEGIN 27 // from:
  SAY #36004 /* ~No need to tell me how your latest piece of advice turned out. You sent a man to confess his crimes to ease his soul and satisfy his sense of duty. I have only one thing to say.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #36005 /* ~What are you thinking? You missed a great opportunity here! He could have been provoked into more destruction, or some way might have been found to profit from his misfortune!~ */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0 33.0
  SAY #36006 /* ~I will have another supplicant sent to you, but you have to remember to keep your advice within the tenets of the guidance of Talos. I will return to evaluate you in a few days.~ */
  IF ~~ THEN DO ~ClearAllActions()
EraseJournalEntry(55582)
EraseJournalEntry(55584)
EraseJournalEntry(55585)
EraseJournalEntry(55586)
EraseJournalEntry(55587)
EraseJournalEntry(55588)
StartCutSceneMode()
StartCutScene("Cut82c")
~ SOLVED_JOURNAL #55590 /* ~Cleric stronghold: Not the best, but it will do

Talos would have preferred more direct destruction from my advice, even if the results are far from pleasant as they are.~ */ EXIT
END

IF WEIGHT #4 ~Global("Duelmurder","GLOBAL",7)
~ THEN BEGIN 30 // from:
  SAY #36007 /* ~You make me sick! Many witnessed your little display with that dwarven fool! This is not the way of Talos! Where is the destruction? Where is the mayhem? ~ */
  IF ~~ THEN DO ~SetGlobal("Duelmurder","GLOBAL",0)
~ GOTO 14
END

IF WEIGHT #5 ~Global("Duelmurder","GLOBAL",4)
~ THEN BEGIN 31 // from:
  SAY #36008 /* ~You may think you have nothing to report to me about your advice to the dwarf Ti'Vael, but I know better. A friend in the guard has informed me that he is dead. ~ */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #36009 /* ~He apparently was killed by a group hired by the family of the man he murdered. They were only to find out what really happened, but the group got a little... excited.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #36010 /* ~So your benign advice put him off his guard and got him killed. I question the method, but the results please the church. In the future, try to expand upon the chaos caused.~ */
  IF ~~ THEN GOTO 29
END

IF WEIGHT #6 ~OR(4)
Global("Faithless","GLOBAL",1)
Global("Faithless","GLOBAL",2)
Global("Faithless","GLOBAL",3)
Global("Faithless","GLOBAL",4)
~ THEN BEGIN 34 // from:
  SAY #36194 /* ~It is time to evaluate you once more, <CHARNAME>. I would have words with you about how you dealt with the young woman suffering from a lack of faith.~ */
  IF ~Global("Faithless","GLOBAL",1)
~ THEN DO ~EraseJournalEntry(55582)
EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55605 /* ~Cleric stronghold: Talos was well served

My actions with Rania have been praised. Her death was deserved, though some may ask questions in time. I shall have to be careful and look for a scapegoat.~ */ GOTO 35
  IF ~Global("Faithless","GLOBAL",2)
~ THEN DO ~EraseJournalEntry(55582)
EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55606 /* ~Cleric stronghold: Talos was well served

My actions with Rania have been praised, though death would have been a better reward for her questioning. ~ */ GOTO 36
  IF ~Global("Faithless","GLOBAL",3)
~ THEN DO ~EraseJournalEntry(55582)
EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
EraseJournalEntry(55570)
EraseJournalEntry(55568)~ GOTO 37
  IF ~Global("Faithless","GLOBAL",4)
~ THEN DO ~EraseJournalEntry(55582)
EraseJournalEntry(55595)
EraseJournalEntry(55596)
EraseJournalEntry(55597)
EraseJournalEntry(55598)
~ SOLVED_JOURNAL #55606 /* ~Cleric stronghold: Talos was well served

My actions with Rania have been praised, though death would have been a better reward for her questioning. ~ */ GOTO 38
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #36195 /* ~Fine work! We will not tolerate any display of questioning! If a follower of Talos appears weak, they are to be culled from the herd. ~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
~ GOTO 39
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #36196 /* ~You did well in chastising her for losing faith, though an outright beating might have been more persuasive. I heard her retort was abrasive; perhaps we should have the faithful school her in manners.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 40
END

IF ~~ THEN BEGIN 37 // from: 34.2
  SAY #36197 /* ~What kind of advice do you purport to give? It is certainly not the word of Talos! I may have to send a Talon to clean up your mess. We cannot appear as weak as you have portrayed us!~ */
  IF ~~ THEN DO ~SetGlobal("Faithless","GLOBAL",0)
~ GOTO 14
END

IF ~~ THEN BEGIN 38 // from: 34.3
  SAY #36198 /* ~You were right to order the banishing of the spineless wretch. The followers of Talos cannot appear to waiver in their faith. Better that she be cast out, or even killed!~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
~ GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 35.0
  SAY #36199 /* ~I would be careful though, as I am sure her death will cause someone to ask questions eventually. Nothing you can't take advantage of though, I am sure.~ */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 36.0 38.0 39.0
  SAY #36200 /* ~I will have another worthless toad sent to you for your wisdom shortly and check back on you in a day or so. Talos demands your service continue.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("Cut82d")
~ EXIT
END

IF WEIGHT #7 ~OR(2)
Global("Challenge","GLOBAL",2)
Global("Challenge","GLOBAL",4)
!Dead("clcoti01")
~ THEN BEGIN 41 // from:
  SAY #36222 /* ~What is all this mess about?! How dare you bring a personal grievance to the floor of the temple, Cotirso! Have you not received a clear enough message as is?~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 15
END

IF ~~ THEN BEGIN 42 // from:
  SAY #36224 /* ~It proves you are an ass that cannot accept rejection! You were passed over because we consider you incompetent! You would not have what you want even if you were the last acolyte in Athkatla!~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 16
END

IF ~~ THEN BEGIN 43 // from:
  SAY #36226 /* ~And we have bled you dry and cast you aside! Since you cannot take a hint, I shall make a more forceful suggestion! <CHARNAME>! Stop bending over for this fool and kill him! For Talos!~ */
  IF ~~ THEN EXTERN ~CLCOTI01~ 17
END

IF WEIGHT #8 ~Global("Challenge","GLOBAL",7)
~ THEN BEGIN 44 // from:
  SAY #36260 /* ~Well, <CHARNAME>, haven't you been busy? Quite the bit of skulduggery you have perpetrated. Talos cannot help but chuckle at the lengths you are willing to go for him and the spirit of destruction.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #36261 /* ~Turning Cotirso in for a crime you committed was sheer genius. Oh no, the church is not mad at all. He was a troublesome gnat anyway. No, you have helped us yet again.~ */
  IF ~~ THEN DO ~AddexperienceParty(30000)
GiveGoldForce(700)
EraseJournalEntry(55582)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55616 /* ~Cleric stronghold: Cotirso is finished

Talos was especially appreciative of the way I framed Cotirso, removing an enemy while cashing in on the reward for Rania's murder, which I myself committed. Talos be praised indeed.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0 47.0 50.0
  SAY #36262 /* ~Now that this bit of ridiculousness is out of the way, it is time for a true test of your faith in the ways of Talos. You shall have the honor of a great and holy task, a grand destruction to relish for ages.~ */
  IF ~~ THEN GOTO 51
END

IF WEIGHT #9 ~Global("Challenge","GLOBAL",1)
~ THEN BEGIN 47 // from:
  SAY #36272 /* ~Again you sow beautiful chaos and destruction right here in the home of Talos! If only Cotirso's destruction could have been extended, to make it all the more enjoyable.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
EraseJournalEntry(55582)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55615 /* ~Cleric stronghold: Cotirso is dead

It would seem that the personal grievance brought forth by Cotirso was best remedied by killing him. Talos be praised.~ */ GOTO 46
END

IF WEIGHT #10 ~OR(2)
Global("Challenge","GLOBAL",2)
Global("Challenge","GLOBAL",3)
Dead("clcoti01")
~ THEN BEGIN 48 // from:
  SAY #36273 /* ~I cannot fathom how you, a promising young Stormlord, would almost submit before that Cotirso fool. The one saving grace is that he is now dead.~ */
  IF ~~ THEN DO ~AddexperienceParty(8000)
EraseJournalEntry(55582)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55615 /* ~Cleric stronghold: Cotirso is dead

It would seem that the personal grievance brought forth by Cotirso was best remedied by killing him. Talos be praised.~ */ GOTO 50
END

IF WEIGHT #11 ~Global("Challenge","GLOBAL",4)
Dead("clcoti01")
~ THEN BEGIN 49 // from:
  SAY #36274 /* ~Did you really need the advice of another to tell you how to deal with that Cotirso fool? The one saving grace is that he is now dead.~ */
  IF ~~ THEN DO ~AddexperienceParty(13000)
EraseJournalEntry(55582)
EraseJournalEntry(55607)
EraseJournalEntry(55608)
EraseJournalEntry(55609)
~ SOLVED_JOURNAL #55615 /* ~Cleric stronghold: Cotirso is dead

It would seem that the personal grievance brought forth by Cotirso was best remedied by killing him. Talos be praised.~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 48.0 49.0
  SAY #36275 /* ~In the future, kindly remember the power you are supposed to wield in the name of Talos. Let no one malign your work or claim they could do it better. No one.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 51 // from: 46.0
  SAY #36320 /* ~Do you know well the name of the Morninglord, Lathander? Remember it well, for it is the name of the enemy. On them you will call down the thunder in the holy cause of death and mayhem.~ */
  IF ~~ THEN REPLY #36322 /* ~It will be a pleasure. What is the occasion?~ */ GOTO 52
  IF ~~ THEN REPLY #36323 /* ~Any excuse to howl the name of Talos is welcome.~ */ GOTO 52
END

IF ~~ THEN BEGIN 52 // from: 51.0 51.1
  SAY #36321 /* ~The time has come to flex the might of the Talassan faith! A great and flowing destruction must be made to fall on the enemies of the church! You will be the instrument of chaos!~ */
  IF ~~ THEN REPLY #36324 /* ~Tell me what I must do! Guide me, and I shall destroy!~ */ GOTO 53
  IF ~~ THEN REPLY #36325 /* ~The time for talk is over! What would you have me do?~ */ GOTO 53
  IF ~~ THEN REPLY #36326 /* ~All fear us now. What more must I do?~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0 52.1 52.2
  SAY #36327 /* ~You must go to the Lathanderian temple and strike at the sun snake's head. Kill Dawnmaster Kreel and show the sun fools the true fury of Talos!~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #36328 /* ~Go! And do not return until you have stilled the heart of Kreel.~ */
  IF ~~ THEN DO ~SetGlobal("Challenge","GLOBAL",0)
SetGlobal("Talonwar","GLOBAL",1)
SetGlobal("TempleShout0902","GLOBAL",1)
~ UNSOLVED_JOURNAL #55623 /* ~Cleric stronghold: A glorious battle to come!

I have been given the blessing of Talos and the sacred duty to deliver his wrath! The Lathanderian temple will be cleansed tonight! My wrath shall be terrible and beautiful!~ */ EXIT
END

IF WEIGHT #12 ~Global("Talonwar","GLOBAL",1)
!Dead("dawnmas")
~ THEN BEGIN 55 // from:
  SAY #36329 /* ~You have not yet killed Dawnmaster Kreel! Do not return until he is dead! Go! You are the instrument of doom!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~Global("Talonwar","GLOBAL",1)
Dead("dawnmas")
~ THEN BEGIN 56 // from:
  SAY #36330 /* ~The rumblings of what you have done travel to the far realms of the planes themselves. Imagine the rage of the Morninglord! It is beautiful! Talos screams in laughter!~ */
  IF ~~ THEN REPLY #36332 /* ~I did what I was bid. It was my duty.~ */ GOTO 57
  IF ~~ THEN REPLY #36333 /* ~It was a wonderful slaughter! My boots are thick with blood!~ */ GOTO 57
  IF ~~ THEN REPLY #36334 /* ~The fool's death was effective. We are truly feared!~ */ GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1 56.2
  SAY #36331 /* ~You! You are the scythe that cuts away the filth and waste that inhabits the dawn. You have served and earned a truly respectable number of enemies! Your life shall be the model of Talassan chaos!~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #36335 /* ~Now, consider your duties here beneath you. They are not worthy of your time. You have sanctuary here, but feel free to take time for yourself in all things. No more mewling supplicants for you.~ */
  IF ~~ THEN GOTO 59
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #36336 /* ~Go with Talos, and let your footfalls crush the hopes of the peaceful everywhere! ~ */
  IF ~~ THEN DO ~AddexperienceParty(35000)
GiveGoldForce(2000)
SetGlobal("Talonwar","GLOBAL",2)
EraseJournalEntry(55582)
EraseJournalEntry(55617)
EraseJournalEntry(55619)
EraseJournalEntry(55621)
EraseJournalEntry(55622)
EraseJournalEntry(55623)
~ SOLVED_JOURNAL #55624 /* ~Cleric stronghold: The carnage has freed me

I have cleansed the Lathanderian temple and earned a reprieve from common acolyte duties. Still, I await further calls to service with excitement. Talos be praised!~ */ EXIT
END

IF WEIGHT #14 ~Global("Talonwar","GLOBAL",2)
~ THEN BEGIN 60 // from:
  SAY #36337 /* ~The destroyer returns! Welcome, Stormlord. Know your very shadow is respected here. Just don't stay too long lest your many enemies track you here. No offense.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #15 ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 61 // from:
  SAY #61128 /* ~Away fool! I speak to none but <CHARNAME>!~ */
  IF ~~ THEN EXIT
END
