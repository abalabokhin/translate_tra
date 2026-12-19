// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHROTH.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHROTH~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 39 20 19 18 3 even though they appear after this state */
~  Global("Know_Hrothgar","GLOBAL",0)
Global("Join_Posse","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #227 /* ~What's this? New face in town, eh? Well met, stranger. The name is Hrothgar, originally of Hillsfar, but now, after years of traveling up, down, and under Faerûn, I am content to call this town my home. Who might you be?~ [HROT_01] */
  IF ~~ THEN REPLY #285 /* ~Greetings, Hrothgar. My name is <GABBER>.~ */ DO ~EndCutSceneMode()
~ GOTO 1
  IF ~~ THEN REPLY #286 /* ~Who I am is none of your concern.~ */ GOTO 22
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18714 /* ~Well then, welcome to Easthaven. Whatever your business in these parts might be, I would offer you this small piece of advice: while you're in my town, you'd do well to be on your best behavior.~ [HROT_02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 22.0
  SAY #18715 /* ~These folk are under my protection, and anyone who would seek to do harm to them in any way shall answer to me.~ [HROT_03] */
  IF ~~ THEN GOTO 23
END

IF WEIGHT #0 ~  Global("Know_Hrothgar","GLOBAL",1)
GlobalLT("Join_Posse","GLOBAL",2)
~ THEN BEGIN 3 // from:
  SAY #231 /* ~Well met, friend. And welcome to my home. Make yourselves comfortable, but try not to break anything. Many of these curiosities that you see lying about have... sentimental value.~ [HROT_04] */
  IF ~~ THEN REPLY #287 /* ~Where did you get all this stuff?~ */ GOTO 4
  IF ~~ THEN REPLY #289 /* ~Sentimental value? You don't strike me as the sentimental type.~ */ GOTO 4
  IF ~~ THEN REPLY #290 /* ~You have quite a collection here.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #232 /* ~Ah, they're all remembrances of my adventuring days, little trinkets and the like that I picked up here and there. More keepsakes than valuables really, leftovers from my days of fortune and glory.~ [HROT_05] */
  IF ~~ THEN REPLY #291 /* ~Adventuring days? So you are retired then?~ */ GOTO 5
  IF ~~ THEN REPLY #292 /* ~Fortune and glory, eh? Looks to me like you've had more than your share of glory, if not fortune.~ */ GOTO 7
  IF ~~ THEN REPLY #294 /* ~Impressive. I sincerely hope I have as much luck in my quest for fortune and glory.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #18722 /* ~Semi-retired, actually. This region is still untamed and fraught with many dangers. I've had plenty of opportunities in the last few years to take up my sword and shield and do battle with those who threaten the safety of Easthaven and its neighbors.~ [HROT_06] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #18723 /* ~In fact, I'm planning such an expedition right now. That is what I wanted to speak to you about.~ [HROT_07] */
  IF ~~ THEN REPLY #295 /* ~What sort of expedition?~ */ GOTO 10
  IF ~~ THEN REPLY #297 /* ~An expedition to where?~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #18725 /* ~Oh, I've seen my share of fortune as well, rest assured. I've beheld more treasure than most kings, I'd wager.~ [HROT_08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #18726 /* ~But it wasn't for coins that I fought and bled all those years. It was for something grander, more powerful than mere riches. Adventuring is something that is in your blood, not in your purse.~ [HROT_09] */
  IF ~~ THEN REPLY #299 /* ~Well said. I too heed a similar call to adventure.~ */ GOTO 9
  IF ~~ THEN REPLY #300 /* ~You're daft, I say. Why risk your neck when there is no coin to be made?~ */ GOTO 9
  IF ~~ THEN REPLY #302 /* ~Hmm... interesting. I'm not sure I agree with you, though.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 4.2 8.0 8.1 8.2
  SAY #239 /* ~Indeed? Well then, this might interest you. I'm putting together an expedition of sorts, one which would surely provide opportunities for both fortune *and* glory. This is the business I wished to speak to you about.~ [HROT_10] */
  IF ~~ THEN REPLY #305 /* ~Really? Tell me more about this expedition.~ */ GOTO 10
  IF ~~ THEN REPLY #307 /* ~Sorry, not interested. Farewell.~ */ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 6.0 6.1 9.0 14.0 14.1
  SAY #18732 /* ~We've received word from Kuldahar, our neighbors to the south, that evil forces are stirring nearby in the Spine of the World Mountains.~ [HROT_11] */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #18733 /* ~I am organizing and leading a party from Easthaven south to Kuldahar Valley to investigate. You look to be capable enough; perhaps you'd like to join us. What say you?~ [HROT_12] */
  IF ~~ THEN REPLY #309 /* ~What sort of "evil forces" are we talking about?~ */ GOTO 12
  IF ~  NumInPartyGT(1)
~ THEN REPLY #311 /* ~Sounds exciting. Count us in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyLT(2)
~ THEN REPLY #313 /* ~Sounds exciting. Count me in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyGT(1)
~ THEN REPLY #319 /* ~If there's treasure to be had, we're in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyLT(2)
~ THEN REPLY #321 /* ~If there's treasure to be had, I'm in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~~ THEN REPLY #322 /* ~Sounds too dangerous. Maybe next time. Farewell.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #18739 /* ~I don't really know. The messenger wasn't too specific. I suppose if you want more details you could ask old Everard over at the temple, but time's a-wasting.~ [HROT_13] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #18740 /* ~We need to get this expedition moving before the snows seal off the pass to Kuldahar. So what's it going to be? Are you in or out?~ [HROT_14] */
  IF ~  NumInPartyGT(1)
~ THEN REPLY #311 /* ~Sounds exciting. Count us in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyLT(2)
~ THEN REPLY #313 /* ~Sounds exciting. Count me in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyGT(1)
~ THEN REPLY #319 /* ~If there's treasure to be had, we're in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyLT(2)
~ THEN REPLY #321 /* ~If there's treasure to be had, I'm in.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~~ THEN REPLY #322 /* ~Sounds too dangerous. Maybe next time. Farewell.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 9.1
  SAY #243 /* ~Hold a moment—just, just hear me out. Now I've already managed to rally together a few swords for this expedition, but I fear our numbers may not be great enough for the task at hand. I figure that you might tip the balance in our favor.~ [HROT_15] */
  IF ~~ THEN REPLY #329 /* ~What kind of expedition is this to be?~ */ GOTO 10
  IF ~~ THEN REPLY #330 /* ~Where exactly is this expedition headed?~ */ GOTO 10
  IF ~~ THEN REPLY #331 /* ~Sorry, still not interested. Farewell.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 11.5 13.4 14.2
  SAY #244 /* ~Well, as you wish. Can't say I'm not disappointed, though. I took you for the adventuring type. Oh well, I suppose you'll make great fishermen, seeing as how that's the only *safe* occupation around these parts.~ [HROT_16] */
  IF ~  NumInPartyLT(2)
~ THEN REPLY #332 /* ~All right, all right. I'll join your expedition.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~  NumInPartyGT(1)
~ THEN REPLY #333 /* ~All right, all right. We'll join your expedition.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 16
  IF ~~ THEN REPLY #334 /* ~Then fishing it is. Farewell.~ */ DO ~SetGlobal("Join_Posse","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.1 11.2 11.3 11.4 13.0 13.1 13.2 13.3 15.0 15.1 18.0 18.1
  SAY #18751 /* ~Excellent! Glad to have you onboard. I plan to assemble the rest of the expedition and set out for Kuldahar within a few days.~ [HROT_17] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #18752 /* ~With storms brewing in the mountains, I'd rather we depart sooner, but there are matters that require my attention here about town.~ [HROT_18] */
  IF ~  NumInPartyLT(2)
~ THEN REPLY #335 /* ~What sort of matters? Perhaps I could help?~ */ GOTO 28
  IF ~  NumInPartyGT(1)
~ THEN REPLY #336 /* ~What sort of matters? Perhaps we could help?~ */ GOTO 28
  IF ~  NumInPartyLT(2)
~ THEN REPLY #337 /* ~Very well. I shall return in a few days.~ */ GOTO 28
  IF ~  NumInPartyGT(1)
~ THEN REPLY #338 /* ~Very well. We shall return in a few days.~ */ GOTO 28
END

IF WEIGHT #1 ~  Global("Join_Posse","GLOBAL",2)
~ THEN BEGIN 18 // from:
  SAY #248 /* ~Back again I see. Have you reconsidered my offer to join the expedition?~ [HROT_19] */
  IF ~  NumInPartyLT(2)
~ THEN REPLY #332 /* ~All right, all right. I'll join your expedition.~ */ GOTO 16
  IF ~  NumInPartyGT(1)
~ THEN REPLY #333 /* ~All right, all right. We'll join your expedition.~ */ GOTO 16
  IF ~~ THEN REPLY #341 /* ~No, just stopping by to say hello. Farewell.~ */ EXIT
END

IF WEIGHT #2 ~  Global("Join_Posse","GLOBAL",3)
Global("Supply_Quest","GLOBAL",1)
~ THEN BEGIN 19 // from:
  SAY #249 /* ~Ho there, friend. Everything is nearly in order. We shall be departing for Kuldahar soon. I suggest you get that supply list over to Pomab before he starts whining. Testy little fellow, that one.~ [HROT_20] */
  IF ~~ THEN REPLY #342 /* ~I will. Farewell.~ */ EXIT
END

IF WEIGHT #3 ~  Global("Join_Posse","GLOBAL",3)
Global("Supply_Quest","GLOBAL",2)
~ THEN BEGIN 20 // from:
  SAY #251 /* ~There you are! All is set. The others are assembling as we speak. Are you ready to leave as well?~ [HROT_21] */
  IF ~  NumInPartyGT(1)
~ THEN REPLY #343 /* ~Yes, we are ready. Let us be off.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("EHHrothM")
~ EXIT
  IF ~  NumInPartyLT(2)
~ THEN REPLY #344 /* ~Yes, I am ready. Let us be off.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("EHHrothM")
~ EXIT
  IF ~  NumInPartyGT(1)
~ THEN REPLY #345 /* ~No, we still have some preparations to make. We'll be back shortly.~ */ GOTO 21
  IF ~  NumInPartyLT(2)
~ THEN REPLY #346 /* ~No, I still have some preparations to make. I'll be back shortly.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.2 20.3 39.0
  SAY #252 /* ~Make haste! I spotted heavy clouds hanging over the mountains this morning. I suspect snow will fall in the passes earlier than normal this season.~ [HROT_22] */
  IF ~~ THEN REPLY #347 /* ~Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 0.1
  SAY #18765 /* ~A spirited one, eh? I like that. Well, whatever your business in these parts might be, I would offer you this small piece of advice: while you're in my town, you'd do well to be on your best behavior.~ [HROT_23] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 23 // from: 2.0
  SAY #18766 /* ~That said, I'll let you get back to your cups. I'm sure you've had a long journey, and you'll find there's no better way to shake off the cold of the road than by downing a few mugs of Grisella's best.~ [HROT_24] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #18767 /* ~And if you're in need of lodging, I would recommend talking to Quimby over at the Snowdrift Inn, over on the east side of town.~ [HROT_25] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #18768 /* ~Equipment and supplies can be purchased next door at Pomab's Emporium. Pomab's prices are a bit high—even for a Calishite, but you'd be better off well-equipped and short of coin than the other way around. Ill-prepared travelers don't last long in these parts.~ [HROT_26] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #18769 /* ~Once you've had a chance to rest up and get your bearings, come by and see me at my house. It's just a couple doors west of here. There's some business I would discuss with you. Farewell.~ [HROT_27] */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Know_Hrothgar","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("EHHrothC")
AddJournalEntry(20671,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #257 /* ~Please. Stay here and relax awhile. I wish I could join you, but there are things that require my attention presently. Come by my house later and we shall talk. Farewell.~ [HROT_28] */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 17.0 17.1 17.2 17.3
  SAY #18771 /* ~Actually, now that I think about it, maybe you *can* help. Pomab, the local shopkeeper, has recently expressed concern over the rapidly thinning stock of his store.~ [HROT_29] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #18772 /* ~He's been complaining that the regular caravan from Caer-Dineval is long overdue, and that if they don't arrive soon, he's sure to be out of business.~ [HROT_30] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #18773 /* ~Now normally, I take Pomab's whining with a grain of salt, but with heavy snows on the way, it would be best to make sure that caravan makes it through.~ [HROT_31] */
  IF ~~ THEN REPLY #18616 /* ~So what is it you want me to do?~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #18774 /* ~I want you to find that caravan. Leave town by way of the south bridge and scout the hills west of Lac Dinneshere—between Easthaven and Caer-Dineval. Caravans always stick close to the shoreline this time of year.~ [HROT_32] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #18775 /* ~Once you find it, see the caravan safely to Easthaven. In the meantime, I'll assemble the rest of the expedition and make the final plans for our journey.~ [HROT_33] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #18776 /* ~Return here as quickly as you can, we must make for Kuldahar Pass while the weather is favorable. Good luck. Safe journey.~ [HROT_34] */
  IF ~  Global("Caravan_Quest","GLOBAL",0)
~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Caravan_Quest","GLOBAL",1)
SetGlobal("Join_Posse","GLOBAL",3)
AddJournalEntry(2331,QUEST)
~ EXIT
  IF ~  Global("Caravan_Quest","GLOBAL",2)
~ THEN REPLY #3306 /* ~I already came across this caravan just outside of town. It looked as if it had been attacked some time ago. There were no survivors and no sign of the supplies.~ */ DO ~AddJournalEntry(34231,QUEST_DONE)
EraseJournalEntry(2331)
~ GOTO 34
  IF ~  Global("Caravan_Quest","GLOBAL",3)
~ THEN REPLY #3307 /* ~I already came across this caravan just outside of town. It looked as if it had been attacked some time ago by orcs. I tracked the orcs to a nearby cave and paid them back for their butchery. The caravan's supplies are safe within the cave.~ */ DO ~AddJournalEntry(22928,QUEST_DONE)
EraseJournalEntry(2331)
~ GOTO 35
END

IF ~~ THEN BEGIN 34 // from: 33.1 39.1
  SAY #277 /* ~This is grave news indeed. My only hope is that the town has enough supplies to last us through the winter. In any case, at least we now know for certain what happened to the caravan. Now I can concentrate getting everything in order for our expedition to Kuldahar.~ [HROT_35] */
  IF ~~ THEN REPLY #3308 /* ~Great. When do we leave?~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,18529)
SetGlobal("Caravan_Quest","GLOBAL",4)
SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 33.2 39.2
  SAY #18780 /* ~Hmm... strange. It is not usual for orcs to be so brazen as to attack caravans so close to town. I wonder if it is the anticipation of the coming winter that is driving their actions, or if it is something more.~ [HROT_36] */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #18781 /* ~In any case, at least we can still retrieve the supplies, thanks to you. You've proven yourself to be quite capable... I'm glad you've decided to come along with us to Kuldahar.~ [HROT_37] */
  IF ~~ THEN REPLY #3309 /* ~Thank you. When do we leave?~ */ DO ~AddXP2DA("Level_1_Hard")
DisplayStringNoNameDlg(Myself,18528)
SetGlobal("Caravan_Quest","GLOBAL",4)
SetGlobal("Join_Posse","GLOBAL",3)
~ GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 34.0 36.0
  SAY #18782 /* ~We still have preparations to make before we can depart for Kuldahar. Take this list of supplies to Pomab's Emporium across town.~ [HROT_38] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #18783 /* ~While you're there you might outfit yourselves with whatever gear you think you may need. Return here when you are packed and ready to go.~ [HROT_39] */
  IF ~~ THEN REPLY #3310 /* ~Very well. I shall return shortly.~ */ DO ~SetGlobal("Supply_Quest","GLOBAL",1)
GiveItemCreate("List",LastTalkedToBy,1,0,0)
AddJournalEntry(352,QUEST)
SetQuestDone(20671)
SetQuestDone(34113)
~ EXIT
END

IF WEIGHT #4 ~  Global("Join_Posse","GLOBAL",3)
GlobalLT("Caravan_Quest","GLOBAL",4)
~ THEN BEGIN 39 // from:
  SAY #282 /* ~Ah, good... you've returned. What news of the caravan from Caer-Dineval?~ [HROT_40] */
  IF ~  Global("Caravan_Quest","GLOBAL",1)
~ THEN REPLY #3311 /* ~No news, I'm afraid. I haven't gone looking for it yet.~ */ GOTO 21
  IF ~  Global("Caravan_Quest","GLOBAL",2)
~ THEN REPLY #3312 /* ~I came across the caravan just outside of town. It looked as if it had been attacked some time ago. There were no survivors and no sign of the supplies.~ */ DO ~AddJournalEntry(351,QUEST_DONE)
EraseJournalEntry(2331)
~ GOTO 34
  IF ~  Global("Caravan_Quest","GLOBAL",3)
~ THEN REPLY #3313 /* ~I came across the caravan just outside of town. It looked as if it had been attacked some time ago by orcs. I tracked the orcs to a nearby cave and paid them back for their butchery. The caravan's supplies are safe within the cave.~ */ DO ~AddJournalEntry(349,QUEST_DONE)
EraseJournalEntry(2331)
~ GOTO 35
END
