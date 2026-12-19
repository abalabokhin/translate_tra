// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MINSCJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MINSCJ~

IF ~  ReputationGT(Player1,13)
Global("MinscGoodRep","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #2632 /* ~We do good things here! All will remember the heroes that are Minsc and Boo and you! ~ [MINSC78] */
  IF ~~ THEN REPLY #2644 /* ~Minsc, we'll not make friends with you boasting about what heroes we are. ~ */ GOTO 3
  IF ~~ THEN REPLY #2645 /* ~Right you are, Minsc. Only good things will come from the examples we set. ~ */ GOTO 2
  IF ~~ THEN REPLY #2646 /* ~Er, yes. Now let's get going before we draw a crowd. No need to flaunt our deeds. ~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #2648 /* ~Nonsense! All enjoy the sight of heroes. We'll be the talk of the town for days! Wave to the nice people, Boo. Wave to the nice hamster, people. WAVE!~ */
  IF ~~ THEN DO ~SetGlobal("MinscGoodRep","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #2650 /* ~Yes! Lead evil by example, and one day we need no longer put the boots to those that stray off the path of goodness into the muck and bile of villainy and track great bloody footprints across our lily-white tiles! Boo will have clean wood shavings, you evil bastards!~ */
  IF ~~ THEN REPLY #2668 /* ~Ooookaaaay.~ */ DO ~SetGlobal("MinscGoodRep","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0
  SAY #2651 /* ~Good has no need of low profiles! There is no shame in boasting if one follows through, and I am not about to keep my voice low! Perhaps Boo will, but not I!~ */
  IF ~~ THEN DO ~SetGlobal("MinscGoodRep","LOCALS",1)
~ EXIT
END

IF ~  ReputationGT(Player1,15)
Global("MinscGoodRep2","LOCALS",0)
~ THEN BEGIN 4 // from:
  SAY #2669 /* ~We follow the path that surely leads to glory! Boo is proud to be here, I can tell.~ [MINSC79] */
  IF ~~ THEN REPLY #2670 /* ~It is not worthy of such a fuss, Minsc. A simple, uninspiring act of charity.~ */ DO ~SetGlobal("MinscGoodRep2","LOCALS",1)
~ GOTO 5
  IF ~~ THEN REPLY #2671 /* ~And he should be! We are the righteous standard by which others are judged!~ */ DO ~SetGlobal("MinscGoodRep2","LOCALS",1)
~ GOTO 6
  IF ~~ THEN REPLY #2672 /* ~I am not trying to please your rodent. I do this because it will benefit me in the long term.~ */ DO ~SetGlobal("MinscGoodRep2","LOCALS",1)
~ GOTO 7
  IF ~~ THEN REPLY #2673 /* ~Minsc, have you considered getting restorative magic for that head of yours? ~ */ DO ~SetGlobal("MinscGoodRep2","LOCALS",1)
~ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #2674 /* ~Then say it louder! We must inspire fear in evil! Quiet tales of hamsters are foolish, but a man and his hamster that tear evil limb from limb? That's scary!~ */
  IF ~~ THEN REPLY #2675 /* ~I only help because it's profitable to do so! I am not some traveling charity show!~ */ GOTO 8
  IF ~~ THEN REPLY #2679 /* ~Eeeh, yes, though I don't think you will be scaring quite who you expect.~ */ GOTO 9
  IF ~~ THEN REPLY #2680 /* ~How do I get out of this dog and pony show?~ */ GOTO 10
  IF ~~ THEN REPLY #2681 /* ~Ahh, what the hell. Right-o, Minsc! Our deeds will ring in the evil ears we box and label "Do not open 'til midwinter fest"!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.3
  SAY #2676 /* ~Now you are speaking the language of Minsc! Next we must get you a hamster! Or perhaps an ice weasel, whatever your tastes.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #2677 /* ~It's good that I know you are kidding. I would hate to have to cleanse my own party of evil. Always strive to be on the safe end of the justice boot.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3 5.0
  SAY #2678 /* ~I know I think clearly because Boo tells me so. That is enough for me, though it never seems to be enough for anyone else. Their loss, for I am content.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #2682 /* ~As long as some are scared and tell the rest, that is all that matters. Come, we must press on against the tide of naughtiness. Mind your step.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.2
  SAY #2683 /* ~I don't understand the reference, but Boo enjoyed it. An omen of good things... or of horrible and humorous death, I am not sure which.~ */
  IF ~~ THEN GOTO 231
END

IF ~  ReputationGT(Player1,18)
Global("MinscGoodRep3","LOCALS",0)
~ THEN BEGIN 11 // from:
  SAY #2684 /* ~These acts will place our names in the songs of skalds and bards from here to my home! There can be no doubt.~ [MINSC80] */
  IF ~~ THEN DO ~SetGlobal("MinscGoodRep3","LOCALS",1)
~ EXIT
END

IF ~  ReputationLT(Player1,7)
Global("MinscBadRep","LOCALS",0)
~ THEN BEGIN 12 // from:
  SAY #2685 /* ~I will not tolerate actions such as this! We should strive to be just and fair.~ [MINSC81] */
  IF ~~ THEN DO ~SetGlobal("MinscBadRep","LOCALS",1)
~ EXIT
END

IF ~  ReputationLT(Player1,3)
Global("MinscBadRep2","LOCALS",0)
~ THEN BEGIN 13 // from:
  SAY #2689 /* ~When making a glorious egg dish of goodness, I understand some eggs must be broken. But actions such as this are... simply deplorable!~ [MINSC82] */
  IF ~~ THEN REPLY #2690 /* ~Do you think before you speak, or do words just stumble out on their own?~ */ DO ~SetGlobal("MinscBadRep2","LOCALS",1)
~ GOTO 14
  IF ~~ THEN REPLY #2691 /* ~You are right, Minsc. I shall try to be nicer in my dealings with people. Yes, I shall try. ~ */ DO ~SetGlobal("MinscBadRep2","LOCALS",1)
~ GOTO 15
  IF ~~ THEN REPLY #2692 /* ~It was a momentary lapse, though I can see how this might be profitable. ~ */ DO ~SetGlobal("MinscBadRep2","LOCALS",1)
~ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #2693 /* ~Words are just loud air. Actions must take priority in my mind. A phrase might cause some discomfort, but it is good deeds that cause evil the most pain.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.1
  SAY #2694 /* ~That is all that can be asked. A crusade might be better, but few have the focus required. I will be the example if anyone wishes to follow in my wake.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.2
  SAY #2695 /* ~A hero needs no profit. A sword is just a few coins; armor is only a few more. No, it is evil that needs gold to fund their machinations, not heroes.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("MinscComplain","LOCALS",0)
HPLT(Myself,20)
Global("MinscInjured","LOCALS",0)
~ THEN BEGIN 17 // from:
  SAY #2696 /* ~I, uh... I could use a bit of a lie-down... lest I drop Boo on the battlefield. Have we a healer near?~ [MINSC83] */
  IF ~~ THEN REPLY #2697 /* ~Hang in there, big fella. We'll get you fixed up as soon as possible.~ */ DO ~SetGlobal("MinscInjured","LOCALS",1)
~ GOTO 18
  IF ~~ THEN REPLY #2698 /* ~Suck it up, Minsc! I never figured the big and powerful Minsc for a weakling!~ */ DO ~SetGlobal("MinscInjured","LOCALS",1)
~ GOTO 19
  IF ~~ THEN REPLY #2699 /* ~You must be patient, Minsc. We are not always in the best circumstance for quick healing.~ */ DO ~SetGlobal("MinscInjured","LOCALS",1)
~ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #2700 /* ~Yes, that would be best. I should not like evil to get the jump on a weakened Minsc. We must be at our best for the fight to come.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.1
  SAY #2701 /* ~Minsc is no weakling! I have survived more than you could bear! It is just unwise to let wounds go untreated! Enemies will find their work half done already!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #2702 /* ~I know this, but Boo worries. ~ */
  IF ~~ THEN EXIT
END

IF ~  Global("MinscComplain","LOCALS",0)
HPLT(Myself,20)
Global("MinscInjured","LOCALS",1)
~ THEN BEGIN 21 // from:
  SAY #2703 /* ~Ugh! We must rest and get healthy. It would not do for us to be caught unsuspecting with Minsc in this kind of shape.~ [MINSC84] */
  IF ~~ THEN DO ~SetGlobal("MinscInjured","LOCALS",2)
~ EXIT
END

IF ~  Global("MinscComplain","LOCALS",0)
HPLT(Myself,20)
Global("MinscInjured","LOCALS",2)
~ THEN BEGIN 22 // from:
  SAY #2704 /* ~I do not get through many battles without injury. Why is Minsc always on the front line taking damage? ~ [MINSC85] */
  IF ~~ THEN REPLY #2707 /* ~Are you a freakishly large juggernaut that charges at the drop of a hat? Just a guess on my part.~ */ DO ~SetGlobal("MinscInjured","LOCALS",3)
~ GOTO 23
  IF ~~ THEN REPLY #2708 /* ~But you have deferred damage away from another. That is a valiant sacrifice, Minsc.~ */ DO ~SetGlobal("MinscInjured","LOCALS",3)
~ GOTO 24
  IF ~~ THEN REPLY #2709 /* ~Do you wish to cower away from battle? I would not have expected such from you. ~ */ DO ~SetGlobal("MinscInjured","LOCALS",3)
~ GOTO 25
  IF ~~ THEN REPLY #2711 /* ~If you continue to complain, I shall make certain you are left on the battlefield altogether. ~ */ DO ~SetGlobal("MinscInjured","LOCALS",3)
~ GOTO 26
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #2713 /* ~Perhaps I am a touch quick to combat, but I temper my temper with common sense about who I should attack. What? I do too! Why does Boo snicker?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #2717 /* ~If I protect more people by being at the forefront, then so be it! I shall charge in an instant and make my enemies sorry they were born as bad as they are! ~ */
  IF ~~ THEN GOTO 234
END

IF ~~ THEN BEGIN 25 // from: 22.2
  SAY #2735 /* ~If that is what you think, then you do not know Minsc. I never cower! Boo does, but he fears being underfoot. I do not! I am the over-foot placing evil at end-of-boot!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 22.3
  SAY #2774 /* ~If you don't care about your party, then it will be you that is left on the battlefield eventually! I can only fight as long as I have my health...~ */
  IF ~~ THEN GOTO 235
END

IF ~~ THEN BEGIN 27 // from:
  SAY #2486 /* ~Boo points, I punch! Is very simple relationship, but it is effective. ~ [MINSC49] */
  IF ~~ THEN EXTERN ~BKORGAN~ 23
END

IF ~~ THEN BEGIN 28 // from:
  SAY #3022 /* ~Boo is a fine friend, and powerful in ways you don't let yourself see! To insult Boo is to insult all things small that try hard. Oh, and Minsc as well.~ */
  IF ~~ THEN EXTERN ~BKORGAN~ 24
END

IF ~~ THEN BEGIN 29 // from:
  SAY #14216 /* ~Boo is no rat, tiny one. He is a space hamster, and he will go for the eyeballs of children who call him rat.~ */
  IF ~~ THEN EXTERN ~BRAT1~ 1
END

IF ~~ THEN BEGIN 30 // from:
  SAY #14247 /* ~No. I have had enough of tiny people trying to steal Boo. Away!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 31 // from:
  SAY #14311 /* ~Stupid is as stupid does, young one. So says Boo.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #14496 /* ~No! Boo is NOT for eating! Boo is mighty and wise and probably quite stringy. Er, and he is my companion!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 33 // from:
  SAY #14533 /* ~I am sorry. I am only for Boo and my witch.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #15154 /* ~<CHARNAME> decides if I enjoy my spirits. Such friendly froth sometimes makes me dizzy, but I thank you for the offer. So does Boo.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #15461 /* ~I am not impressed by fighting slaves. But I would CRUSH any true opponent who dared to face me!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 36 // from:
  SAY #15959 /* ~You are coming from Rashemen? I remember it fondly and hope to take Boo to see it once I have completed my dajemma.~ */
  IF ~~ THEN EXTERN ~SHOP03~ 6
END

IF ~~ THEN BEGIN 37 // from:
  SAY #15960 /* ~No. Boo is my hamster. And Boo is my friend.~ */
  IF ~~ THEN EXTERN ~SHOP03~ 7
END

IF ~~ THEN BEGIN 38 // from:
  SAY #24851 /* ~Yes? You talking to Minsc?~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 1
END

IF ~~ THEN BEGIN 39 // from:
  SAY #24855 /* ~Boo says such a sphere will not fit into my pocket. If I can't carry it with me, it's just not a good buy.~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 2
END

IF ~~ THEN BEGIN 40 // from:
  SAY #24858 /* ~Yes indeed. Boo is exceptionally smart for a hamster. Smarter than all the hucksters in Calimshan.~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 3
END

IF ~~ THEN BEGIN 41 // from:
  SAY #24861 /* ~He mutters occasionally about fellow hamsters that will kill you all, but he is just moody, so don't worry. See how he glares? Shhh, we should leave him be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #25009 /* ~Nobody cheats Minsc! If somebody dares to cheat me, they are in for a boot-stomping adjustment to their moral value systems!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 43 // from:
  SAY #25370 /* ~I am always willing to help those in need! I will give your troubles the one-two boot-stomp of goodness! ~ */
  IF ~~ THEN EXTERN ~RADEEL~ 6
END

IF ~~ THEN BEGIN 44 // from:
  SAY #25375 /* ~I sometimes feel lost, but Boo tells me where to go. Boo points, I punch! Well, Boo actually just kind of runs, but I still punch! Yes, sir!~ */
  IF ~~ THEN EXTERN ~RADEEL~ 7
END

IF ~~ THEN BEGIN 45 // from:
  SAY #25378 /* ~Boo knows everything and is ever so willing to help others. You... you are kind to animals, aren't you? Rodents in particular?~ */
  IF ~~ THEN EXTERN ~RADEEL~ 8
END

IF ~~ THEN BEGIN 46 // from:
  SAY #25380 /* ~Boo doesn't like rats either. Something about their tails makes him... edgy, and you don't know creepy until you've seen an edgy hamster! ~ */
  IF ~~ THEN GOTO 232
END

IF ~~ THEN BEGIN 47 // from:
  SAY #25385 /* ~Yes, Boo is friend to all. Such greatness, packed into a small, furry bundle of goodness.~ */
  IF ~~ THEN EXTERN ~RADEEL~ 10
END

IF ~~ THEN BEGIN 48 // from:
  SAY #25452 /* ~Eh? You are speaking of me? How do you know this?~ */
  IF ~~ THEN EXTERN ~CELVAN~ 1
END

IF ~~ THEN BEGIN 49 // from:
  SAY #25589 /* ~No. I do not act. I fight, and fight for real.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #25649 /* ~I am sorry, little halfling.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from:
  SAY #25686 /* ~Why does this impish halfling jump around me like that? Is he dancing? Boo likes it when halflings dance around!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #25807 /* ~I think this is good for you. Boo also is sending his congratulations.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #26277 /* ~I might join your hunt another time, but seabirds make Boo uncomfortable. It is best I spare them his wrath. Yes, best for all! But I must go now, little one.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #27689 /* ~Boo is no pet... he is a fine companion for Minsc. But he seems to like you anyway.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from:
  SAY #29580 /* ~Perhaps people just need a swift kick in the punctuals! ~ */
  IF ~~ THEN EXTERN ~PEHLLUS~ 9
END

IF ~~ THEN BEGIN 56 // from:
  SAY #29582 /* ~No, I seldom have time for reading. Too much work to be done! ~ */
  IF ~~ THEN EXTERN ~PEHLLUS~ 10
END

IF ~~ THEN BEGIN 57 // from:
  SAY #29662 /* ~Why? In beloved Rashemen, if things don't work, we encourage them with a loving backhand of productivity!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #29838 /* ~A thinking game! Minsc knows the answer then! Evil ends in death, because I put my foot in its backside!~ */
  IF ~~ THEN EXTERN ~RIFTG01~ 13
END

IF ~~ THEN BEGIN 59 // from:
  SAY #29839 /* ~Oops. I apologize.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from:
  SAY #29854 /* ~This is a foolish question! Who travels with you? Minsc does! What else matters?~ */
  IF ~~ THEN EXTERN ~RIFTG01~ 16
END

IF ~~ THEN BEGIN 61 // from:
  SAY #29857 /* ~Oops. I apologize. Next time, I let Boo answer.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from:
  SAY #30107 /* ~You cannot have Boo, little girl! But you may pet him and make pretty cooing noises if you wishes.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from:
  SAY #33134 /* ~Boo is not food, <CHARNAME>. Maybe I should throw you to the cute little meat-eaters and see how you like it?~ */
  IF ~~ THEN EXTERN ~OBSHAL03~ 4
END

IF ~~ THEN BEGIN 64 // from:
  SAY #38668 /* ~This is silly! Buttons are not how one escapes dungeons! I would smash the button and rain beatings liberally down on the wizard for playing such a trick!~ */
  IF ~~ THEN EXTERN ~AATAQAH~ 23
END

IF ~~ THEN BEGIN 65 // from:
  SAY #38696 /* ~Irenicus? There is a special place in my bootprint for him, and I shall fill it in the name of Dynaheir! Such evil to keep forest spirits locked away!~ */
  IF ~~ THEN EXTERN ~IDRYAD2~ 16
END

IF ~~ THEN BEGIN 66 // from:
  SAY #38723 /* ~I would hate being forgotten in a bottle. It might depend somewhat on the type of bottle, but overall I expect the effect would be similar. It is not right.~ */
  IF ~~ THEN EXTERN ~LIFE2~ 2
END

IF ~~ THEN BEGIN 67 // from:
  SAY #38764 /* ~We must help this child! I will find who took his mother and teach them a thing or three about decency, respect, and keeping their hands off of people's parents!~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34112 /* ~Find the boy's mother inside the circus tent

A little boy is lost outside of the circus tent while his mother is apparently trapped inside. I will see if she is still within.~ */ EXIT
END

IF ~~ THEN BEGIN 68 // from:
  SAY #38774 /* ~Owl wizards?~ */
  IF ~~ THEN EXTERN ~BYSTAND2~ 17
END

IF ~~ THEN BEGIN 69 // from:
  SAY #38779 /* ~It is no risk! Not so long as we have swords and braveness to the brim of the tall glass of goodness! Right, Boo?~ */
  IF ~  !IfValidForPartyDialogue("Yoshimo")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 25
END

IF ~~ THEN BEGIN 70 // from:
  SAY #38911 /* ~I will protect my witch! EVIL SHALL SUFFER AT THE HANDS OF MINSC AND HIS WITCH! WOE TO THOSE WHO WOULD BRING DANGER TO AERIE!~ */
  IF ~~ THEN EXTERN ~QUAYLE~ 32
END

IF ~~ THEN BEGIN 71 // from:
  SAY #38936 /* ~<CHARNAME>! We must aid him! Evil stands before me and demands a quick kick in the posterior!~ */
  IF ~~ THEN DO ~Attack("SlumsMugger4")
ActionOverride("Mazzy",Attack("SlumsMugger2"))
~ EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #38943 /* ~I will not stand and watch men carting slaves! THEY SHALL FEEL MY BLADE AND BOOT AND BACKHAND AS WELL! GO FOR THE EYES, BOO, GO FOR THE EYES!~ */
  IF ~~ THEN DO ~Attack("SlumsSlaver2")
~ EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #38960 /* ~Hmmm... the sphere is awfully big for only 500 gold pieces. It might be a good bargain. What say you, Boo?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 143
END

IF ~~ THEN BEGIN 74 // from:
  SAY #39182 /* ~We shall go and save the village for the boy! I will crush the evil! All of the evil! Even the small, rodent-sized evil... although that is more Boo's job.~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jaheira")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 44
  IF ~  !IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 320
END

IF ~~ THEN BEGIN 75 // from:
  SAY #39270 /* ~They throw this man into a pit with a wild beast? This is a crime against man AND nature! They will surely feel my wrath for this travesty!~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut02c")
~ EXIT
END

IF ~~ THEN BEGIN 76 // from:
  SAY #39288 /* ~We are going to free this warrior and his people? This is a task of great honor! We shall be great heroes for this, heroes doing heroic things for all to see!~ */
  IF ~~ THEN EXTERN ~HENDAK~ 9
END

IF ~~ THEN BEGIN 77 // from:
  SAY #39353 /* ~This man is a great evil if he does such things! The shining blades of goodness must be raised against him! Justice demands a painful, pointy thrashing!~ */
  IF ~~ THEN EXTERN ~HENDAK~ 6
END

IF ~~ THEN BEGIN 78 // from:
  SAY #39365 /* ~More children kept as slaves! Boo is outraged by the evil that leaps about this city like a hot-footed weasel! We must save the children, <CHARNAME>, we must!~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~HENDAK~ 24
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 323
  IF ~  !IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 33
END

IF ~~ THEN BEGIN 79 // from:
  SAY #39403 /* ~It cannot be! I would sooner tear out my eyes than strike down innocent animals! Well, perhaps only one eye... but do not think me any less incensed!~ */
  IF ~  !IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Korgan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 87
  IF ~  !IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 51
END

IF ~~ THEN BEGIN 80 // from:
  SAY #39410 /* ~You will not! I will fight to save each and every creature, dwarf! The forest feeds and nurtures, and I will not hesitate to put a birch up your backside!~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 52
END

IF ~~ THEN BEGIN 81 // from:
  SAY #39411 /* ~Why? I have never heard such head-biting villainy, except perhaps in the larger cities, but what passes for entertainment these days is not for me to decide.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 53
END

IF ~~ THEN BEGIN 82 // from:
  SAY #39412 /* ~Your strange jest is wearing thin, dwarf. I suggest you sate yourself with chicken in the proper place and time, and leave the woodland creatures as they were.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 83 // from:
  SAY #39419 /* ~You insult <CHARNAME>, and you insult Minsc! There will be liberal butt-kicking now!~ */
  IF ~~ THEN DO ~Attack("amalas")
~ EXIT
END

IF ~~ THEN BEGIN 84 // from:
  SAY #39425 /* ~You pay for dogs to fight in this filthy place? You cannot imagine my anger! I shall find properly heroic companions elsewhere if you continue such outrages!~ */
  IF ~~ THEN DO ~ClearAllActions()
SetGlobal("SurlyFight","AR0406",1)
~ EXIT
END

IF ~~ THEN BEGIN 85 // from:
  SAY #39591 /* ~Irenicus? There is a special place in my bootprint for him, and I shall fill it in the name of Dynaheir! Such evil to keep forest spirits locked away here!~ */
  IF ~~ THEN EXTERN ~IDRYAD2~ 15
END

IF ~~ THEN BEGIN 86 // from:
  SAY #40230 /* ~What? No, Boo is no glove! Boo is a hamster, and far more than a handful if he wishes, tiny woman!~ */
  IF ~~ THEN EXTERN ~ARNGRL01~ 11
END

IF ~~ THEN BEGIN 87 // from:
  SAY #42222 /* ~A brave man has fallen here, but that is no cause to hurl insults at the living. Here, Boo shall comfort you.~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 341
END

IF ~~ THEN BEGIN 88 // from:
  SAY #44075 /* ~Pirate Lord? Such a name does not conjure images of righteous behavior. Stand still a moment and let Boo have a look at you.~ */
  IF ~  !IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~PPDESH~ 14
  IF ~  IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~YOSHJ~ 127
END

IF ~~ THEN BEGIN 89 // from:
  SAY #44077 /* ~Boo will soon have you figured out. You certainly seem friendlier than I would think a Pirate Lord would be. And where is your peg?~ */
  IF ~~ THEN EXTERN ~PPDESH~ 15
END

IF ~~ THEN BEGIN 90 // from:
  SAY #44079 /* ~Your peg. A proper pirate has a peg, whether a leg, arm or... uh... some other expendable extremity. And a parrot.~ */
  IF ~~ THEN EXTERN ~PPDESH~ 16
END

IF ~~ THEN BEGIN 91 // from:
  SAY #44081 /* ~Certainly! As I have my Boo, so too must you have your parrot. Boo likes parrots. They could wrassel.~ */
  IF ~~ THEN EXTERN ~PPDESH~ 17
END

IF ~~ THEN BEGIN 92 // from:
  SAY #44176 /* ~Little Imoen, it is Minsc. See, here's Boo... Boo, stop that. It's Imoen. Sure she looks a bit... stressed, but it's still her.~ */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #44177 /* ~I don't know what's wrong. Boo is all jittery. Something is different about Imoen.~ */
  IF ~~ THEN EXTERN ~PPIMOEN~ 1
END

IF ~~ THEN BEGIN 94 // from:
  SAY #47088 /* ~Oooh! This is most goodness of news, is it not, Boo?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from:
  SAY #48504 /* ~What?! They have no shame in trading lives of others?! Evil, meet my trusty sword! Sword: MEET EVIL!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from:
  SAY #48525 /* ~Ooh! To take swords against monsters of great evil! Already I feel Boo wriggling in excited anticipation!~ */
  IF ~  !IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 97
  IF ~  !IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 41
  IF ~  !IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 356
END

IF ~~ THEN BEGIN 97 // from:
  SAY #48526 /* ~Of course it is Boo. Boo is always happy when opportunities for heroism come! We shall crush these ogres, and rangers and hamsters everywhere shall rejoice!~ */
  IF ~  !IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 42
  IF ~  !IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 356
END

IF ~~ THEN BEGIN 98 // from:
  SAY #48559 /* ~I... would strike for goodness, <CHARNAME>... but this dragon is so... so... It would not be cowardice to come back another day with bigger swords!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from:
  SAY #48585 /* ~<CHARNAME>, we must find this fiend who steals children and disguises knights as monsters and apply a butt-kicking for goodness! All must be avenged!~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Jan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 46
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 41
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 57
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 98
END

IF ~~ THEN BEGIN 100 // from:
  SAY #48615 /* ~This changes everything! A fellow ranger plunged into peril by evil wizards! Even Boo cringes at what we have been sent to do! <CHARNAME>, this cannot be!~ */
  IF ~~ THEN EXTERN ~VALYGAR~ 9
END

IF ~~ THEN BEGIN 101 // from:
  SAY #48618 /* ~A fellow brother of the woods! Is this the man the wizards have sent us to kill? <CHARNAME>, tell me it is not so!~ */
  IF ~~ THEN EXTERN ~VALYGAR~ 2
END

IF ~~ THEN BEGIN 102 // from:
  SAY #48623 /* ~You... you would not lead Boo and me astray! We do good things; we are heroes! This man lies, I say, and I shall fight with <CHARNAME>!~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 61
END

IF ~~ THEN BEGIN 103 // from:
  SAY #48624 /* ~No! I will not allow you to kill a fellow brother of the woods! You have become evil, and I have allowed it to happen! No longer will I stand by!~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
ReactionGT(Player1,10)
~ THEN DO ~LeaveParty()
Enemy()
~ EXTERN ~AERIEJ~ 61
  IF ~  IfValidForPartyDialogue("Aerie")
ReactionLT(Player1,11)
~ THEN DO ~LeaveParty()
Enemy()
~ EXTERN ~AERIEJ~ 60
END

IF ~~ THEN BEGIN 104 // from:
  SAY #48631 /* ~Be welcome, brother of the woods! Together, you and Boo and I shall stride forward to crush all evil in our wake! Woe betide evil!~ */
  IF ~  !IfValidForPartyDialogue("Cernd")
OR(2)
!Global("HiredByCowled","GLOBAL",1)
!IfValidForPartyDialogue("Korgan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 93
  IF ~  !IfValidForPartyDialogue("Cernd")
Global("HiredByCowled","GLOBAL",1)
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 221
END

IF ~~ THEN BEGIN 105 // from:
  SAY #48713 /* ~Me? No, Boo would never allow such a thing! My sword is meant only for being firmly planted in the heart of evil!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 106 // from:
  SAY #48783 /* ~WHERE?! Where is there a rat? Oh, you have frightened Boo with your screeching. Calm yourself, Boo. See? We are leaving the loud woman.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 107 // from:
  SAY #48852 /* ~*sniff* Ahh, even Boo cringes from such a foul odor. Surely this instrument will never make beautiful music again.~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 70
END

IF ~~ THEN BEGIN 108 // from:
  SAY #48902 /* ~They... they attack this funny man? Why?! This evil must be stopped with generous doses of sword-swinging! Come, Boo, we go for the eyes!~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
~ THEN DO ~Attack("Dennis")
~ EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN DO ~Attack("Dennis")
~ EXTERN ~VALYGARJ~ 55
END

IF ~~ THEN BEGIN 109 // from:
  SAY #48946 /* ~Heroes of goodness need no warning! Where we tread, evil trembles in our wake!~ */
  IF ~~ THEN EXTERN ~INSPECT~ 5
END

IF ~~ THEN BEGIN 110 // from:
  SAY #48959 /* ~I would rather have given a sword. Give a man a fish and he eats for a day, but teach a man to fight and he can chow down on the meaty marrow of evil!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from:
  SAY #48968 /* ~Wha-aat? This is the evil man who steals skins?! He must be stopped! He must be stopped, or all who have skins will sleep in fear!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from:
  SAY #48969 /* ~We shall answer your attack, though even Boo sees no sense in it!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 113 // from:
  SAY #49023 /* ~I understand none of this, but if the one who killed Dynaheir is beyond, Boo and Minsc will make short work of you! ~ */
  IF ~~ THEN EXTERN ~ISHADMT1~ 7
END

IF ~~ THEN BEGIN 114 // from:
  SAY #49269 /* ~We don't need money to find Imoen! We are heroes! We will crush wizard after wizard to find her! Hmm, we should start soon if we hope to be done by dinner...~ */
  IF ~~ THEN EXTERN ~GAELAN~ 75
END

IF ~~ THEN BEGIN 115 // from:
  SAY #49320 /* ~You! I remember you! And so does Boo! A craven wizard who travels with his untrustworthy halfling!~ */
  IF ~~ THEN EXTERN ~LYROS~ 29
END

IF ~~ THEN BEGIN 116 // from:
  SAY #49415 /* ~Oh, I never step on toes... except by accident, maybe. If Boo had me step on toes for real, toes would gloriously be flying everywhere in the wake of my sword!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 117 // from:
  SAY #49474 /* ~You shall be called what you are! You are an enemy of fair, departed Dynaheir and therefore an enemy of mine! You shall be destroyed for the good of all!~ */
  IF ~~ THEN EXTERN ~EDWIN~ 53
END

IF ~~ THEN BEGIN 118 // from:
  SAY #49479 /* ~You will not speak of sweet Dynaheir in this fashion! Terrible hamster justice will be wreaked upon you! GO FOR THE EYES, BOO, GO—~ */
  IF ~~ THEN EXTERN ~EDWIN~ 54
END

IF ~~ THEN BEGIN 119 // from:
  SAY #49481 /* ~I... no. No, our cause must not be disrupted. Righteous fury will wait for now, but one day the wizard shall pay for his words with blood! So swears Minsc!~ */
  IF ~~ THEN EXTERN ~EDWIN~ 55
END

IF ~~ THEN BEGIN 120 // from:
  SAY #49506 /* ~My anger can only barely be contained! Speak to us as if we are anything but heroes, wizard, and you shall be receiving the rented-mule beating you deserve!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from:
  SAY #49510 /* ~Dynaheir's enemy comes with us? Please, <CHARNAME>, say it will not be so! And if it is so, let it be brief! Boo shakes with such anger I cannot blame him!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 122 // from:
  SAY #49554 /* ~We do the bidding of thieves now? Ehhh... this churns my belly like a hamster running endlessly within a wheel. This can't be a good sign, <CHARNAME>.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 148
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 73
END

IF ~~ THEN BEGIN 123 // from:
  SAY #49556 /* ~Rashemen is my home, but I haven't seen it for many moons. I am on my dajemma. I... failed my last witch... but nothing will happen to Aerie! Nothing!~ */
  IF ~~ THEN EXTERN ~QUAYLE~ 30
END

IF ~~ THEN BEGIN 124 // from:
  SAY #49557 /* ~No, it will not be! <CHARNAME>, let Minsc and Boo take their chances here. Do not abandon Imoen to this place.~ */
  IF ~~ THEN EXTERN ~IMOEN2~ 23
END

IF ~~ THEN BEGIN 125 // from:
  SAY #49579 /* ~Poisoned and dying! The tragedy of it sings in my skull! We must hurry and deliver this man to safe harbor, <CHARNAME>!~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Korgan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 219
  IF ~  !IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 94
END

IF ~~ THEN BEGIN 126 // from:
  SAY #49784 /* ~Such an offer from this woman sends chills up and down my spine like angry weasels... but <CHARNAME> will know what to do. Even Boo is confident of this.~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~BODHI~ 130
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 59
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 88
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 222
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 98
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 76
END

IF ~~ THEN BEGIN 127 // from:
  SAY #49821 /* ~It is an option that bears no questioning! <CHARNAME> is a champion of good, just as we all are! Always must we take the choice of righteousness!~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~BODHI~ 131
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 60
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 91
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 60
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 100
END

IF ~~ THEN BEGIN 128 // from:
  SAY #49833 /* ~No! Tell me this is not so! No heroes would commit such an act! <CHARNAME>, I could never look Boo in the eyes again if I took part in such a thing!~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~BODHI~ 132
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 61
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 92
END

IF ~~ THEN BEGIN 129 // from:
  SAY #49840 /* ~My hamster's heart is crushed that you have fallen so far, <CHARNAME>! How could this be? It is my fault, all mine, for letting it happen!~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #49843 /* ~I... I must leave to drown in my sorrows. If you pick yourself up, I shall be in that Copper Coronet. It seemed like a grand place for adventure, oh yes!~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
~ THEN DO ~LeaveParty()
SetGlobal("KickedOut","LOCALS",1)
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR0406",658,1462,S)
~ EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN DO ~LeaveParty()
SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0406",658,1462,S)
~ EXTERN ~VALYGARJ~ 62
END

IF ~~ THEN BEGIN 131 // from:
  SAY #49847 /* ~This is more like it! A rescue from the hostage-takers! All shall quiver in the wake of our righteous fury! Yes, Boo, show them how they will quiver!~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~BODHI~ 57
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 93
END

IF ~~ THEN BEGIN 132 // from:
  SAY #49856 /* ~We will charge into the midst of the den of thieves and fling them about like pancakes! All that is glory shall be ours! And then breakfast.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 78
END

IF ~~ THEN BEGIN 133 // from:
  SAY #49871 /* ~Those who bury the living must be buried by our righteous fury! Woe betide those who would flout justice! So says Minsc, though "betide" was Boo's word.~ */
  IF ~  !IfValidForPartyDialogue("Anomen")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 224
END

IF ~~ THEN BEGIN 134 // from:
  SAY #49909 /* ~You would keep this woman a prisoner? Boo is not convinced that this is right. I agree that it smells of evil. Bad <CHARNAME>! Bad!~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 81
END

IF ~~ THEN BEGIN 135 // from:
  SAY #49911 /* ~So the woman is freed? What need is there to collect a reward from the man? Are we not heroes, you and Boo and I? This is most confusing.~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Viconia")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 64
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 411
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 61
END

IF ~~ THEN BEGIN 136 // from:
  SAY #49968 /* ~It is more dangerous to call Boo a vermin, as he may leap upon you and show you his true warrior spirit. Nothing can contend with the might of an angry hamster!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 137 // from:
  SAY #50041 /* ~An assault on the most foul and evil of creatures! Such a victory shall make us heroes to be sung of throughout the land! Glory will be ours, oh yes!~ */
  IF ~~ THEN EXTERN ~BHARVAL~ 27
END

IF ~~ THEN BEGIN 138 // from:
  SAY #50093 /* ~The priest turns on us! For shame! Boo will gnaw on his eye sockets for this travesty!~ */
  IF ~~ THEN DO ~Attack("Gaal")
~ EXIT
END

IF ~~ THEN BEGIN 139 // from:
  SAY #50106 /* ~We are stopping now? Why are we stopping? We are heroes, and heroes must face the final enemy and win over all!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 140 // from:
  SAY #50122 /* ~Boo remembers! Baldur's Gate! Neb the child murderer! You die, gnome, you die! RAAAAAGGGGGHHHH!~ */
  IF ~~ THEN DO ~Attack("Neb")
~ EXIT
END

IF ~~ THEN BEGIN 141 // from:
  SAY #50130 /* ~Tiny has met a god before this?~ */
  IF ~~ THEN EXTERN ~JANJ~ 132
END

IF ~~ THEN BEGIN 142 // from:
  SAY #50301 /* ~Boo is my stalwart companion, and he says that if you must wear the skins of a dead animal around your neck, the evil sharp-toothed weasel is a good choice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 143 // from:
  SAY #50343 /* ~Minsc and Boo fight with swords and teeth for goodness, not for countries. We are heroes, not soldiers, funny man.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 144 // from:
  SAY #50416 /* ~He attacks? Such a display of wrongness fills even Boo with disgust! For my hamster, I must land a blow for goodness!~ */
  IF ~~ THEN DO ~Attack("gphil03")
~ EXIT
END

IF ~~ THEN BEGIN 145 // from:
  SAY #50537 /* ~They... they will not burn the pretty elf? There must be no burning if she has committed no crime! This is not justice! <CHARNAME>, we stop this travesty!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 146 // from:
  SAY #50557 /* ~We do not rescue her? What was her crime? Maybe darker elves are not all good, but surely not all are totally evil? I am... confused. What does Boo think?~ */
  IF ~  !IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Keldorn")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 113
  IF ~  !IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 179
END

IF ~~ THEN BEGIN 147 // from:
  SAY #50578 /* ~We have saved her, and she is our responsibility. What if she was captured again? Neither Boo nor I could live with ourselves. No, she must come.~ */
  IF ~~ THEN EXTERN ~VICONI~ 24
END

IF ~~ THEN BEGIN 148 // from:
  SAY #50670 /* ~Boo is worried that these inmates will harm themselves, <CHARNAME>. We should see that they are safe and make sure they each have a hamster of their own. ~ */
  IF ~~ THEN GOTO 149
END

IF ~~ THEN BEGIN 149 // from: 148.0
  SAY #50671 /* ~That last part was my idea. ~ */
  IF ~~ THEN DO ~SetGlobal("playerTalk","AR1515",2)
SetGlobal("AsylumPlot","GLOBAL",54)
StartCutSceneMode()
StartCutScene("Cut41m")
~ EXIT
END

IF ~~ THEN BEGIN 150 // from:
  SAY #52288 /* ~True heroes demand no reward, <CHARNAME>, and Boo knows you to be a true hero! We need only know what foes we are to face before the boot-stomping can begin!~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 149
END

IF ~~ THEN BEGIN 151 // from:
  SAY #52295 /* ~No! Say it cannot be so! <CHARNAME>, we must rescue the nice man's child and be off! Unless... unless you have some plan? Minsc is confused.~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~FIRKRA02~ 36
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 74
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 186
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 163
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 128
END

IF ~~ THEN BEGIN 152 // from:
  SAY #52306 /* ~No! Has <CHARNAME> truly fallen so far?! A glorious rescue has turned into a nightmare of epic proportion! Minsc and Boo will stop you! ~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
~ THEN DO ~LeaveParty()
ReallyForceSpellRES("OHSMODE3",Myself)
Enemy()
Attack(Player1)
~ EXTERN ~FIRKRA02~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN DO ~LeaveParty()
ReallyForceSpellRES("OHSMODE3",Myself)
Enemy()
Attack(Player1)
~ EXTERN ~VALYGARJ~ 75
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Keldorn")
~ THEN DO ~LeaveParty()
ReallyForceSpellRES("OHSMODE3",Myself)
Enemy()
Attack(Player1)
~ EXTERN ~KELDORJ~ 187
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Mazzy")
~ THEN DO ~LeaveParty()
ReallyForceSpellRES("OHSMODE3",Myself)
Enemy()
Attack(Player1)
~ EXTERN ~MAZZYJ~ 164
END

IF ~~ THEN BEGIN 153 // from:
  SAY #52607 /* ~Boo knows! Do not stow thrones in grass houses!~ */
  IF ~~ THEN EXTERN ~UDDROW07~ 11
END

IF ~~ THEN BEGIN 154 // from:
  SAY #55186 /* ~The evil wizard is dead! Once again, Boo and Minsc and <CHARNAME> emerge as victorious heroes! Much rejoicing and celebrating must be commencing soon!~ */
  IF ~~ THEN EXTERN ~PLAYER1~ 17
END

IF ~~ THEN BEGIN 155 // from:
  SAY #55208 /* ~Oh, such a glorious death in battle for Minsc and Boo! We were well on our way to the great fields and halls of Rashemen, but we felt you needing us, so we came!~ [MINSC87] */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 77
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 115
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 147
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 117
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 90
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 450
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 100
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 166
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 258
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 100
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 189
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 268
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 95
END

IF ~~ THEN BEGIN 156 // from:
  SAY #55668 /* ~This young minstrel has lost his wits and his songs? Minds are common enough, but tunes of merit are few and far between.~ */
  IF ~~ THEN EXTERN ~PPIRENI1~ 18
END

IF ~~ THEN BEGIN 157 // from:
  SAY #55680 /* ~Yes! Such fire and conviction! A pity there are no actual enemies to warrant the screaming, but good show anyway. Boo applauds!~ */
  IF ~~ THEN EXTERN ~PPIRENI1~ 25
END

IF ~~ THEN BEGIN 158 // from:
  SAY #55684 /* ~It is okay to come out now, Boo. The pale woman is gone. You can stop shivering too. You are a warrior hamster, so be brave! Brave!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 159 // from:
  SAY #55689 /* ~All good peoples hang their head in shame! We are betrayed! The sailor man brings the vampires back amongst us... there shall be a mighty reckoning for this!~ */
  IF ~~ THEN DO ~Attack("ppsaem")
Wait(5)
ApplySpell(Myself,MINSC_BERSERK)
~ EXIT
END

IF ~~ THEN BEGIN 160 // from:
  SAY #55694 /* ~I do not think Boo is too thrilled about you borrowing his face. He only has the one. You don't hurt those you mirror, do you?~ */
  IF ~~ THEN EXTERN ~PPDILI~ 4
END

IF ~~ THEN BEGIN 161 // from:
  SAY #55763 /* ~Ughh, my head spins. So many quick words from so many small sources. Countersong, Boo. Relax my frazzled nerves.~ */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0
  SAY #55767 /* ~What does everyone stare at? Boo's churring calms me down. See?~ */
  IF ~~ THEN EXTERN ~PPTIAX~ 13
END

IF ~~ THEN BEGIN 163 // from:
  SAY #55776 /* ~Yes! Revenge! Revenge for precious Dynaheir! Tremble, wizard, for the mighty Boo will have your eyes! RAAAARRRRGHH!~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PPIRENI2~ 60
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 460
  IF ~  !IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 19
END

IF ~~ THEN BEGIN 164 // from:
  SAY #55784 /* ~That's a much shorter interjection than Boo has become used to, Jan. Are you ill?~ */
  IF ~  !IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~JANJ~ 158
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 109
END

IF ~~ THEN BEGIN 165 // from:
  SAY #55819 /* ~No! No collar! I will not be collared by the smelly fishmen! My warrior spirit will not bear such a thing!~ */
  IF ~~ THEN EXTERN ~SAHPR1~ 6
END

IF ~~ THEN BEGIN 166 // from:
  SAY #55825 /* ~Boo too has small teeth compared to fish-men. But they hurt just the same when they latch onto the eyes, yes sir!~ */
  IF ~~ THEN EXTERN ~SAHBAR03~ 0
END

IF ~~ THEN BEGIN 167 // from:
  SAY #55861 /* ~My skin may not have scales, but it has seen many suns come and go. Boo thinks you could use some sun too. Then you might not smell so much like wet laundry.~ */
  IF ~~ THEN EXTERN ~SAHPR2~ 8
END

IF ~~ THEN BEGIN 168 // from:
  SAY #55882 /* ~Don't worry, Aerie. I'm here to protect my witch. Boo too, though I think he would leap to protect anyone in distress. It's his heroic nature, you know.~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 148
END

IF ~~ THEN BEGIN 169 // from:
  SAY #55892 /* ~Boo bristles at his words. I don't know the language, but he is insulting us for certain!~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 1
END

IF ~~ THEN BEGIN 170 // from:
  SAY #55915 /* ~I cannot believe my ears! You would stand against all that is good and right?! You shall suffer a terrible vengeance for this!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXTERN ~UDDEMON~ 22
END

IF ~~ THEN BEGIN 171 // from:
  SAY #55922 /* ~Yes! Hello! Minsc is a drow! And Boo is a shadow hamster!~ */
  IF ~~ THEN EXTERN ~UDDUER01~ 24
END

IF ~~ THEN BEGIN 172 // from:
  SAY #55968 /* ~Another drow who speaks strange words! Even Boo bristles at his obvious lies! If <CHARNAME> fights, then so does Minsc! Prepare for liberal butt-kickings!~ */
  IF ~  !IfValidForPartyDialogue("Viconia")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 146
END

IF ~~ THEN BEGIN 173 // from:
  SAY #56017 /* ~Ooh, another drow! I begin to see them everywhere, ever since the Underdark! They are so vicious even Boo cowers. What will we do, <CHARNAME>?~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 8
END

IF ~~ THEN BEGIN 174 // from:
  SAY #56018 /* ~I do not cause trouble! I merely seek it out and put the bootheels of justice to it! Ask Boo!~ */
  IF ~~ THEN EXTERN ~UDDUER03~ 12
END

IF ~~ THEN BEGIN 175 // from:
  SAY #56067 /* ~Boo is impressed, Korgan. You remember well to act like drow.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 147
END

IF ~~ THEN BEGIN 176 // from:
  SAY #56086 /* ~For Dynaheir and all fallen comrades, for what is good and right, for all these things shall Minsc and Boo fall upon you today! And we shall taste victory, evil man!~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 30
END

IF ~~ THEN BEGIN 177 // from:
  SAY #56092 /* ~Neither do we, right, Boo?~ */
  IF ~~ THEN GOTO 178
END

IF ~~ THEN BEGIN 178 // from: 177.0
  SAY #56093 /* ~What's so funny?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 179 // from:
  SAY #56112 /* ~I grow tired of shouting battle cries when fighting this mage. Boo will finish his eyeballs once and for all so he does not rise again! Evil, meet my sword! SWORD, MEET EVIL!~ [MINSC86] */
  IF ~  !IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 31
END

IF ~~ THEN BEGIN 180 // from:
  SAY #56124 /* ~Worry not, Viconia! Minsc and Boo stand at the ready to protect! Right, Boo?~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 96
END

IF ~~ THEN BEGIN 181 // from:
  SAY #56127 /* ~No! You will not attack the small dark ones! Minsc and Boo will not allow it! And I hope no other will either!~ */
  IF ~~ THEN REPLY #56128 /* ~Do your worst. It's my choice to make!~ */ DO ~SetGlobal("SvirHostile","GLOBAL",1)
LeaveParty()
Enemy()
ActionOverride("Keldorn",LeaveParty())
ActionOverride("Keldorn",Enemy())
ActionOverride("Jaheira",LeaveParty())
ActionOverride("Jaheira",Enemy())
ActionOverride("Mazzy",LeaveParty())
ActionOverride("Mazzy",Enemy())
ActionOverride("Valygar",LeaveParty())
ActionOverride("Valygar",Enemy())
ActionOverride("Aerie",LeaveParty())
ActionOverride("Aerie",Enemy())
~ SOLVED_JOURNAL #57768 /* ~Svirfneblin village concerns

I spoke with Goldander Blackenrock, lord of the svirfneblin village. His pompous title revealed the shallow nature of his needs. He spoke of a means that I might enter the drow city: by enlisting the aid of Adalon, a powerful creature that holds court at the base of the great staircase. Goldander wanted me to first perform a service for his village, defeating some creature that they had unearthed, and he offered to grant me access to Adalon as a reward, giving me a glow stone or some such so that I could pass through the darkness that protects her lair. I cut out the middleman and killed the lot of them.~ */ EXIT
  IF ~~ THEN REPLY #56129 /* ~Oh, all right! I'll help the little fool!~ */ EXTERN ~UDSVIR03~ 26
END

IF ~~ THEN BEGIN 182 // from:
  SAY #56152 /* ~And then Minsc will disrupt them with his bootheel! Yes, speak more of this evil-smashing partnership!~ */
  IF ~~ THEN EXTERN ~UDSIMYAZ~ 17
END

IF ~~ THEN BEGIN 183 // from:
  SAY #56170 /* ~Boo shakes with disbelief! Such a crime will not go unanswered!~ */
  IF ~~ THEN EXTERN ~UDSILVER~ 19
END

IF ~~ THEN BEGIN 184 // from:
  SAY #56198 /* ~Boo would have found her wherever she tried to put her evil foot! That's what we do!~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~C6BODHI~ 14
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 36
END

IF ~~ THEN BEGIN 185 // from:
  SAY #56409 /* ~Irenicus is the most vile of villains if he dared destroy a whole city! I can't believe that, and I have believed some amazing things, let me tell you!~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 29
END

IF ~~ THEN BEGIN 186 // from:
  SAY #56420 /* ~Groves are wonderful... you wouldn't really poison one, would you? Boo suggests that perhaps you are tricking this evil little man. Smart thinking, I agree.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("HaerDalis")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 220
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 162
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 130
END

IF ~~ THEN BEGIN 187 // from:
  SAY #56429 /* ~This is the evil killer who takes skins that do not belong to him! We have discovered him, <CHARNAME>! We must take the bootheel to his ways!~ */
  IF ~~ THEN EXTERN ~TRSKIN02~ 17
END

IF ~~ THEN BEGIN 188 // from:
  SAY #56458 /* ~To decide between justice and honor! Oh, it is a conundrum that would tie even Boo up in knots. I do not envy you. My decisions are usually easier than this.~ */
  IF ~  !IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~ANOMENJ~ 52
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 165
END

IF ~~ THEN BEGIN 189 // from:
  SAY #56471 /* ~No! Minsc did not come here to kill young girls! You cannot tell us that the young girl was anything but innocent! This is not right!~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 281
END

IF ~~ THEN BEGIN 190 // from:
  SAY #56482 /* ~We serve no evil mages, no sir! But Boo looks upon you with suspicion, little man. How is it you come to be here? Never have I seen Boo's whiskers quiver so!~ */
  IF ~~ THEN EXTERN ~YOSHIMO~ 47
END

IF ~~ THEN BEGIN 191 // from:
  SAY #56484 /* ~Then you too know the hardship of being set into a maze like a helpless hamster! We are comrades in peril! Boo asks what you propose we do next, little man.~ */
  IF ~~ THEN EXTERN ~YOSHIMO~ 4
END

IF ~~ THEN BEGIN 192 // from:
  SAY #56492 /* ~What is this? Minsc and Boo were just getting into this wonderful story when it was sadly interrupted. A work of mastery, this is!~ */
  IF ~~ THEN EXTERN ~RAELIS~ 34
END

IF ~~ THEN BEGIN 193 // from:
  SAY #56499 /* ~Someone has rattled the little one's brains? Hmm, I know how she feels. If this was done on purpose, he deserves a mighty kick in his posterior at the least!~ */
  IF ~  !IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~JANJ~ 37
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 166
  IF ~  !IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 177
END

IF ~~ THEN BEGIN 194 // from:
  SAY #56514 /* ~Helping others is good! What a nice little girl you are. Would you like to see my Boo? I think he approves of you too.~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~NALIA~ 66
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 502
END

IF ~~ THEN BEGIN 195 // from:
  SAY #56515 /* ~Helping others is good! What a nice little girl you are. Would you like to see my Boo? I think he approves of you too.~ */
  IF ~  !IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~NALIA~ 53
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 503
END

IF ~~ THEN BEGIN 196 // from:
  SAY #56675 /* ~I don't wish to alarm you, but Boo is absolutely fretting about your condition. Are you well? Fear in Boo is uncommon, and usually weasel-caused. ~ */
  IF ~~ THEN REPLY #56676 /* ~I will be all right. Just a bit light-headed, that's all.~ */ GOTO 197
  IF ~~ THEN REPLY #56677 /* ~There is no cause for concern. I am in control.~ */ GOTO 198
  IF ~~ THEN REPLY #56678 /* ~I am fine, Minsc. Mind your own business.~ */ GOTO 199
END

IF ~~ THEN BEGIN 197 // from: 196.0
  SAY #56679 /* ~We can rest if you wish. I do not understand what Irenicus did, but Boo has said that it was traumatic, and I will guard if we must stay here a while.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 198 // from: 196.1
  SAY #56680 /* ~That is good. I will guard if you need to rest. It is the least I can do, since I could not stop Irenicus. ~ */
  IF ~~ THEN GOTO 233
END

IF ~~ THEN BEGIN 199 // from: 196.2
  SAY #56682 /* ~Then Minsc and Boo will turn their attentions to more important things, like staying alive. We should get moving if you are through with your headache.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 200 // from:
  SAY #56881 /* ~Boo does not think so, despite your kind words. You smell of treachery. Prove me wrong or face the boot!~ */
  IF ~~ THEN EXTERN ~ARAN~ 50
END

IF ~~ THEN BEGIN 201 // from:
  SAY #56886 /* ~You'd have bought a trip to the graveyard if you had spent the money we needed to rescue Imoen! Minsc and Boo would see to that! ~ */
  IF ~~ THEN EXTERN ~EDWINJ~ 141
END

IF ~~ THEN BEGIN 202 // from:
  SAY #57740 /* ~When all others stand numb, it falls to Minsc and Boo to make comment. <CHARNAME>...~ */
  IF ~~ THEN GOTO 203
END

IF ~~ THEN BEGIN 203 // from: 202.0
  SAY #57741 /* ~<CHARNAME>, Boo just soiled my backpack. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 204 // from:
  SAY #57901 /* ~Boo does not favor the odds, but I have no doubt we will succeed! ~ */
  IF ~~ THEN EXTERN ~C6ELHAN2~ 46
END

IF ~~ THEN BEGIN 205 // from:
  SAY #57905 /* ~Boo would have sensed any treachery long ago! She fights well with us!~ */
  IF ~  !IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~VICONIJ~ 120
  IF ~  IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~CERNDJ~ 133
END

IF ~~ THEN BEGIN 206 // from:
  SAY #58137 /* ~Boo concurs! We must hurry and dispense with this errandry so we can get to the fighting of greater evils more worthy of my bootprint! ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 207 // from:
  SAY #58138 /* ~Minsc and Boo will protect your street, Aerie! You will cross it for your pleasure, not for fear of it! ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 208 // from:
  SAY #58179 /* ~Then let us get going! Boo and I have several talents we will unleash upon it!~ */
  IF ~~ THEN EXTERN ~ARAN~ 41
END

IF ~~ THEN BEGIN 209 // from:
  SAY #58199 /* ~Minsc owes much to the killer of Dynaheir! I stand with you! Nowhere shall I go until the heel of justice has been firmly imprinted once and for all into the wizard's evil backside! Nowhere!~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 50
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 46
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 45
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~PLAYER1~ 44
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~PLAYER1~ 43
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~PLAYER1~ 42
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~PLAYER1~ 41
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~PLAYER1~ 40
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~PLAYER1~ 39
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~PLAYER1~ 38
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~PLAYER1~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~PLAYER1~ 36
END

IF ~~ THEN BEGIN 210 // from:
  SAY #58519 /* ~No! We do not abandon comrades! Never could I look Boo in the face again after such a thing! We shall give the evil wizard a certain boot-kicking instead!~ */
  IF ~~ THEN EXTERN ~TOLGER~ 81
END

IF ~~ THEN BEGIN 211 // from:
  SAY #58756 /* ~A slap in the face of our trust! A sword to the heart of our confidence! A boot to the prunes of our friendship! Perhaps I go too far, but Boo is absolutely incensed!~ */
  IF ~~ THEN EXTERN ~YOSHJ~ 114
END

IF ~~ THEN BEGIN 212 // from:
  SAY #59069 /* ~Minsc and Boo are the greatest of warriors, small one! I will crush your foes into little foe-shaped chunky bits! Who dares pick on you? Just point the way!~ */
  IF ~~ THEN EXTERN ~DELON~ 43
END

IF ~~ THEN BEGIN 213 // from:
  SAY #59071 /* ~No foes? I am relieved. I trust those who prey on children no farther than they can be thrown, even if I manage to throw them pretty far, and throw them I shall!~ */
  IF ~~ THEN GOTO 222
END

IF ~~ THEN BEGIN 214 // from:
  SAY #59072 /* ~What?! Boo is outraged! See his fury! It's small, so look close. Trust me, it's there. What is wrong with your village, small one? How can we heroes help?~ */
  IF ~~ THEN EXTERN ~DELON~ 19
END

IF ~~ THEN BEGIN 215 // from:
  SAY #59073 /* ~Minsc has been inside out and angry before, and it is never a good thing. Sometimes it frightens even Boo.~ */
  IF ~~ THEN EXTERN ~DELON~ 44
END

IF ~~ THEN BEGIN 216 // from:
  SAY #59075 /* ~Oh! Minsc has never been crazy, no sir. Being inside out was bad enough! Is there more, little boy?~ */
  IF ~~ THEN EXTERN ~DELON~ 8
END

IF ~~ THEN BEGIN 217 // from:
  SAY #59076 /* ~Then heroes are certainly needed! Heroes like Minsc and Boo and <CHARNAME>! Where is your village, small one? Together we will save the day!~ */
  IF ~~ THEN EXTERN ~DELON~ 10
END

IF ~~ THEN BEGIN 218 // from:
  SAY #59078 /* ~Nothing removes fear better than a good sword and a swift kick in the evil! We shall go to your village and do what heroes do, right, <CHARNAME>?~ */
  IF ~~ THEN REPLY #59080 /* ~Right you are, Minsc!~ */ DO ~SetGlobalTimer("MinscRemindsImnesvale","GLOBAL",TWO_DAYS)
~ EXTERN ~DELON~ 15
  IF ~~ THEN REPLY #59081 /* ~Well... as long as the reward is decent, we could always take a look.~ */ DO ~SetGlobalTimer("MinscRemindsImnesvale","GLOBAL",TWO_DAYS)
~ EXTERN ~DELON~ 15
  IF ~~ THEN REPLY #59082 /* ~I don't know if we have time, Minsc, but we'll see.~ */ GOTO 219
  IF ~~ THEN REPLY #59083 /* ~Forget it, Minsc. We're not running off on some fool's errand.~ */ GOTO 220
END

IF ~~ THEN BEGIN 219 // from: 218.2
  SAY #59088 /* ~There is always time to save the day! Don't worry, small one, we will go to your village as soon as I restore <CHARNAME> to <PRO_HISHER> senses. That is my job.~ */
  IF ~~ THEN DO ~SetGlobalTimer("MinscRemindsImnesvale","GLOBAL",TWO_DAYS)
~ EXTERN ~DELON~ 15
END

IF ~~ THEN BEGIN 220 // from: 218.3
  SAY #59089 /* ~Kicking the posterior of evil is never a fool's errand! Hmm, <CHARNAME> is not <PRO_HISHER> usual heroic self today. An evil influence? Or have <PRO_HISHER> thoughts wandered elsewhere?~ */
  IF ~~ THEN GOTO 221
END

IF ~~ THEN BEGIN 221 // from: 220.0
  SAY #59090 /* ~Since <CHARNAME> is out of <PRO_HISHER> mind, I must step up as a hero should. We go to your village as soon as <CHARNAME> is better. So swear Minsc and Boo.~ */
  IF ~~ THEN DO ~SetGlobalTimer("MinscRemindsImnesvale","GLOBAL",TWO_DAYS)
~ EXTERN ~DELON~ 15
END

IF ~~ THEN BEGIN 222 // from: 213.0
  SAY #59091 /* ~Er... Boo wonders what you need a warrior for when you have no foes?~ */
  IF ~~ THEN EXTERN ~DELON~ 4
END

IF ~  GlobalTimerExpired("MinscRemindsImnesvale","GLOBAL")
Global("TalkedToLloyd","GLOBAL",0)
Global("VillageSaved","GLOBAL",0)
AreaType(OUTDOOR)
!AreaCheck("AR1100")
!AreaCheck("AR1400")
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("MinscReminder","LOCALS",0)
~ THEN BEGIN 223 // from:
  SAY #59093 /* ~Boo is curious and keeps bringing up the question of when we will travel to the Imnesvale village, and I heartily agree! We are heroes, and they are in need of heroes—it is a match even Minsc can see!~ */
  IF ~~ THEN DO ~SetGlobal("MinscReminder","LOCALS",1)
~ GOTO 224
END

IF ~~ THEN BEGIN 224 // from: 223.0
  SAY #59094 /* ~We must go where evil is in most need of a beating, so Minsc will leave that decision up to you, <CHARNAME>. Still... we must not disappoint the little boy.~ */
  IF ~~ THEN DO ~SetGlobalTimer("MinscRemindsImnesvale","GLOBAL",TWO_DAYS)
~ EXIT
END

IF ~  GlobalTimerExpired("MinscRemindsImnesvale","GLOBAL")
Global("TalkedToLloyd","GLOBAL",0)
Global("VillageSaved","GLOBAL",0)
AreaType(OUTDOOR)
!AreaCheck("AR1100")
!AreaCheck("AR1400")
See(Player1)
!StateCheck(Player1,STATE_SLEEPING)
Global("MinscReminder","LOCALS",1)
~ THEN BEGIN 225 // from:
  SAY #59095 /* ~Did Minsc miss something? Did we already go and save the Imnesvale village? Boo demands that it is not so, but I cannot remember. Surely we would not shirk out heroic duty for so long! It cannot be!~ */
  IF ~~ THEN DO ~SetGlobal("MinscReminder","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 226 // from:
  SAY #59421 /* ~We come because the little boy, Delon, said that there was evil here in need of a butt-kicking! And good for us that we have our boots on, yes, sir!~ */
  IF ~~ THEN EXTERN ~UHMAY01~ 6
END

IF ~~ THEN BEGIN 227 // from:
  SAY #59423 /* ~No, we can't leave this place without having destroyed all evil! Tell Boo this is not so, <CHARNAME>! Do not destroy a young hamster's innocence!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 228 // from:
  SAY #59424 /* ~Wolves? Ogres? Witches? Oh my! It is too much for Minsc's poor head to comprehend! Which of these are evil? The edge of my sword shall find the truth!~ */
  IF ~~ THEN EXTERN ~UHMAY01~ 19
END

IF ~~ THEN BEGIN 229 // from:
  SAY #59425 /* ~Oh, most glorious day! One step closer we come to being true heroes, yes indeedy! Even little Boo's fur stands on end from his anticipation!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 230 // from:
  SAY #59542 /* ~Minsc agrees! It would be the essence of epic heroing! Dead dragons should litter our path wherever we go!~ */
  IF ~~ THEN EXTERN ~SW2H14~ 16
END

IF ~~ THEN BEGIN 231 // from: 10.0
  SAY #60851 /* ~Bah, omens are for those that pay attention to their surroundings, not for such as we, right, Boo?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 232 // from: 46.0
  SAY #60868 /* ~Anyway, go out of city that way... Keep on the road, turn right at big church, and you will be out.~ */
  IF ~~ THEN EXTERN ~RADEEL~ 9
END

IF ~~ THEN BEGIN 233 // from: 198.0
  SAY #60876 /* ~Boo says not to blame myself, but Boo is a hamster and not as concerned with honor.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 234 // from: 24.0
  SAY #60880 /* ~Actually, this changes very little. Minsc is happy.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 235 // from: 26.0
  SAY #60881 /* ~And perhaps my Boo as well...~ */
  IF ~~ THEN GOTO 236
END

IF ~~ THEN BEGIN 236 // from: 235.0
  SAY #60882 /* ~And a good sword...~ */
  IF ~~ THEN GOTO 237
END

IF ~~ THEN BEGIN 237 // from: 236.0
  SAY #60883 /* ~Ooh! And the occasional buffing, for the armor, you understand.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("PostCutSpeak","AR0700",1)
~ THEN BEGIN 238 // from:
  SAY #61013 /* ~No, this cannot be! The murderer of Dynaheir flees from righteous butt-kicking vengeance! And he takes Imoen with him too!~ */
  IF ~~ THEN DO ~SetGlobal("PostCutSpeak","AR0700",2)
~ GOTO 239
END

IF ~~ THEN BEGIN 239 // from: 238.0
  SAY #61014 /* ~Something must be done, <CHARNAME>! We must find this evil wizard! All that is goodness cries out for this! Even little Boo, although he cannot cry out quite so loudly.~ */
  IF ~  OR(3)
!InParty("Jaheira")
Dead("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)
OR(3)
!InParty("Yoshimo")
Dead("Yoshimo")
StateCheck("Yoshimo",STATE_SLEEPING)
~ THEN EXIT
  IF ~  InParty("Jaheira")
!Dead("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
~ THEN EXTERN ~JAHEIRAJ~ 528
  IF ~  OR(3)
!InParty("Jaheira")
Dead("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)
InParty("Yoshimo")
!Dead("Yoshimo")
!StateCheck("Yoshimo",STATE_SLEEPING)
~ THEN EXTERN ~YOSHJ~ 150
END

IF ~~ THEN BEGIN 240 // from:
  SAY #61017 /* ~No! We must go quickly and save our friend Imoen! The wizard may be leering over her evilly even now!~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 530
END

IF ~~ THEN BEGIN 241 // from:
  SAY #70550 /* ~So he wants to play a game? Minsc and Boo are fond of all sorts of games, although Boo is far better at the ones that need strategy. I am sad to say that I am far better at straightforward butt-kicking.~ */
  IF ~~ THEN EXTERN ~GORCAMB~ 18
END

IF ~~ THEN BEGIN 242 // from:
  SAY #70530 /* ~We have been betrayed after all! Even Boo cannot believe this. Look at his tiny head shaking in disbelief. Or maybe he is cold. No... definitely disbelief!~ */
  IF ~~ THEN EXTERN ~GORODR1~ 36
END

IF ~~ THEN BEGIN 243 // from:
  SAY #70431 /* ~Too much talk, not enough fight!~ */
  IF ~~ THEN EXTERN ~JANJ~ 188
END

IF ~~ THEN BEGIN 244 // from:
  SAY #77677 /* ~Speak for yourself, <CHARNAME>! Boo is the warm center of the universe that I orbit during my slumber each night!~ */
  IF ~~ THEN EXTERN ~RASAAD~ 18
END

IF ~~ THEN BEGIN 245 // from:
  SAY #78870 /* ~Trusts?~ */
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #78871 /* ~Yes. There's those he takes into his trust, and those he takes into the Twofold Trust—you know what, just forget it.~ */ EXTERN ~EDWINJ~ 191
  IF ~  !IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #78871 /* ~Yes. There's those he takes into his trust, and those he takes into the Twofold Trust—you know what, just forget it.~ */ EXTERN ~OHRHERAT~ 2
END

IF ~~ THEN BEGIN 246 // from:
  SAY #79469 /* ~Boo dislikes this place. These people are trapped in a wheel that turns and turns, but never moves forward.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 514
END

IF ~~ THEN BEGIN 247 // from:
  SAY #79523 /* ~Boo dislikes this place. These people are trapped in a wheel that turns and turns, but never moves forward.~ */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 10
END

IF ~~ THEN BEGIN 248 // from:
  SAY #74513 /* ~He's not that ugly. Boo's seen much uglier half-orcs. Haven't you, Boo?~ */
  IF ~~ THEN REPLY #74514 /* ~I shudder to think what that hamster's seen in its life.~ */ EXTERN ~DORN~ 1
END

IF ~~ THEN BEGIN 249 // from:
  SAY #74615 /* ~Are you calling Boo a fool?~ */
  IF ~~ THEN EXTERN ~DORN~ 30
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 207
END

IF ~~ THEN BEGIN 250 // from:
  SAY #74692 /* ~I'm with the hamster.~ */
  IF ~~ THEN REPLY #74689 /* ~The bride.~ */ EXTERN ~OHDDOOR1~ 2
  IF ~~ THEN REPLY #74690 /* ~The groom.~ */ EXTERN ~OHDDOOR1~ 3
  IF ~~ THEN REPLY #74691 /* ~Actually, I'm with this bloodthirsty blackguard!~ */ DO ~SetGlobal("OHD_WEDDING_HOSTILE","OH5000",3)
OpenDoor("DOOR07")
~ EXIT
END

IF ~~ THEN BEGIN 251 // from:
  SAY #74818 /* ~Boo says it's rude to diminish a bride's radiance on her wedding day.~ */
  IF ~~ THEN DO ~LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
ActionOverride("MINSC",Enemy())
~ EXIT
END

IF ~  Global("OHD_GORGE_NTRJEX","OH5100",1)
~ THEN BEGIN 252 // from:
  SAY #75728 /* ~What do you think, Boo? Isn't this a nice tree?~ */
  IF ~~ THEN GOTO 253
END

IF ~~ THEN BEGIN 253 // from: 252.0
  SAY #75729 /* ~Boo doesn't think this is a nice tree.~ */
  IF ~~ THEN GOTO 254
END

IF ~~ THEN BEGIN 254 // from: 253.0
  SAY #75730 /* ~I think Boo is right.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_GORGE_NTRJEX","OH5100",2)
SetGlobal("OHD_GORGE_NTRJEX","OH5100",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 2
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERAJ~ 15
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 502
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICONIJ~ 410
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYGARJ~ 128
END

IF ~~ THEN BEGIN 255 // from:
  SAY #80995 /* ~It's all right, Boo. They're dead, but I'm sure they're not bad—~ */
  IF ~~ THEN DO ~SetGlobal("OHH_minsccomment","OH7000",1)
SetGlobal("OHH_mazestart","OH7000",2)
ActionOverride("OHHGHST1",Enemy())
ActionOverride("OHHGHST2",Enemy())
~ EXIT
END

IF ~  Global("OHH_minsccomment","OH7000",1)
~ THEN BEGIN 256 // from:
  SAY #80996 /* ~You were right, Boo. They weren't nice at all.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_minsccomment","OH7000",2)
~ EXIT
END

IF ~  Global("OHH_FALSE_DAWN","OH7000",2)
~ THEN BEGIN 257 // from:
  SAY #81824 /* ~Boo says smoking isn't healthy.~ */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXAT~ 125
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 320
END

IF ~~ THEN BEGIN 258 // from:
  SAY #90282 /* ~Boo says we should find the hairband! Boo believes the children are our future!~ */
  IF ~~ THEN DO ~AddJournalEntry(94465,QUEST)
~ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~ANOMENJ~ 351
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 429
END

IF ~~ THEN BEGIN 259 // from:
  SAY #88082 /* ~Minsc is torn! It seems only fair that <CHARNAME> be able to walk with a small animal to advise <PRO_HIMHER>, too. But Minsc also fears for Boo... Dings might have a bad attitude toward hamsters.~ */
  IF ~~ THEN EXTERN ~OHNBARAD~ 25
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JANJ~ 201
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGANJ~ 246
END

IF ~~ THEN BEGIN 260 // from:
  SAY #93536 /* ~You will need an advisor, heir to the throne! It is Minsc's opinion that hamsters make the best advisors.~ */
  IF ~~ THEN EXIT
END
