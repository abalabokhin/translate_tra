// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BREG01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BREG01~

IF ~Global("JarlaxleHQ","GLOBAL",0)
NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #56756 /* ~Hold, friends. I have heard of your prowess, of late... perhaps you will have interest in a business proposal of mine.~ */
  IF ~~ THEN REPLY #56760 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #56762 /* ~What is is that you want?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #56925 /* ~I am Visaj, a merchant of some note within this city... although you will not have heard of me, no doubt, since you are newcomers. No matter.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #56928 /* ~I notice you are well equipped with magic, among other things, so I have assumed you may be interested in purchasing an item I currently have in my possession.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #56929 /* ~See this golden rope I have here? 'Tis a relic of no small power, yours for the buying... if this is of any interest to you, of course.~ */
  IF ~~ THEN REPLY #56930 /* ~That depends. What does this rope do?~ */ GOTO 4
  IF ~~ THEN REPLY #56931 /* ~No, I have no interest in purchasing anything from you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0 26.0
  SAY #56932 /* ~Well now, what this gilded rope can do and what it can be used for are separate things. A bit of explanation is necessary in order for you to understand.~ */
  IF ~~ THEN REPLY #56933 /* ~Go on, then.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #56935 /* ~Are you sure? This rope has value beyond its mere function, and I am prepared to offer it to you at a very reasonable price. Surely you will at least consider!~ */
  IF ~~ THEN REPLY #56937 /* ~Tell me what the rope does, if it's so valuable.~ */ GOTO 4
  IF ~~ THEN REPLY #56938 /* ~No. As I said, I'm not interested.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1 17.3 18.2 19.2 20.5 22.3 23.3 24.3
  SAY #56939 /* ~Ah. A pity. I shall try my best to find another buyer then. If you change your mind, do return. I promise it shall be worth your while.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #56940 /* ~First, to add credibility to its value, you must know that the rope belonged to the infamous Jarlaxle, until I stole it, that is. You do know of whom I speak, yes?~ */
  IF ~!IsValidForPartyDialog("Viconia")
!IsValidForPartyDialog("Korgan")~ THEN REPLY #56947 /* ~Jarlaxle? No, I don't think I've heard of him.~ */ GOTO 9
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICONIJ~ 172
  IF ~!IsValidForPartyDialog("Viconia")
IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGANJ~ 171
END

IF ~~ THEN BEGIN 8 // from:
  SAY #56941 /* ~Correct, and he always has much magic in his possession, and this rope was once his. Sad for him that he didn't have it during his stay in Ust Natha, to be sure.~ */
  IF ~~ THEN REPLY #56944 /* ~Sad? Why is that?~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #56954 /* ~No? That is rather odd. I thought all drow knew of the mercenary Jarlaxle. No matter, all that you need know is that he has many potent magics in his possession.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #56955 /* ~Or at least he *did*. This gilded rope once belonged to him, and from what I hear, he sorely missed it during his stay in Ust Natha. Sad, really, but it's not my fault.~ */
  IF ~~ THEN REPLY #56956 /* ~Sad? What is sad about it?~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 8.0 10.0
  SAY #56957 /* ~As the story went, Jarlaxle came on a mission for House Jae'llat, helping in a war against House Gillish. 'Twas done in an orgy of blood to please even Lolth.~ */
  IF ~~ THEN DO ~SetGlobal("VisajToldStory","LOCALS",1)~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #56958 /* ~In the sacrifices that followed, though, the matron of Jae'llat refused to pay Jarlaxle, saying that the service rendered to the Spider Queen should be payment enough.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #56960 /* ~According to the tales, Jarlaxle simply bowed and left even as the gathered House mocked him and spread the story of his foolishness.~ */
  IF ~~ THEN REPLY #56963 /* ~What does this have to do with the rope?~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #56964 /* ~Jarlaxle enacted a plan of revenge... he planned on acquiring the wardstone that would allow him entrance into House Jae'llat so he could return their favor.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #56965 /* ~But the wardstone was held by the ancient founder of Ust Natha, Deirex, a powerful lich residing in the mage tower. The rope was to protect Jarlaxle from Deirex's magic.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #56966 /* ~I, ah, swapped the real rope with a fake, however. Jarlaxle's men were imprisoned by the lich, and the rogue was laughed out of the city for the failure.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #56967 /* ~This is the real rope, however... with it, you would be immune to Deirex's power and could loot the mage tower as you pleased! Consider the possibilities!~ */
  IF ~~ THEN REPLY #56968 /* ~How do I know you aren't just trying to sell me some other fake rope?~ */ GOTO 18
  IF ~~ THEN REPLY #56969 /* ~And is Jarlaxle going to come looking for this item?~ */ GOTO 19
  IF ~~ THEN REPLY #56970 /* ~Interesting. How much are you asking for it?~ */ GOTO 20
  IF ~~ THEN REPLY #56971 /* ~No, I don't think I'm interested in your rope.~ */ GOTO 6
END

IF ~~ THEN BEGIN 18 // from: 17.0 19.0 26.2
  SAY #56972 /* ~I assure you it is real. The dweomer is obvious: See how it glows! And to be honest, if the rogue ever attempts to regain it, I'd rather not have it on me.~ */
  IF ~~ THEN REPLY #56973 /* ~So you think Jarlaxle might come looking for it?~ */ GOTO 19
  IF ~~ THEN REPLY #56974 /* ~Interesting. How much are you asking for it?~ */ GOTO 20
  IF ~~ THEN REPLY #56975 /* ~No, I don't think I'm interested in your rope.~ */ GOTO 6
END

IF ~~ THEN BEGIN 19 // from: 17.1 18.0 26.3
  SAY #56976 /* ~One can never be sure. If he does, you seem more capable of dealing with him than I. Use it quickly and dispose of it, and he may never know.~ */
  IF ~~ THEN REPLY #56979 /* ~How do I know you aren't just trying to sell me some other fake rope?~ */ GOTO 18
  IF ~~ THEN REPLY #56980 /* ~Interesting. How much are you asking for it?~ */ GOTO 20
  IF ~~ THEN REPLY #56981 /* ~No, I don't think I'm interested in your rope.~ */ GOTO 6
END

IF ~~ THEN BEGIN 20 // from: 17.2 18.1 19.1 26.1
  SAY #56984 /* ~Not much at all. A mere 1,000 gold and it's yours, my <LADYLORD>.~ */
  IF ~PartyGoldGT(999)~ THEN REPLY #56985 /* ~That's a fair price. Here you go.~ */ DO ~GiveItemCreate("miscbe",LastTalkedToBy,0,0,0)
TakePartyGold(1000)
~ GOTO 21
  IF ~PartyGoldLT(1000)~ THEN REPLY #56986 /* ~I'm afraid I don't have that much money.~ */ GOTO 22
  IF ~CheckStatGT(LastTalkedToBy,14,CHR)~ THEN REPLY #56987 /* ~Is there no way you could charge less for it?~ */ GOTO 23
  IF ~CheckStatLT(LastTalkedToBy,15,CHR)~ THEN REPLY #56990 /* ~Is there no way you could charge less for it?~ */ GOTO 24
  IF ~~ THEN REPLY #57033 /* ~Actually, how about you hand over that rope, and I won't kill you... and we'll call it even?~ */ GOTO 27
  IF ~~ THEN REPLY #56991 /* ~No, I don't think I'm interested.~ */ GOTO 6
END

IF ~~ THEN BEGIN 21 // from: 20.0 22.0 23.0 24.0
  SAY #56992 /* ~Excellent; that is a relief. You should be able to enter the mage tower and be safe, though I wouldn't attack Deirex if you can avoid it. Good luck, friend.~ */
  IF ~~ THEN DO ~EscapeArea()~ UNSOLVED_JOURNAL #55435 /* ~Intrigue with Jarlaxle

Visaj told me of Jarlaxle and his failed attempt to get revenge on a House that had refused him payment for services rendered. Visaj says that he stole a magical rope from Jarlaxle. With it, I would be immune to imprisonment, and I can loot the home of Deirex safely, protected from the lich inside. I suppose there is only one way to test it.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #56995 /* ~No? Hmmm... I had thought the favor of House Despana would have rewarded you better. Perhaps 750 gp, then? Can you afford that?~ */
  IF ~PartyGoldGT(749)~ THEN REPLY #56996 /* ~Yes, I can. Here you go.~ */ DO ~GiveItemCreate("miscbe",LastTalkedToBy,0,0,0)
TakePartyGold(750)~ GOTO 21
  IF ~PartyGoldLT(750)~ THEN REPLY #56997 /* ~No, I do not have that much either.~ */ GOTO 25
  IF ~~ THEN REPLY #57034 /* ~Actually, how about you hand over that rope, and I won't kill you... and we'll call it even?~ */ GOTO 27
  IF ~~ THEN REPLY #56998 /* ~No... and I don't think I'm interested either.~ */ GOTO 6
END

IF ~~ THEN BEGIN 23 // from: 20.2
  SAY #56999 /* ~Very well. 500 gp, my friend... but no lower. It is a steal at that price.~ */
  IF ~PartyGoldGT(499)~ THEN REPLY #57001 /* ~All right, I'll take it. Here you go.~ */ DO ~TakePartyGold(500)
GiveItemCreate("miscbe",LastTalkedToBy,0,0,0)~ GOTO 21
  IF ~PartyGoldLT(500)~ THEN REPLY #57002 /* ~I don't have that much coin, I'm afraid.~ */ GOTO 25
  IF ~~ THEN REPLY #57035 /* ~Actually, how about you hand over that rope, and I won't kill you... and we'll call it even?~ */ GOTO 27
  IF ~~ THEN REPLY #57003 /* ~No, I don't think I'm interested anymore.~ */ GOTO 6
END

IF ~~ THEN BEGIN 24 // from: 20.3
  SAY #57000 /* ~Very well. 750 gp, my friend... but no lower.~ */
  IF ~PartyGoldGT(749)~ THEN REPLY #57004 /* ~All right, I'll take it.~ */ DO ~TakePartyGold(750)
GiveItemCreate("miscbe",LastTalkedToBy,0,0,0)~ GOTO 21
  IF ~PartyGoldLT(750)~ THEN REPLY #57005 /* ~I'm afraid I don't have that much coin.~ */ GOTO 25
  IF ~~ THEN REPLY #57036 /* ~Actually, how about you hand over that rope, and I won't kill you... and we'll call it even?~ */ GOTO 27
  IF ~~ THEN REPLY #57006 /* ~No, I don't think I'm interested anymore.~ */ GOTO 6
END

IF ~~ THEN BEGIN 25 // from: 22.1 23.1 24.1
  SAY #57007 /* ~Ah, that is a shame. I shall find another buyer then. If you gather enough coin, do come back. If I still have the rope, I'll be happy to offer it to you.~ */
  IF ~~ THEN EXIT
END

IF ~!PartyHasItem("miscbe")
Global("JarlaxleHQ","GLOBAL",0)~ THEN BEGIN 26 // from:
  SAY #57008 /* ~You have returned, my friend! I still have the gilded rope, if you are interested in purchasing it. Have you changed your mind, perhaps?~ */
  IF ~Global("VisajToldStory","LOCALS",0)~ THEN REPLY #57009 /* ~Tell me what the rope does first.~ */ GOTO 4
  IF ~Global("VisajToldStory","LOCALS",1)~ THEN REPLY #57011 /* ~How much are you asking for it again?~ */ GOTO 20
  IF ~Global("VisajToldStory","LOCALS",1)~ THEN REPLY #57013 /* ~How do I know you aren't selling me a fake?~ */ GOTO 18
  IF ~Global("VisajToldStory","LOCALS",1)~ THEN REPLY #57015 /* ~I would like to know if Jarlaxle is going to come looking for this.~ */ GOTO 19
  IF ~Global("VisajToldStory","LOCALS",1)~ THEN REPLY #57016 /* ~I've decided that if you don't hand over that rope right now, you're going to suffer immensely. Get the picture?~ */ GOTO 27
  IF ~~ THEN REPLY #57018 /* ~No, I'm still not interested.~ */ GOTO 28
END

IF ~~ THEN BEGIN 27 // from: 20.4 22.2 23.2 24.2 26.4
  SAY #57022 /* ~Wh-what? You... you wouldn't *dare*!~ */
  IF ~~ THEN REPLY #57024 /* ~I would. Now hand it over.~ */ GOTO 29
  IF ~~ THEN REPLY #57025 /* ~What are you going to do? Tell Jarlaxle? Hand it over.~ */ GOTO 29
  IF ~~ THEN REPLY #57027 /* ~Maybe not. Forget I said anything.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 26.5
  SAY #57029 /* ~As you wish. I shall still be here for a while yet, my friend.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0 27.1
  SAY #57031 /* ~V-violence isn't... isn't necessary! If you want the rope so badly, then... then here! Take it! Just leave me be! May Lolth have your hide, cretin!~ */
  IF ~~ THEN DO ~GiveItemCreate("miscbe",LastTalkedToBy,0,0,0)
EscapeArea()~ UNSOLVED_JOURNAL #55435 /* ~Intrigue with Jarlaxle

Visaj told me of Jarlaxle and his failed attempt to get revenge on a House that had refused him payment for services rendered. Visaj says that he stole a magical rope from Jarlaxle. With it, I would be immune to imprisonment, and I can loot the home of Deirex safely, protected from the lich inside. I suppose there is only one way to test it.~ */ EXIT
END

IF ~~ THEN BEGIN 30 // from: 27.2
  SAY #57032 /* ~A bluff, then, is it? You are a fool to attempt such. If you wish to gain the rope from me, you shall have to pay for it like anyone else.~ */
  IF ~~ THEN EXIT
END

IF ~Global("Attacked","LOCALS",1)~ THEN BEGIN 31 // from:
  SAY #57037 /* ~What?! You dare attack me in the market?! You DARE?! GUARDS! GUARDS!~ */
  IF ~~ THEN DO ~SetGlobal("DrowCityHostile","GLOBAL",1)
EscapeArea()~ EXIT
END

IF ~Global("JarlaxleHQ","GLOBAL",1)~ THEN BEGIN 32 // from:
  SAY #57072 /* ~I am here, Commander, at your service.~ */
  IF ~~ THEN DO ~SetGlobalTimer("JarlaxleTimer","GLOBAL",ONE_DAY)~ EXTERN ~JARLAXLE~ 4
END

IF ~~ THEN BEGIN 33 // from:
  SAY #57074 /* ~I did not, Commander.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 5
END

IF ~~ THEN BEGIN 34 // from:
  SAY #57136 /* ~My apologies, Commander. An oversight on my part.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 16
END

IF ~~ THEN BEGIN 35 // from:
  SAY #57142 /* ~Perhaps a day, Commander. We are in no rush.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 20
END

IF ~~ THEN BEGIN 36 // from:
  SAY #57151 /* ~A considerable amount, Commander. There are more than a few nobles who would pay dearly for the opportunity to vex the Jae'llat, regardless of their worth.~ */
  IF ~~ THEN EXTERN ~JARLAXLE~ 24
END
