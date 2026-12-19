// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6HARP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6HARP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("TalkedToMalchor","GLOBAL",0)
Global("DrizztFightBodhi","GLOBAL",1)~ THEN BEGIN 0 // from:
  SAY #53496 /* ~Greetings, <CHARNAME>. Drizzt and his friends remain in the crypts, I take it? He sent word they were to take on a great battle... it seems I have arrived late.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMalchor","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #53497 /* ~Good of you to fight such an evil, powerful creature. If Drizzt and the others have fallen, I suppose it will be up to me to revive them and collect their gear.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #53498 /* ~Ah! I forget myself! I am Malchor Harpell... an associate of Drizzt's. How rude of me to forget such a thing as simple courtesy.~ */
  IF ~OR(8)
PartyHasItem("sw1h15")
PartyHasItem("sw1h16")
PartyHasItem("chan06")
PartyHasItem("bruenaxe")
PartyHasItem("bruenpla")
PartyHasItem("cattibow")
PartyHasItem("regisamu")
PartyHasItem("aegis2")
~ THEN GOTO 3
  IF ~!PartyHasItem("sw1h15")
!PartyHasItem("sw1h16")
!PartyHasItem("chan06")
!PartyHasItem("bruenaxe")
!PartyHasItem("bruenpla")
!PartyHasItem("cattibow")
!PartyHasItem("regisamu")
!PartyHasItem("aegis2")
~ THEN GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #53499 /* ~Speaking of courtesy, I see you have collected some of the party's gear for them. Now that I am here to revive them, I will take their items for safekeeping.~ */
  IF ~~ THEN REPLY #53500 /* ~Of course. Take them.~ */ DO ~TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
~ GOTO 4
  IF ~~ THEN REPLY #53501 /* ~Hold on, now... how do I know you aren't here to steal this stuff?~ */ GOTO 5
  IF ~~ THEN REPLY #53502 /* ~Forget it. I'm keeping everything I took.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.0 5.0
  SAY #53503 /* ~Thank you. Now I shall go below and see what I can do. Good day to you, my good <PRO_LADYLORD>, and pleasant journeys.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #53504 /* ~And how do I know that is not what you intended, hm? You will simply have to take my word for it, my <PRO_LADYLORD>.~ */
  IF ~~ THEN REPLY #53505 /* ~Very well, then. Take the items.~ */ DO ~TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
~ GOTO 4
  IF ~~ THEN REPLY #53506 /* ~Forget it. I'm not giving these to anyone.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.2 5.1
  SAY #53507 /* ~*sigh* Well, if you *must* be this way. I have no time for such nonsense at the moment.~ */
  IF ~~ THEN DO ~//ForceSpell(Myself,WIZARD_TIME_STOP)
TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.1
  SAY #53508 /* ~Now... I shall go below and see what has happened to the drow and the others. Perhaps some made it out alive? We shall have to see.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 12 even though they appear after this state */
~Global("TalkedToMalchor","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #53510 /* ~Ah! Greetings again, <CHARNAME>. I see you have some of the items from Drizzt and his party. Obviously, this was why I couldn't find them the first time!~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMalchor","GLOBAL",2)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #53511 /* ~Kindly hand them over, and I will restore them to their proper owners. If you find any more, just leave them be. I will track them soon enough.~ */
  IF ~~ THEN REPLY #53513 /* ~Very well... take them.~ */ DO ~TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
~ GOTO 10
  IF ~~ THEN REPLY #53514 /* ~Forget it! I'm keeping them!~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #53516 /* ~Thank you, my <PRO_LADYLORD>. Once again, do not disturb any other items you find. I've a dweomer that leads me to them. I *don't* want to have to track you down again.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #53517 /* ~I'm not going to put up with this much longer. If I catch you with any of their items again, you will regret it, my <PRO_LADYLORD>. Enough of this!~ */
  IF ~~ THEN DO ~//ForceSpell(Myself,WIZARD_TIME_STOP)
TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF WEIGHT #1 ~Global("TalkedToMalchor","GLOBAL",0)
Global("DrizztFightBodhi","GLOBAL",0)~ THEN BEGIN 12 // from:
  SAY #53519 /* ~Greetings! Allow me to introduce myself; I am Malchor Harpell, a friend of Drizzt. I see you have some of his belongings... you will hand them over directly.~ */
  IF ~~ THEN REPLY #53520 /* ~Forget it! I took them and I'm keeping them!~ */ DO ~SetGlobal("TalkedToMalchor","GLOBAL",1)
~ GOTO 13
  IF ~~ THEN REPLY #53523 /* ~Very well... take them.~ */ DO ~SetGlobal("TalkedToMalchor","GLOBAL",1)
TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
~ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #53524 /* ~Oh, bother. If you insist on the hard way, then I'll do it the hard way. If I catch you with any more of those items, however, I shall not be so patient.~ */
  IF ~~ THEN DO ~//ForceSpell(Myself,WIZARD_TIME_STOP)
TakePartyItem("sw1h15")
TakePartyItem("sw1h16")
TakePartyItem("chan06")
TakePartyItem("bruenaxe")
TakePartyItem("bruenpla")
TakePartyItem("cattibow")
TakePartyItem("regisamu")
TakePartyItem("aegis2")
ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #53527 /* ~Thank you. I won't discuss how you acquired these, but if I catch you with any more, I will be far less patient. You understand, yes? Good.~ */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF WEIGHT #3 ~Global("TalkedToMalchor","GLOBAL",2)
~ THEN BEGIN 15 // from:
  SAY #53529 /* ~All right, I've had quite enough of you. It's time to put you where you'll do no harm so I can collect what I am looking for without your interference.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMalchor","GLOBAL",3)
ReallyForceSpell(Player1,WIZARD_IMPRISONMENT)
ReallyForceSpell(Player2,WIZARD_IMPRISONMENT)
ReallyForceSpell(Player3,WIZARD_IMPRISONMENT)
ReallyForceSpell(Player4,WIZARD_IMPRISONMENT)
ReallyForceSpell(Player5,WIZARD_IMPRISONMENT)
ReallyForceSpell(Player6,WIZARD_IMPRISONMENT)
~ EXIT
END
