// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCHURIN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCHURIN~

IF ~  NumberOfTimesTalkedTo(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #725 /* ~Good day. I am Churin. How may I help you?~ */
  IF ~~ THEN REPLY #730 /* ~Well met. I am <GABBER>. What do you do here, Churin?~ */ GOTO 1
  IF ~~ THEN REPLY #731 /* ~Good day to you, Churin. Have you heard about anything interesting happening in Easthaven lately?~ */ GOTO 3
  IF ~~ THEN REPLY #732 /* ~Oh, no need to help. I was just passing by. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 4.1
  SAY #726 /* ~Me? Ah, nothing much. I manage this warehouse here for the fishmonger, Gaspar. I get paid a sum to store scrimshaw and emergency food supplies here through the harsh winters.~ */
  IF ~~ THEN REPLY #733 /* ~Well, that certainly sounds like it would be important in a place like this. What does the rest of Easthaven do?~ */ GOTO 2
  IF ~~ THEN REPLY #734 /* ~Harsh winters, eh? Sounds lovely. Anything interesting happen around town lately?~ */ GOTO 3
  IF ~~ THEN REPLY #735 /* ~An important job, certainly. I must be off now, Churin. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #727 /* ~Well, most of them fish for Knucklehead Trout in Lac Dinneshere. It's not a rich living in terms of wealth, but living up here, a man can still lead a very rich life.~ */
  IF ~~ THEN REPLY #736 /* ~I see. Have you heard anything interesting around town lately?~ */ GOTO 3
  IF ~~ THEN REPLY #737 /* ~Interesting. Thanks for the information. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.0 4.0
  SAY #728 /* ~Well, spending as much time as I do here in this stuffy ol' warehouse, I don't get to hear much gossip. If you really want to know what's going on in these parts, I suggest you buy a few rounds over at the Winter's Cradle tavern. You'll find that drinking and spinning yarns are two of Easthaven's favorite pastimes.~ */
  IF ~~ THEN REPLY #738 /* ~Interesting. Tell me, what do you do for a living, Churin?~ */ GOTO 1
  IF ~~ THEN REPLY #739 /* ~The tavern, eh? All right, I'll try my luck there. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Know_Balance","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #729 /* ~Hello again. Can I help you with something?~ */
  IF ~~ THEN REPLY #740 /* ~Have you heard any interesting news lately, Churin?~ */ GOTO 3
  IF ~~ THEN REPLY #741 /* ~What do you do for a living, Churin?~ */ GOTO 1
  IF ~~ THEN REPLY #742 /* ~No, Churin, but thanks for the offer. Farewell.~ */ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",0)
~ THEN BEGIN 5 // from:
  SAY #18302 /* ~Amazing. I didn't think anyone could put down those brutes. You should speak with Everard. He'll be wanting to form a plan to save us all.~ */
  IF ~~ THEN REPLY #18299 /* ~I shall speak with him straight away. Farewell.~ */ EXIT
END

IF ~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Freed_Everard","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #18303 /* ~Thank you for saving us. The last thing I wanted was to die in this miserable town.~ */
  IF ~~ THEN REPLY #11665 /* ~You're welcome. Farewell.~ */ EXIT
END
