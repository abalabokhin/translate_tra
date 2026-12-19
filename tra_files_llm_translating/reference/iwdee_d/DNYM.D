// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DNYM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DNYM~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7953 /* ~Mallan uss, dis malli usstan tal tanas talthalra. Usstan zha Nym.~ */
  IF ~~ THEN REPLY #11001 /* ~Excuse me, but I don't understand what you're saying.~ */ GOTO 1
  IF ~  Race(LastTalkedToBy,ELF)
~ THEN REPLY #11002 /* ~Do not befoul this meeting with your corrupt dark elven speech.~ */ GOTO 2
  IF ~  Race(LastTalkedToBy,DWARF)
~ THEN REPLY #11003 /* ~You must be able to see that I'm a dwarf, so I'm puzzled as to why you would *dare* speak your putrid drow language in my presence.~ */ GOTO 2
  IF ~~ THEN REPLY #11004 /* ~Quit the mumbo-jumbo, friend. Speak Common.~ */ GOTO 1
  IF ~~ THEN REPLY #11007 /* ~Die, drow scum!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.3
  SAY #11008 /* ~I apologize, honored customer. I will speak in your Common tongue for our mutual convenience. I am Nym.~ */
  IF ~~ THEN REPLY #11009 /* ~Customer? Are you a merchant of some kind?~ */ GOTO 3
  IF ~~ THEN REPLY #11010 /* ~Great. Show me your wares.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11011 /* ~How did a dark elf wind up in a village of deep gnomes? Deep gnomes hate drow, don't they?~ */ GOTO 4
  IF ~~ THEN REPLY #11012 /* ~Well, Nym... die, drow scum!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11013 /* ~I have to go. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #11016 /* ~As you wish. I will continue in the Common tongue of surface-dwellers if that makes you feel more at ease. I am Nym. Now, shall we get down to business?~ */
  IF ~~ THEN REPLY #11018 /* ~Business? Are you a merchant of some kind?~ */ GOTO 3
  IF ~~ THEN REPLY #11019 /* ~Certainly. Show me what you have to offer.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11029 /* ~How did a *drow* like *you* wind up in a community of deep gnomes? Deep gnomes hate your kind, don't they?~ */ GOTO 4
  IF ~~ THEN REPLY #11030 /* ~No, I think not. I think you'll be dying by my hand, drow.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11031 /* ~I must go now. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #11060 /* ~I am a merchant in these darkened caverns, yes. Contrary to what some surface-dwellers may think, there is an entire world down here. People have the same needs here that they would have anywhere. I satisfy those needs.~ */
  IF ~~ THEN REPLY #11061 /* ~I'd like to see your goods. Perhaps you have something that might interest me.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11062 /* ~Being an Underdark merchant sounds like it could be a dangerous and short career.~ */ GOTO 5
  IF ~~ THEN REPLY #11064 /* ~You're about to satiate my yearly need to kill a manipulative dark elf bastard.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11066 /* ~Interesting. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.2
  SAY #11067 /* ~Dire need overcomes simple hatred in periods of duress. I am a businessman. Petty racial differences are irrelevant in my dealings. The deep gnomes have gems. I have goods. It's an excellent relationship. Most profitable.~ */
  IF ~~ THEN REPLY #11061 /* ~I'd like to see your goods. Perhaps you have something that might interest me.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11062 /* ~Being an Underdark merchant sounds like it could be a dangerous and short career.~ */ GOTO 5
  IF ~~ THEN REPLY #11071 /* ~Manipulative scum like you should be wiped from the face *and* the bowels of Faerûn. I'll be doing the world a favor when I kill you.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11072 /* ~Hmm. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.1 10.1 11.2 18.2 19.2
  SAY #11073 /* ~For many, it is. However, I have been in this trade for over four hundred years. I have seen my way into and out of places that no other dark elf has even seen. You'd be surprised how powerful a single merchant can be.~ */
  IF ~~ THEN REPLY #11074 /* ~Interesting. Show me your goods.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11080 /* ~Really? Where have you been?~ */ GOTO 6
  IF ~~ THEN REPLY #11087 /* ~You're the one that's going to be surprised when I'm standing over your dying corpse. I'm about to do the world a favor.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11088 /* ~I have to be going, Nym. Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #11100 /* ~Ah, well... I have seen many things, been many places. The gem mines of Thay aren't quite as frightening as some might lead you to believe. The depths of the Moonsea *aren't* filled with undead. Oh, and the treasury of Dorn's Deep wasn't very secure even when it was inhabited by the dwarves.~ */
  IF ~~ THEN REPLY #11135 /* ~Hmm. Let me see your goods, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11136 /* ~Wait. What are you getting at?~ */ DO ~SetGlobal("Voice_Quest","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #11137 /* ~I hate thieving drow scum. Die!~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11138 /* ~Interesting. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #11139 /* ~The darthiir and dwarven artifacts produced by the so-called "Time of Cooperation" were too valuable to resist. Selling the artifacts to the goblinoid armies was the best business decision I ever made.~ */
  IF ~~ THEN REPLY #11140 /* ~Why's that?~ */ GOTO 8
  IF ~~ THEN REPLY #11141 /* ~All those cursed elves, these ruined dwarven citadels... Two ancient cultures exterminated because of you, Nym. That's it. You're going to pay for what you did.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11142 /* ~I have to go now, Nym. Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #11143 /* ~It had so many angles to play. The stupid goblins went bankrupt just to buy artifacts that they couldn't use properly. The dwarves who were threatening to attack some drow outposts were implicated, and the darthiir slit their own throats when they decided to wage war against the goblins *and* dwarves. Silly elves.~ */
  IF ~~ THEN REPLY #11157 /* ~You know, I'm not particularly fond of what you did, but you may have something I need. Let me see what you have.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11170 /* ~Good job, Nym. I would have made the same decision. Now, if you would be so kind as to show me your wares...~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11171 /* ~You bastard. You're responsible for thousands upon thousands of deaths. You may have gone for hundreds of years without getting caught, but you're not getting away from me.~ */ DO ~Enemy()
~ EXIT
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 1.4 2.4 3.3 4.3 5.3 6.3 7.2 8.3 10.2 11.3 12.4 13.0 14.4 15.0 16.3 17.1 18.1 19.1
  SAY #11173 /* ~Aluve.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 11 19 18 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 10 // from:
  SAY #11174 /* ~I welcome you back, honored customer.~ */
  IF ~~ THEN REPLY #11184 /* ~Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11187 /* ~Nym, isn't it dangerous being an Underdark merchant?~ */ GOTO 5
  IF ~~ THEN REPLY #11189 /* ~I was just stopping to greet you. Farewell.~ */ GOTO 9
END

IF WEIGHT #3 /* Triggers after states #: 19 18 even though they appear after this state */
~  NumTimesTalkedToGT(0)
PartyHasItem("BeetShld")
GlobalLT("Nym_Shield","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #11190 /* ~I welcome you back, honored customer. That's an excellent shield you have there. Rhino beetles are incredibly durable creatures. You know, for such an honored customer, I might be able to have this enchanted...~ */
  IF ~~ THEN REPLY #11191 /* ~How much would it cost to enchant the shield?~ */ GOTO 12
  IF ~~ THEN REPLY #11192 /* ~Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11195 /* ~Nym, isn't it dangerous being an Underdark merchant?~ */ GOTO 5
  IF ~~ THEN REPLY #11196 /* ~I was just stopping to greet you. Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #11199 /* ~For the small sum of 30,000 of your gold pieces, it could easily be done.~ */
  IF ~  PartyGoldGT(29999)
~ THEN REPLY #11203 /* ~Sounds good, Nym. Here's the money.~ */ DO ~TakePartyGold(30000)
TakePartyItem("BeetShld")
SetGlobal("Nym_Shield","GLOBAL",1)
SetGlobalTimer("Nym_Timer","GLOBAL",THREE_DAYS)
~ GOTO 13
  IF ~  PartyGoldLT(30000)
~ THEN REPLY #11203 /* ~Sounds good, Nym. Here's the money.~ */ GOTO 17
  IF ~~ THEN REPLY #11207 /* ~That's outrageous! Lower your prices or I'm not interested.~ */ GOTO 14
  IF ~~ THEN REPLY #11211 /* ~Maybe some other time. Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11189 /* ~I was just stopping to greet you. Farewell.~ */ GOTO 9
END

IF ~~ THEN BEGIN 13 // from: 12.0 16.0
  SAY #11213 /* ~A most excellent choice, honored customer. Come back in three days and your shield will be ready.~ */
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 14 // from: 12.2
  SAY #11215 /* ~Hmm. You are not only incredibly powerful, but also a tough bargainer. I will give you an enchanted shield and this beautiful magical dagger for only 33,000 gold coins.~ */
  IF ~  PartyGoldGT(32999)
~ THEN REPLY #11216 /* ~Okay. That seems reasonable.~ */ DO ~TakePartyGold(33000)
TakePartyItem("BeetShld")
GiveItemCreate("NymDagg",LastTalkedToBy,1,1,1)
SetGlobal("Nym_Shield","GLOBAL",1)
SetGlobalTimer("Nym_Timer","GLOBAL",THREE_DAYS)
~ GOTO 15
  IF ~  PartyGoldLT(33000)
~ THEN REPLY #11216 /* ~Okay. That seems reasonable.~ */ GOTO 17
  IF ~~ THEN REPLY #11218 /* ~I don't want the dagger. I just want the shield. And I don't want to pay thirty three thousand gold for it.~ */ GOTO 16
  IF ~~ THEN REPLY #11211 /* ~Maybe some other time. Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #11249 /* ~Your impeccable taste and shrewd business sense indicate fine breeding and a keen mind. Here is your dagger, honored customer. The shield will be ready in three days.~ */
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 16 // from: 14.2
  SAY #11251 /* ~Of course, of course. It was insulting of me to imply otherwise. What would this honored customer want with a trinket, a small jeweled dagger, a nothing? To apologize for the insult, I will offer you a more powerful enchantment on the shield for a lower price. Your charisma has swayed me down to the insane price of 28,000 gold coins.~ */
  IF ~  PartyGoldGT(27999)
~ THEN REPLY #11252 /* ~That sounds like a good offer. Here's the money, Nym.~ */ DO ~TakePartyGold(28000)
TakePartyItem("BeetShld")
SetGlobal("Nym_Shield","GLOBAL",1)
SetGlobalTimer("Nym_Timer","GLOBAL",THREE_DAYS)
~ GOTO 13
  IF ~  PartyGoldLT(28000)
~ THEN REPLY #11252 /* ~That sounds like a good offer. Here's the money, Nym.~ */ GOTO 17
  IF ~~ THEN REPLY #11254 /* ~Maybe some other time. Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11255 /* ~Forget it. I'm not interested. Farewell, Nym.~ */ GOTO 9
END

IF ~~ THEN BEGIN 17 // from: 12.1 14.1 16.1
  SAY #11256 /* ~Honored customer, it appears that you do not have the funds necessary for this purchase. As a token of my appreciation to you, I will not give this opportunity to anyone else. Should you return with the required funds in the future, the offer will remain open.~ */
  IF ~~ THEN REPLY #11257 /* ~Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
END

IF WEIGHT #1 ~  NumTimesTalkedToGT(0)
Global("Nym_Shield","GLOBAL",1)
!GlobalTimerExpired("Nym_Timer","GLOBAL")
~ THEN BEGIN 18 // from:
  SAY #11259 /* ~I apologize, honored customer. Your shield is not yet done being enchanted. Despite the fact that drow wizards can work incredibly fast, they must work for at least three days to create such a powerful item.~ */
  IF ~~ THEN REPLY #11184 /* ~Show me your wares, Nym.~ */ DO ~StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11172 /* ~Farewell, Nym.~ */ GOTO 9
  IF ~~ THEN REPLY #11187 /* ~Nym, isn't it dangerous being an Underdark merchant?~ */ GOTO 5
END

IF WEIGHT #2 ~  NumTimesTalkedToGT(0)
Global("Nym_Shield","GLOBAL",1)
!GlobalTimerNotExpired("Nym_Timer","GLOBAL")
~ THEN BEGIN 19 // from:
  SAY #11264 /* ~I welcome you back, honored customer. Your shield is finished. I hope that you are pleased with the results.~ */
  IF ~~ THEN REPLY #11265 /* ~Thanks. Show me your wares, Nym.~ */ DO ~GiveItemCreate("NymShld",LastTalkedToBy,1,1,1)
SetGlobal("Nym_Shield","GLOBAL",2)
StartStore("LDD_Nym",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #11266 /* ~Thanks. Farewell, Nym.~ */ DO ~GiveItemCreate("NymShld",LastTalkedToBy,1,1,1)
SetGlobal("Nym_Shield","GLOBAL",2)
~ GOTO 9
  IF ~~ THEN REPLY #11187 /* ~Nym, isn't it dangerous being an Underdark merchant?~ */ DO ~GiveItemCreate("NymShld",LastTalkedToBy,1,1,1)
SetGlobal("Nym_Shield","GLOBAL",2)
~ GOTO 5
END
