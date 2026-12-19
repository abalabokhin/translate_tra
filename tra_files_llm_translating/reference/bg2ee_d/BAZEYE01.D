// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BAZEYE01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BAZEYE01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 23 even though they appear after this state */
~Global("TalkedtoIycanth","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #72258 /* ~You there! Intruder type! Why do you pester Lord Abazigal's most favored servant?~ */
  IF ~~ THEN REPLY #72259 /* ~My travels are no concern of yours.~ */ DO ~SetGlobal("TalkedtoIycanth","GLOBAL",1)~ GOTO 1
  IF ~Global("TalkedToBazmonk","GLOBAL",1)
~ THEN REPLY #72260 /* ~I seek a scroll of reversal. Have you seen one?~ */ DO ~SetGlobal("TalkedtoIycanth","GLOBAL",1)~ GOTO 2
  IF ~~ THEN REPLY #72262 /* ~Who are you, and what are these... servants of yours?~ */ DO ~SetGlobal("TalkedtoIycanth","GLOBAL",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2
  SAY #72264 /* ~Well, I am Iycanth the Enlightened, most favored wizard of Lord Abazigal, ruler of Toril! These lovely creatures are my latest experiment and most trusted friends.~ */
  IF ~~ THEN REPLY #72265 /* ~Your closest friends are eyeballs?~ */ GOTO 3
  IF ~Global("TalkedToBazmonk","GLOBAL",1)
~ THEN REPLY #72267 /* ~I seek a scroll of reversal. Do you know of one?~ */ GOTO 2
  IF ~~ THEN REPLY #72268 /* ~Experiments? Eyeballs?~ */ GOTO 3
  IF ~~ THEN REPLY #72280 /* ~You are mad.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 3.0 5.0
  SAY #72270 /* ~An Untherian delicacy? About yea wide and served with leeks?~ */
  IF ~~ THEN REPLY #72271 /* ~Um... no. A scroll of reversal. A spell to remove a geas?~ */ GOTO 4
  IF ~~ THEN REPLY #72272 /* ~You would be mad, I assume?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.2
  SAY #72273 /* ~Note, young <PRO_MANWOMAN>, the lack of mouths or other word-spewing orifices on the orbs. You would do well to evolve so finely. Now, what do you want?~ */
  IF ~~ THEN REPLY #72285 /* ~I seek a scroll of reversal. Do you know of one?~ */ GOTO 2
  IF ~~ THEN REPLY #72287 /* ~I am merely exploring. I mean no harm.~ */ GOTO 6
  IF ~~ THEN REPLY #72288 /* ~To slay you and take everything of value.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 2.0 17.4
  SAY #72274 /* ~Well, yes, I suppose I might have one floating about my underwear drawer like a weasel. And twisting them into the most frightful knots. You get the picture.~ */
  IF ~~ THEN REPLY #72275 /* ~Yes. Can I have the scroll?~ */ GOTO 8
  IF ~~ THEN REPLY #72276 /* ~Hand over the scroll, you fool, before I take it from your corpse!~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 1.3 2.1
  SAY #72282 /* ~So they say. What do you want?~ */
  IF ~~ THEN REPLY #72299 /* ~I seek a scroll of reversal. Do you know of one?~ */ GOTO 2
  IF ~~ THEN REPLY #72301 /* ~I am merely exploring. I mean no harm.~ */ GOTO 6
  IF ~~ THEN REPLY #72302 /* ~To slay you and take everything of value.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.1
  SAY #72290 /* ~Well, these are private caves. Go and bother one of the dragons if you want a bit of excitement. Good day to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToIycanth","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2 4.1 5.2 8.1 13.3
  SAY #72294 /* ~Hah! Observers! Teach this monkey a lesson! (Hmm... perhaps there's a better word than monkey... no matter.)~ */
  IF ~~ THEN DO ~SetGlobal("AttackedIycanth","AR6003",1)
CreateVisualEffectObject("SPFLESHS",Myself)
SetGlobal("TalkedToIycanth","GLOBAL",1)
CreateCreatureObject("EYESNT01",Myself,0,0,0)
CreateCreatureObject("EYESNT01",Myself,0,0,0)
CreateCreatureObject("EYEEGL01",Myself,0,0,0)
CreateCreatureObject("EYESEK01",Myself,0,0,0)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.0
  SAY #72303 /* ~I don't know how they do things where you come from, but here in Abazigal's enclave, we work for our scrolls of reversal.~ */
  IF ~~ THEN REPLY #72304 /* ~What do you want me to do?~ */ GOTO 9
  IF ~~ THEN REPLY #72305 /* ~I don't have time. Why don't you give it to me before I kill you?~ */ GOTO 7
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #72306 /* ~To be honest, I can't really leave my experiments. They're quite fragile. Plus, they smell nice. Like cheese.~ */
  IF ~~ THEN REPLY #72307 /* ~And?~ */ GOTO 10
  IF ~IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOME25J~ 39
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 33
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 19
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #72325 /* ~Several days ago, I caught a gauth beholder lurking around my eyes. He seemed to have a bit of a crush on one of them. Regardless, he had lovely eyes.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #72326 /* ~Needless to say, I took a dagger and tried to harvest an eye for my experiments. The little bastard dived into one of the pools just east of here and disappeared. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #72327 /* ~I need that eyestalk. Unfortunately, the cavern he dove into has become infested with kobolds.~ */
  IF ~~ THEN REPLY #72328 /* ~Kobolds?~ */ GOTO 13
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 13
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 15
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 18
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #72329 /* ~Or perhaps it was elder orbs in that cave... I can't remember which. No matter. Get me the eyestalk and you can have the scroll.~ */
  IF ~!PartyHasItem("bazplo08")
!Dead("bazpat01")
!Dead("bazpat02")
!Dead("bazpat03")
~ THEN REPLY #72331 /* ~I am a child of Bhaal—this is completely beneath me!~ */ GOTO 14
  IF ~!PartyHasItem("bazplo08")
!Dead("bazpat01")
!Dead("bazpat02")
!Dead("bazpat03")
~ THEN REPLY #72332 /* ~You want me to fetch this eyestalk and retrieve it for you? My standards are a little higher now.~ */ GOTO 14
  IF ~!PartyHasItem("bazplo08")
!Dead("bazpat01")
!Dead("bazpat02")
!Dead("bazpat03")
~ THEN REPLY #72333 /* ~This really isn't worth my time, but I guess I'll do it.~ */ GOTO 14
  IF ~!PartyHasItem("bazplo08")~ THEN REPLY #72335 /* ~I refuse. Give me the scroll or I'll kill you.~ */ GOTO 7
  IF ~!PartyHasItem("bazplo08")
OR(3)
Dead("bazpat01")
Dead("bazpat02")
Dead("bazpat03")
~ THEN REPLY #73270 /* ~I'll look into it.~ */ GOTO 27
  IF ~PartyHasItem("bazplo08")~ THEN REPLY #73382 /* ~I have the eyestalk right here.~ */ GOTO 25
END

IF ~~ THEN BEGIN 14 // from: 13.0 13.1 13.2
  SAY #72337 /* ~Well, excuse me! If you're too precious for the job, why don't you subcontract?~ */
  IF ~~ THEN REPLY #72338 /* ~To whom?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #72339 /* ~These men here. They seemed interested in "quests" and "adventure" earlier. ~ */
  IF ~~ THEN REPLY #72340 /* ~They appear to be rank amateurs.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #72341 /* ~Yes, I suppose they do. You seem resourceful. Find some way to help them, and I'm sure they'll take the "quest."~ */
  IF ~~ THEN UNSOLVED_JOURNAL #72343 /* ~Iycanth's eyestalk

I've been sent to fetch and retrieve a gauth beholder's eyestalk for the mad wizard Iycanth. Apparently, the gauth has disappeared into one of the pools to the east of Iycanth's lab.

The job seems beneath me, though Iycanth suggested subcontracting to a small group of adventurers. They have, however, been turned to stone. If I want to give them the "quest," I'll have to turn them back. Regardless, when I have the eyestalk, I am to find my way to the wizard's lab and exchange it for the scroll of reversal.~ */ GOTO 27
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 13
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 13
END

IF WEIGHT #2 /* Triggers after states #: 23 even though they appear after this state */
~Global("TalkedtoIycanth","GLOBAL",1)~ THEN BEGIN 17 // from:
  SAY #72364 /* ~You again! What do you want now? ~ */
  IF ~PartyHasItem("bazplo08")~ THEN REPLY #72367 /* ~I have the gauth's eyestalk. ~ */ GOTO 25
  IF ~Global("IycanthQuest","GLOBAL",1)~ THEN REPLY #72369 /* ~What did you want me to find for you again?~ */ GOTO 18
  IF ~~ THEN REPLY #72372 /* ~What is all this equipment for?~ */ GOTO 19
  IF ~~ THEN REPLY #72384 /* ~Nothing for now.~ */ GOTO 21
  IF ~Global("IycanthQuest","GLOBAL",0)~ THEN REPLY #72391 /* ~I seek a scroll of reversal. Do you know of one?~ */ GOTO 4
  IF ~~ THEN REPLY #72395 /* ~Die, twisted fiend!~ */ GOTO 23
END

IF ~~ THEN BEGIN 18 // from: 17.1 19.1
  SAY #72371 /* ~*sigh* A gauth beholder's eyestalk. He jumped into one of the pools just east of my lab. Now leave me be!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #72375 /* ~Do I have to spell it out for you? I make eyes. Floating ones. Both deadly and lovely.~ */
  IF ~~ THEN REPLY #72376 /* ~You work for Abazigal. Do you realize how evil he is?~ */ GOTO 22
  IF ~Global("IycanthQuest","GLOBAL",1)~ THEN REPLY #72377 /* ~I see. What did you want me to find for you again?~ */ GOTO 18
  IF ~~ THEN REPLY #72378 /* ~What about the eggs?~ */ GOTO 20
  IF ~~ THEN REPLY #72381 /* ~That's all for now.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.2
  SAY #72379 /* ~That is where my precious orbs are incubated. My finest batch yet is currently in incubation. Do NOT touch them.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 17.3 19.3 20.0
  SAY #72383 /* ~Good day to you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.0
  SAY #72385 /* ~Lord Abazigal is my patron. If he wants to take over the world and slaughter all of his siblings, that's no business of mine. Sure, I'm developing a super army of deadly orbs for him, but it's really not my place to judge the morality of it all. I am merely a student of arcane lore.~ */
  IF ~~ THEN REPLY #72386 /* ~That still doesn't excuse you from being held accountable for your actions.~ */ GOTO 24
  IF ~~ THEN REPLY #72387 /* ~Your excuses mean nothing to me. I will kill you and Abazigal!~ */ GOTO 23
END

IF WEIGHT #0 ~Global("AttackedIycanth","AR6003",1)
~ THEN BEGIN 23 // from: 17.5 22.1
  SAY #72388 /* ~So you want to play! Let us, then, "get it on"!~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPFLESHS",Myself)
CreateCreatureObject("EYESNT01",Myself,0,0,0)
CreateCreatureObject("EYEGOR01",Myself,0,0,0)
CreateCreatureObject("EYEBHL01",Myself,0,0,0)
CreateCreatureObject("EYEDED01",Myself,0,0,0)
CreateCreatureObject("EYEEGL01",Myself,0,0,0)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.0
  SAY #72389 /* ~Actually, I think it does that quite nicely. Now, leave me be!~ */
  IF ~~ THEN EXIT
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 23
END

IF ~~ THEN BEGIN 25 // from: 13.5 17.0
  SAY #72392 /* ~Ah, most excellent! Here then, is your scroll of reversal. Now, you must excuse me. I have a new son to raise.~ */
  IF ~~ THEN DO ~AddXP2DA("Plot21A")
SetGlobal("IycanthQuest","GLOBAL",2)
TakePartyItem("bazplo08")
GiveItem("Bazplo06",LastTalkedToBy)
EraseJournalEntry(72343)
EraseJournalEntry(73384)~ SOLVED_JOURNAL #73207 /* ~Iycanth's eyestalk

I have given the eyestalk to Iycanth and been given a scroll of reversal in return. I should be able to break the geas and enter Abazigal's Lair now.~ */ EXIT
END

IF WEIGHT #3 ~Global("IycanthQuest","GLOBAL",2)~ THEN BEGIN 26 // from:
  SAY #72393 /* ~Leave me now. I tire of your face and odor.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 27 // from: 13.4 16.0
  SAY #72565 /* ~Come to my lab when you have the eyestalk. One of the other pools should get you in.~ */
  IF ~~ THEN DO ~SetGlobal("IycanthQuest","GLOBAL",1)~ EXIT
END
