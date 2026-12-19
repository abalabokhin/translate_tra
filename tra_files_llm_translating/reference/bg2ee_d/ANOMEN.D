// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANOMEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANOMEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 19 26 even though they appear after this state */
~Gender(LastTalkedToBy,MALE)
!Global("AnomenIsEnemy","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #6112 /* ~Strangers! Perhaps you have more courage than the worms that frequent this pit of corruption. I am Anomen, warrior priest of Helm. What is your name?~ [ANOMEN01] */
  IF ~~ THEN REPLY #6113 /* ~I am <GABBER>. It is a pleasure to meet you.~ */ GOTO 1
  IF ~~ THEN REPLY #6114 /* ~Where did you get the idiotic accent from? Reading too many romance novels?~ */ GOTO 2
  IF ~~ THEN REPLY #6116 /* ~None of your business, Anomen. Get out of my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6117 /* ~Well met! Speak then! Is your heart filled with courage or be it steeped in cowardice?~ */
  IF ~~ THEN REPLY #6118 /* ~When there is cause for courage, I have it in abundance.~ */ GOTO 5
  IF ~~ THEN REPLY #6119 /* ~Truly, sir, I am a coward through and through. ~ */ GOTO 3
  IF ~~ THEN REPLY #6120 /* ~You must excuse me, warrior. I haven't the time to speak with you. ~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #6121 /* ~Watch your tongue, dog! Tell me true, be you a force for evil or good?~ */
  IF ~~ THEN REPLY #6123 /* ~I am a force of righteousness.~ */ GOTO 6
  IF ~~ THEN REPLY #6124 /* ~There is no true good or evil. The universe is a balance of all things.~ */ GOTO 7
  IF ~~ THEN REPLY #6125 /* ~I am no weak-willed goody two-shoes. I take what I want, when I want!~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 11.2
  SAY #6126 /* ~Fearful of your own shadow, eh, rogue? Come back when you have obtained a squire's measure of courage. I shall still be here, searching in vain for adventurers of merit.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToAnomen","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 6.1 10.1 13.1 14.2 16.0 17.1 20.0
  SAY #6127 /* ~So be it! If you seek to right the wrongs of this blighted land, then I am the man you should to speak to. Methinks I shall still be here searching in vain for adventurers of merit. ~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToAnomen","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #6128 /* ~I trust that your accounting is true. Tell me then, <GABBER>, be you a force for evil or good?~ */
  IF ~~ THEN REPLY #6129 /* ~I am a force of righteousness.~ */ GOTO 6
  IF ~~ THEN REPLY #6130 /* ~There is no true good or true evil. The universe is a balance of all things.~ */ GOTO 7
  IF ~~ THEN REPLY #6133 /* ~I am no weak-willed goody-two-shoes. I take what I want, when I want it!~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 2.0 5.0 11.0 14.0 15.0
  SAY #6135 /* ~Perchance I have found worthy companions. I seek to be knighted in the Most Noble Order of the Radiant Heart, and I must prove my worth first. Have you need of a strong warrior, my <PRO_LADYLORD>?~ */
  IF ~  Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #6147 /* ~I would be infinitely pleased to have you join me. Welcome!~ */ DO ~RealSetGlobalTimer("AnomenRomance","GLOBAL",2000)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("AnomenRomanceActive","GLOBAL",1)
SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)
~ GOTO 21
  IF ~~ THEN REPLY #6148 /* ~Regretfully, I must decline your offer. ~ */ GOTO 4
  IF ~  !Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #55350 /* ~I would be infinitely pleased to have you join me. Welcome!~ */ DO ~SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)
~ GOTO 21
END

IF ~~ THEN BEGIN 7 // from: 2.1 5.1 15.1
  SAY #6149 /* ~Bah! The excuse of the damned! Begone from my sight and enter not back into it until your heart be prepared to honor purity and the triumph of what is good.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToAnomen","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.2 5.2 11.1 15.2
  SAY #6150 /* ~If this is so, then you are truly a fool to cross my path. Renounce your words and confess your sins! Mayhaps I will let you live.~ */
  IF ~~ THEN REPLY #6151 /* ~Your threats are empty! My weapons shall do my speaking from this point forward.~ */ GOTO 9
  IF ~~ THEN REPLY #6152 /* ~I hereby renounce my path of evil and pledge to follow the path of righteousness for as long as I shall live.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #6153 /* ~Servant of evil! Would that this were a place appropriate to send you to the Hell that most assuredly awaits you! Another time, fiend!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenIsEnemy","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #6154 /* ~If you truly wish to choose the righteous way, then you shall need a guide. Shall I join you on your journey to salvation?~ */
  IF ~  Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #6155 /* ~I would be pleased to have you join me.~ */ DO ~RealSetGlobalTimer("AnomenRomance","GLOBAL",2000)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("AnomenRomanceActive","GLOBAL",1)
SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)~ GOTO 21
  IF ~~ THEN REPLY #6156 /* ~This is a road that I must walk alone. I must decline your offer.~ */ GOTO 4
  IF ~  !Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #55351 /* ~I would be pleased to have you join me.~ */ DO ~SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)
~ GOTO 21
END

IF ~~ THEN BEGIN 11 // from:
  SAY #6157 /* ~The adventurer returns. Have you chosen the path of righteousness?~ */
  IF ~~ THEN REPLY #6158 /* ~Indeed I have.~ */ GOTO 6
  IF ~~ THEN REPLY #6159 /* ~The blathering about righteousness is the swan song of the weak. I will not listen to such idiocy.~ */ GOTO 8
  IF ~~ THEN REPLY #6160 /* ~I am not prepared to accept that path.~ */ GOTO 3
END

IF WEIGHT #3 /* Triggers after states #: 19 26 even though they appear after this state */
~Gender(LastTalkedToBy,FEMALE)
!Global("AnomenIsEnemy","GLOBAL",1)~ THEN BEGIN 12 // from:
  SAY #6161 /* ~Fair lady, what brings you to this cesspool of corruption?~ [ANOMEN02] */
  IF ~~ THEN REPLY #6162 /* ~That is none of your affair.~ */ GOTO 13
  IF ~~ THEN REPLY #6163 /* ~I seek adventure and honor.~ */ GOTO 14
  IF ~~ THEN REPLY #6164 /* ~I only wish to rest here awhile and partake of the pleasures within.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #6165 /* ~In truth, it is. I am honor-bound to protect all persons from corruption and evil. This place contains both. Be you an adventurer who comes seeking others of like mind?~ */
  IF ~~ THEN REPLY #6166 /* ~Indeed, I am. And who might you be?~ */ GOTO 14
  IF ~~ THEN REPLY #6167 /* ~As I said before, it is none of your affair.~ */ GOTO 4
  IF ~~ THEN REPLY #6168 /* ~I only wish to rest here awhile and partake of the pleasures within.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 12.1 13.0
  SAY #6169 /* ~Chance smiles upon you, for I am an adventurer of some worth. I am Anomen, warrior-priest of Helm. What is your name?~ */
  IF ~~ THEN REPLY #6170 /* ~I am <GABBER>. It is a pleasure to meet you.~ */ GOTO 6
  IF ~~ THEN REPLY #6171 /* ~Where did you get the idiotic accent from? Have you been reading too many romance novels?~ */ GOTO 15
  IF ~~ THEN REPLY #6172 /* ~None of your business, Anomen. Get out of my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 15 // from: 12.2 14.1
  SAY #6173 /* ~I shall let that pass. Tell me true, be you a force for good or for evil?~ */
  IF ~~ THEN REPLY #6174 /* ~I am a force of righteousness.~ */ GOTO 6
  IF ~~ THEN REPLY #6175 /* ~There is no true good or true evil. The universe is a balance of all things.~ */ GOTO 7
  IF ~~ THEN REPLY #6176 /* ~I am no weak-willed goody-two-shoes. I take what I want, when I want it!~ */ GOTO 8
END

IF ~~ THEN BEGIN 16 // from: 13.2
  SAY #6177 /* ~I tell you truly, this place is not for you. 'Tis a foul place for a lady to be.~ */
  IF ~~ THEN REPLY #6178 /* ~You are not the one to decide where I should and should not be. Get out of my way.~ */ GOTO 4
  IF ~~ THEN REPLY #6179 /* ~If that is so, then what are you doing here?~ */ GOTO 18
  IF ~~ THEN REPLY #6180 /* ~Where should I be then?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.2 18.0
  SAY #6181 /* ~Perhaps your path links closely to my own. I seek to be knighted in the Most Noble Order of the Radiant Heart and must prove my worth first. Have you need of a strong mace?~ */
  IF ~  Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #6182 /* ~I would be infinitely pleased to have you join me. Welcome!~ */ DO ~SetGlobalTimer("AnomenRomance","GLOBAL",2000)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("AnomenRomanceActive","GLOBAL",1)
SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)~ GOTO 21
  IF ~~ THEN REPLY #6183 /* ~Regretfully, I must decline your offer. ~ */ GOTO 4
  IF ~  !Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #55352 /* ~I would be infinitely pleased to have you join me. Welcome!~ */ DO ~SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)
~ GOTO 21
END

IF ~~ THEN BEGIN 18 // from: 16.1
  SAY #6184 /* ~One cannot seek to rid the earth of foul corruption by avoiding that same corruption. ~ */
  IF ~~ THEN GOTO 17
END

IF WEIGHT #1 /* Triggers after states #: 26 even though they appear after this state */
~Global("TalkedToAnomen","GLOBAL",1)
!Global("AnomenIsEnemy","GLOBAL",1)~ THEN BEGIN 19 // from:
  SAY #23758 /* ~Have you changed your minds? Do you wish to strive for good and noble ends?~ [ANOMEN98] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #23759 /* ~If you have, then I am ready to add my martial skill to your repertoire. What say you?~ */
  IF ~~ THEN REPLY #23760 /* ~I have no need of another companion at this point.~ */ GOTO 4
  IF ~  Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #23761 /* ~I am in need of another warrior. Join with us.~ */ DO ~SetGlobalTimer("AnomenRomance","GLOBAL",ONE_DAY)
SetGlobal("LoveTalk","LOCALS",1)
SetGlobal("AnomenRomanceActive","GLOBAL",1)
SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)~ GOTO 21
  IF ~  !Global("AnomenMatch","GLOBAL",1)
~ THEN REPLY #55353 /* ~I am in need of another warrior. Join with us.~ */ DO ~SetGlobalTimer("AnomenJoined","GLOBAL",FIVE_DAYS)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 6.0 6.2 10.0 10.2 17.0 17.2 20.1 20.2
  SAY #42173 /* ~Excellent! Adventure and honor await us both!~ */
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42174 /* ~I should tell you first, perhaps, that I seek to rescue an old friend who is being held hostage by the Cowled Wizards. There may be significant risk.~ */ GOTO 22
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #58682 /* ~You should know that I am hunting a powerful wizard by the name of Irenicus. There will be considerable danger involved.~ */ GOTO 25
  IF ~~ THEN REPLY #42175 /* ~All right, let's go.~ */ DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #42176 /* ~Truly? It sounds like a worthy cause to pursue. But who is this friend that you speak of?~ */
  IF ~~ THEN REPLY #42177 /* ~An old friend... Imoen. We grew up together at Candlekeep, and I'm not about to abandon her to these wizards.~ */ GOTO 23
  IF ~~ THEN REPLY #42178 /* ~That's none of your concern right now.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #42179 /* ~Ah, the rescue of a childhood companion! Come, then, my new friend! Let us strive to find this Imoen of yours and challenge all the dangers that bar our way!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.1
  SAY #42180 /* ~Hm. Then I hope that your friend's imprisonment be unjust, for to seek otherwise would bring my wrath upon you. But I trust that it is... so let us begin your valiant quest anon!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 25 // from: 21.1
  SAY #58683 /* ~I am sure the wizard deserves whatever horrid fate lies in store for him. Anomen Delryn shall stand beside you in your quest!~ */
  IF ~~ THEN DO ~JoinParty()~ EXIT
END

IF WEIGHT #0 ~Global("AnomenIsEnemy","GLOBAL",1)~ THEN BEGIN 26 // from:
  SAY #58694 /* ~You! I remember you, fiend! Now you face your fate at the righteous hands of Anomen Delryn!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()~ EXIT
END
