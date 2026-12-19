// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMSI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMSI~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 10 8 even though they appear after this state */
~True()
Global("AmsiHouse","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #26543 /* ~What do you want, friend? Can you not see that I am busy here?~ */
  IF ~Global("TalkedToSethle","GLOBAL",1)~ THEN REPLY #26571 /* ~Oh, terribly sorry. I'll wait at the graveyard then. I think you visit there occasionally?~ */ GOTO 1
  IF ~Global("TalkedToSethle","GLOBAL",1)~ THEN REPLY #26572 /* ~I think you'll listen to me, and you'll do it now. Or do I have to involve the guards?~ */ GOTO 1
  IF ~Global("TalkedToSethle","GLOBAL",1)~ THEN REPLY #26573 /* ~Far be it from me to interrupt the spending of your blood money.~ */ GOTO 1
  IF ~PartyHasItem("misc5n")~ THEN REPLY #34308 /* ~Yes, very busy. And so are your clothes... very vividly red, in fact.~ */ GOTO 1
  IF ~~ THEN REPLY #34309 /* ~Sorry to bother you.~ */ GOTO 11
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #26574 /* ~What? All right then, what is it you want? What are you trying to pull here? ~ */
  IF ~Global("TalkedToSethle","GLOBAL",1)~ THEN REPLY #26584 /* ~I know what you have been up to at the graveyard. Let's talk, shall we?~ */ GOTO 2
  IF ~Global("TalkedToSethle","GLOBAL",1)~ THEN REPLY #26585 /* ~I ask you the same question. What do you know of a man named Sethle?~ */ GOTO 2
  IF ~PartyHasItem("misc5n")~ THEN REPLY #26586 /* ~I bring greetings from Tirdir. You are his man in red? Yes, the color matches.~ */ GOTO 3
  IF ~PartyHasItem("misc5n")~ THEN REPLY #26587 /* ~Buried any good friends lately? I know of your scheme. Let's have a chat.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #26577 /* ~What? What did that little weasel tell you? I knew I shouldn't trust him. I had no choice. Them or me. ~ */
  IF ~~ THEN REPLY #26600 /* ~So you have been kidnapping people and dumping them? That's monstrous!~ */ GOTO 4
  IF ~~ THEN REPLY #26601 /* ~Well, now the choice has been made for you. I'm going to stop this.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.2 1.3
  SAY #26595 /* ~Tirdir? But he's... It was that little weasel Sethle, wasn't it? He told you. I knew I shouldn't trust him! I had no choice though! Them or me!~ */
  IF ~~ THEN REPLY #26602 /* ~So you have been kidnapping people and dumping them? That's monstrous!~ */ GOTO 4
  IF ~~ THEN REPLY #26603 /* ~Well, now the choice has been made for you. I'm going to stop this.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.0
  SAY #26599 /* ~It pays the bills. If you want in, I'll cut you a slice. I'm sure we can work something out.~ */
  IF ~~ THEN REPLY #26605 /* ~No, I don't think that's an option. Your plot is uncovered. Only a fool would join.~ */ GOTO 7
  IF ~~ THEN REPLY #26606 /* ~I am quite sure we can't. I'm going to put an end to this right here!~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #26610 /* ~Now, let's not be hasty. There's gold to be made here. More than enough for another partner.~ */
  IF ~~ THEN REPLY #26612 /* ~No, I don't think that's an option. Your plot is uncovered. Only a fool would join.~ */ GOTO 7
  IF ~~ THEN REPLY #26613 /* ~Not enough to make this palatable. No, I'm going to put a stop to this!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.1 3.1 4.1 5.1
  SAY #26607 /* ~You? You would kill me quick. My partners, they are the ones to fear. You've ruined me, but you'll not get me here! Open the door, boys! I gotta get in!~ */
  IF ~~ THEN DO ~SetGlobal("AmsiHouse","GLOBAL",1)
~ UNSOLVED_JOURNAL #34311 /* ~Find the kidnappers who buried Tirdir

I found the man in red responsible for Tirdir, but he seems to fear his partners more than any punishment at my hands. He fled into a house, and no doubt that is where his fellow conspirators will be.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0 5.0
  SAY #26614 /* ~And only a fool would cross my partners. Damn, they are going to kill me! You don't know what you've done to me! Open the door, boys! I gotta get in!~ */
  IF ~~ THEN DO ~SetGlobal("AmsiHouse","GLOBAL",1)
~ UNSOLVED_JOURNAL #34311 /* ~Find the kidnappers who buried Tirdir

I found the man in red responsible for Tirdir, but he seems to fear his partners more than any punishment at my hands. He fled into a house, and no doubt that is where his fellow conspirators will be.~ */ EXIT
END

IF WEIGHT #0 ~Global("AmsiHouse","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #26622 /* ~I'm sorry! I don't know how <PRO_HESHE> found out!~ */
  IF ~~ THEN DO ~SetGlobal("AmsiHouse","GLOBAL",4)
~ EXTERN ~CAMITIS~ 0
END

IF ~~ THEN BEGIN 9 // from:
  SAY #26625 /* ~I... I couldn't! I can't... I can't stand the blood!~ */
  IF ~~ THEN EXTERN ~CAMITIS~ 1
END

IF WEIGHT #1 ~Global("Attacked","LOCALS",1)~ THEN BEGIN 10 // from:
  SAY #26759 /* ~What the blazes...?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.4
  SAY #34310 /* ~Yes, well, think twice about it next time! Hmph!~ */
  IF ~~ THEN EXIT
END
