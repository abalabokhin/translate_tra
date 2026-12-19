// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPOMAB.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPOMAB~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #559 /* ~What is this? More barbarians come to my shop? No doubt with nothing to barter with but more wolf pelts and polished stones. Very well... let us get this over with. What do you want?~ */
  IF ~~ THEN REPLY #577 /* ~Barbarians? I think you're mistaken, friend.~ */ GOTO 1
  IF ~~ THEN REPLY #578 /* ~I'd watch where you wag that tongue of yours, shopkeeper. All this snow hasn't put me in the best of moods.~ */ GOTO 2
  IF ~~ THEN REPLY #579 /* ~Right. I'd like to see what you have for sale.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #560 /* ~Am I now? I do not think so. All of you northerners are the same to me. Smelly and barbaric.~ */
  IF ~~ THEN REPLY #580 /* ~Keep pushing it... I'll show you just how barbaric I can be.~ */ GOTO 2
  IF ~~ THEN REPLY #581 /* ~Northerners? I take it you are not from around here.~ */ GOTO 3
  IF ~~ THEN REPLY #582 /* ~Right. I'd like to see what you have for sale.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 4.0 4.1 4.2 11.0 11.2 12.0 12.1 12.2 15.0 15.1
  SAY #561 /* ~How dare you speak to me in such a manner! Do you know who I am?~ */
  IF ~~ THEN REPLY #583 /* ~No, but I'm sure you're going to tell me.~ */ GOTO 3
  IF ~~ THEN REPLY #584 /* ~Yes, you are a pompous, little man who runs a little shop in a little town at the arse end of Faerûn.~ */ GOTO 3
  IF ~~ THEN REPLY #585 /* ~I don't care who you are... I just want to buy something!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0 2.1 2.2
  SAY #562 /* ~Hmph! I am Pomab Ak'azmhir, Royal Diplomatic Envoy of Calimshan and Appointed Overseer of the Northern Caravan Routes!~ */
  IF ~  CheckStatGT(LastTalkedToBy,14,CHR)
~ THEN REPLY #586 /* ~Forgive me, your lordship. I had no idea.~ */ DO ~SetGlobal("Know_Pomab","GLOBAL",1)
~ GOTO 8
  IF ~  CheckStatLT(LastTalkedToBy,15,CHR)
~ THEN REPLY #587 /* ~Forgive me, your lordship. I had no idea.~ */ DO ~SetGlobal("Know_Pomab","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #588 /* ~Sure... and I'm the King of Mithral Hall. Ha!~ */ DO ~SetGlobal("Know_Pomab","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #589 /* ~Oh, I see. Your appearance as a lowly shopkeeper is just a clever disguise... to throw off any would-be assassins. Am I right?~ */ DO ~SetGlobal("Know_Pomab","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.2
  SAY #563 /* ~And I would like to see some coin before I go to the trouble of showing you my wares. I have no patience for those who are "just browsing."~ */
  IF ~~ THEN REPLY #590 /* ~There's no need to be rude. I assure you, I intend to buy. Now, may I see your wares?~ */ GOTO 2
  IF ~~ THEN REPLY #591 /* ~Look you toad, I have gold and I need supplies. Are you going to sell to me or not?~ */ GOTO 2
  IF ~~ THEN REPLY #592 /* ~Maybe it would be easier if I cut your greedy little heart out and just take what I want. What do you think about that?~ */ DO ~IncrementGlobal("Evil_Pomab_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 3.1 3.2 3.3
  SAY #565 /* ~Your poor attempt at sarcasm is an obvious sign of your lowly birth. I'll have you know that I am third cousin to the Pasha himself! Not to mention a royal courtier in good standing.~ */
  IF ~~ THEN REPLY #593 /* ~If you are in such good standing in Calimshan, then what in the Nine Hells are you doing all the way up here in Icewind Dale?~ */ GOTO 6
  IF ~~ THEN REPLY #594 /* ~I'm thinking maybe your brain has been addled by all this cold weather. Cabin fever, perhaps?~ */ GOTO 7
  IF ~~ THEN REPLY #598 /* ~My apologies. I did not mean to offend.~ */ GOTO 8
  IF ~~ THEN REPLY #599 /* ~Whatever. Can I just buy something, please?~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #566 /* ~The Pasha... uh... asked me to accept this post of Overseer of the Northern Caravan Routes, as a personal favor.~ */
  IF ~~ THEN REPLY #600 /* ~I see. Likely this "post" is naught but a convenient excuse for the Pasha to get rid of a royal pain in his arse.~ */ GOTO 7
  IF ~~ THEN REPLY #601 /* ~Oh, you mean you were banished?~ */ GOTO 7
  IF ~~ THEN REPLY #602 /* ~Interesting. Tell me "Overseer," did you ever hear of such a post before the Pasha offered it to you?~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0 6.1
  SAY #567 /* ~I would not expect someone of *your* station to understand such matters. Now, if you do not mind... buy something or leave!~ */
  IF ~~ THEN REPLY #603 /* ~Fine. What do you have for sale?~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #604 /* ~As you wish. Farewell, your Royalness.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0 5.2
  SAY #568 /* ~Yes, well... where I am from, one would normally be beaten for such insolence. Be thankful that I am a merciful man. Now, what can I do for you?~ */
  IF ~~ THEN REPLY #605 /* ~Other than die a horrible, painfully slow death... you can do nothing for me. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #606 /* ~I'd like to see what you have for sale.~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #569 /* ~Well... I... er... I grow tired of your ridiculous questions! I have many obligations to tend to, so I suggest you quit wasting my time. Either buy something or get out!~ */
  IF ~~ THEN REPLY #608 /* ~Fine. What do you have for sale?~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #609 /* ~As you wish. Farewell, Your Royalness.~ */ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("Supply_Quest","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #570 /* ~What is this? More barbarians come to my shop? No doubt with nothing to barter with but more wolf pelts and polished stones. Very well... let us get this over with. What do you want?~ */
  IF ~  PartyHasItem("List")
~ THEN REPLY #610 /* ~Actually, Hrothgar sent me. I am to deliver this supply list and outfit myself for the expedition to Kuldahar.~ */ DO ~TakePartyItem("List")
SetGlobal("Supply_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14979)
~ GOTO 11
  IF ~  !PartyHasItem("List")
~ THEN REPLY #611 /* ~Actually, Hrothgar sent me. I was supposed to deliver a supply list and outfit myself for the expedition to Kuldahar, but I seem to have misplaced the list.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #571 /* ~Very well give it here. I do not remember signing you up for the expedition, though. As the official financier of the expedition, the decision of who goes and who stays will be up to me, not that oaf Hrothgar. Do you understand?~ */
  IF ~~ THEN REPLY #612 /* ~I hate to break this to you, but Hrothgar is leading the expedition. You are just a shopkeeper... and a rude one at that.~ */ GOTO 2
  IF ~~ THEN REPLY #613 /* ~I see. As the "official financier" of the expedition, will you be coming along with us to Kuldahar?~ */ GOTO 15
  IF ~~ THEN REPLY #614 /* ~Whatever, little man. Just show me what you have for sale.~ */ GOTO 2
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #572 /* ~You lost the supply list? Well, I suggest you go and find it. I cannot afford to have such incompetents on my expedition. As the official leader and chief financier of the expedition, the decision of who goes and who stays will be up to me, not that oaf Hrothgar. Do you understand?~ */
  IF ~~ THEN REPLY #615 /* ~I thought Hrothgar was leading the expedition. You're just a shopkeeper... and a rude one at that.~ */ GOTO 2
  IF ~~ THEN REPLY #616 /* ~*You're* leading the expedition? Great. We're all gonna die.~ */ GOTO 2
  IF ~~ THEN REPLY #617 /* ~Whatever, little man. Just show me what you have for sale.~ */ GOTO 2
END

IF WEIGHT #2 ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 13 // from:
  SAY #573 /* ~You again. Why must you continuously pester me? I have much to do and little time to trifle with the likes of you.~ */
  IF ~  Global("Supply_Quest","GLOBAL",1)
PartyHasItem("List")
~ THEN REPLY #618 /* ~I have come to deliver the supply list from Hrothgar.~ */ DO ~TakePartyItem("List")
SetGlobal("Supply_Quest","GLOBAL",2)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14979)
~ GOTO 14
  IF ~~ THEN REPLY #619 /* ~I would like to buy something.~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #620 /* ~Sorry to disturb you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #576 /* ~Very well, give it here. Now, be on your way. The expedition will be departing shortly. It would be a shame if they left without you.~ */
  IF ~~ THEN REPLY #621 /* ~One moment. I would like to buy something.~ */ DO ~StartStore("EHPomab",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #622 /* ~Whatever, Pomab. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.1
  SAY #14472 /* ~Of course not. Someone has to stay behind to run this town. Without my leadership, the people of this town would not last through the winter.~ */
  IF ~~ THEN REPLY #14473 /* ~Leadership? It looks like you can barely run your own shop, let alone the whole town.~ */ GOTO 2
  IF ~~ THEN REPLY #614 /* ~Whatever, little man. Just show me what you have for sale.~ */ GOTO 2
  IF ~~ THEN REPLY #14475 /* ~Right. Farewell, Pomab.~ */ EXIT
END
