// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IGNATI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IGNATI~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17068 /* ~Tanar'ri~ */
  IF ~~ THEN REPLY #17069 /* ~Tanar'ri~ */ DO ~~ GOTO 1
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17070 /* ~I'm interested. What do you have?~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17078 /* ~I've no time to waste speaking with you.~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17079 /* ~Wait, wait! Do not leave us here! I sense you are a soul that will not let us rot here. Please, you must certainly have prowess enough to release us!~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17071 /* ~Silence, ignoramus! Begone from my sight and bother me no more!~ */
  IF ~~ THEN REPLY #17072 /* ~No more so than the next person. I use violence where I must and avoid it when I can.~ */ DO ~~ GOTO 5
  IF ~~ THEN REPLY #17073 /* ~I'm having several right now. Really good ones too. You'd laugh if you could see them. Well, no, maybe YOU wouldn't.~ */ DO ~~ GOTO 6
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17074 /* ~That is a loaded question. Violence is part of our world. It is unavoidable in some measure.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17080 /* ~I beg of you, please free us! I have never begged before, and yet I do it now so I might wreak vengeance on Lehtinan and end his sick and twisted enterprise!~ [HENDAK06] */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17081 /* ~I have done what I can to aid these other slaves and keep them living through the battles that Lehtinan puts on to amuse his noble fiends.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.2 5.0 10.1
  SAY #17075 /* ~Hmm... must use violence. To be expected from one with such a despicable heritage. ~ */
  IF ~PartyGoldGT(149)
~ THEN REPLY #17076 /* ~My name is <CHARNAME>, and I am certainly not aligned with Lehtinan and his men. Who are you?~ */ DO ~TakePartyGold(150)
GiveItem("MISC78",LastTalkedToBy)~ GOTO 8
  IF ~~ THEN REPLY #17077 /* ~My name is my own business. What is it that you wish?~ */ DO ~~ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.3 5.1 10.2
  SAY #17082 /* ~Are you always this uncooperative? Yes, I suppose you would be. Basic nature to be objectionable. Not good. Next question.~ */
  IF ~~ THEN REPLY #17084 /* ~I have no argument with Lehtinan. Why should I free you?~ */ DO ~~ GOTO 7
  IF ~PartyGoldGT(199)
~ THEN REPLY #17083 /* ~I have little taste for it myself. Very well. I will attempt to free you if I can.~ */ DO ~TakePartyGold(200)
GiveItem("MISC78",LastTalkedToBy)~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3 1.4 5.2 10.3
  SAY #17085 /* ~I do not think I can help you right now. You will have to remain where you are.~ */
  IF ~PartyGoldGT(249)
~ THEN REPLY #17086 /* ~You are twisting <PRO_HISHER> words, Galvarey. That is not what <PRO_HESHE> meant.~ */ DO ~TakePartyGold(250)
GiveItem("MISC78",LastTalkedToBy)~ GOTO 8
  IF ~~ THEN REPLY #17087 /* ~I think I rather like seeing a proud man beg. I've nothing against keeping slaves, Hendak, so you'll remain in your cage where you belong.~ */ DO ~~ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #17088 /* ~Wadda you want here? Ain't nothing here for public to see. We just take care of cleanin' the sewers and such. ~ */
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17089 /* ~I suppose I might be able to help you. Tell me who you are first.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17090 /* ~Why do you ask the question if you are going to infuse the answer with your own meaning? <CHARNAME> would never...~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17091 /* ~*sigh* Flattery, is it? Tell me what you want and be quick with it.~ */ GOTO 4
  IF ~~ THEN REPLY #17092 /* ~Never what? You are clouded by personal feelings. He may not think like us at all. Can you understand an illithid? Or a beholder? He is akin to these. ~ */ DO ~~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 1.1 5.3
  SAY #17093 /* ~Thank you, but I still have no desire to waste time helping you.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1 3.0 4.1 10.0
  SAY #17094 /* ~Only in your mind. This is a farce!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.0 3.1 4.0
  SAY #17095 /* ~The questions will continue nonetheless. I do hope there will be no further outbursts.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 9 // from:
  SAY #17096 /* ~I've nothing against slavery. You'll rot in your cage until somebody decides to release you.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #17097 /* ~Deception is woven into <PRO_HISHER> very being, Jaheira. Can you comprehend the thoughts of an illithid? Or a beholder? Your <CHARNAME> is akin to these.~ */
  IF ~~ THEN REPLY #17098 /* ~I truly hope that you will be able to, friend. The beastmaster has the key to our cells. If you get the key from him, we will be able to escape!~ */ DO ~~ GOTO 7
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #17099 /* ~If I kill the bastard Lehtinan, I intend to take over the inn to ensure that no one else uses it like this. I will offer what help I can once that occurs.~ */ GOTO 2
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #17100 /* ~Now then, <CHARNAME>, what is your favorite color?~ */ GOTO 3
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #17101 /* ~Hmm... finds that violence is unavoidable. Certainly to be expected in a creature such as you.~ */ GOTO 4
END

IF ~True()~ THEN BEGIN 11 // from:
  SAY #17319 /* ~Blue you say! The color of sadness and despair! It should have been obvious! ~ */
  IF ~~ THEN EXIT
END
