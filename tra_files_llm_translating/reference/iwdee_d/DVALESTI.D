// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DVALESTI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DVALESTI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8568 /* ~Peace be with you. I have not seen adventurers in quite some time. I am called Valestis. Welcome to the arboretum.~ */
  IF ~~ THEN REPLY #8569 /* ~Peace be with you as well, Valestis. Friendly welcomes are few and far between in the Hand. What are you doing here?~ */ GOTO 1
  IF ~~ THEN REPLY #8570 /* ~Well met, Valestis. I mean no disrespect, but this doesn't seem to be much of an arboretum.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 8.0
  SAY #8571 /* ~I stand here and watch, hoping for the day that the plants will grow back. During the years of peace at the Hand, I cared for the arboretum. It was a place of indescribable beauty. Now it lies in ruin, but I am patient. The day will come when life will grow here again.~ */
  IF ~~ THEN REPLY #8572 /* ~How did it end up in such ruin?~ */ GOTO 3
  IF ~~ THEN REPLY #8573 /* ~Valestis, I must depart. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8574 /* ~I take no offense to your words, friend. You speak the truth. The arboretum lies in ruins, the plants have long since died—all the beauty here is gone. Still, I wait patiently for the day when the cycle of nature begins again and life returns here, even if it takes centuries.~ */
  IF ~~ THEN REPLY #8575 /* ~What came to pass that caused the destruction?~ */ GOTO 3
  IF ~~ THEN REPLY #8576 /* ~I will leave you to your watch, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #8577 /* ~The serene peace we had known for many years was ultimately shattered by war. When the dark horde came, we found ourselves upon the losing side.~ */
  IF ~~ THEN REPLY #8578 /* ~What happened next?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #8579 /* ~While I appreciate what we fought for and the sacrifices that were made, I am not a man of war. During the last days of the fall, I remained here and watched over the arboretum, the last chamber in the Seldarine's Hand that contained any sort of peace.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8580 /* ~It was at this time that the Seldarine's Hand was blanketed with the spell that doomed us all. As my life was drained from me, so was all the beauty within the arboretum. I watched in horror as every plant and creature died before my eyes.~ */
  IF ~~ THEN DO ~SetGlobal("ArboretumStoryRead","GLOBAL",1)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #8581 /* ~So here is where I stand and watch. Waiting for the day when life will begin anew within these halls.~ */
  IF ~~ THEN REPLY #8582 /* ~That is a sad tale, Valestis. Is there any way we could help you?~ */ DO ~SetGlobal("ArborQuestGiveN","GLOBAL",1)
AddJournalEntry(34235,QUEST)
~ GOTO 7
  IF ~~ THEN REPLY #8576 /* ~I will leave you to your watch, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0 8.1
  SAY #8584 /* ~Perhaps you can. If in your travels you were to acquire seeds that can flourish in the harshest of places, or perhaps come across a sample of pure water, or even any small animals seeking a new home, I would be able to return some beauty to this place. Such things no longer exist here in the Hand and can only be found in the rarest of places in the North.~ */
  IF ~  PartyHasItem("SEEDS")
Global("Arbor_Seeds","GLOBAL",0)
~ THEN REPLY #8589 /* ~I found some seeds that you might be able to use.~ */ DO ~TakePartyItem("SEEDS")
SetGlobal("Arbor_Seeds","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 9
  IF ~  PartyHasItem("Water")
Global("Arbor_Water","GLOBAL",0)
~ THEN REPLY #8590 /* ~This water might be pure enough for your needs.~ */ DO ~TakePartyItem("Water")
SetGlobal("Arbor_Water","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 10
  IF ~  PartyHasItem("BIRDS")
Global("Arbor_Birds","GLOBAL",0)
~ THEN REPLY #8591 /* ~Perhaps you can give these birds a new home.~ */ DO ~TakePartyItem("BIRDS")
SetGlobal("Arbor_Birds","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 11
  IF ~  PartyHasItem("Squirel")
Global("Arbor_Squirrels","GLOBAL",0)
~ THEN REPLY #8592 /* ~These squirrels look like they need a bigger place to live in.~ */ DO ~TakePartyItem("Squirel")
SetGlobal("Arbor_Squirrels","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 12
  IF ~~ THEN REPLY #8614 /* ~I will see what I can find. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 8 // from:
  SAY #8586 /* ~Peace be with you. I see you have returned.~ */
  IF ~~ THEN REPLY #8587 /* ~What are you doing here?~ */ GOTO 1
  IF ~  Global("ArboretumStoryRead","GLOBAL",1)
~ THEN REPLY #8588 /* ~Can we help you restore the arboretum to its former glory?~ */ GOTO 7
  IF ~  Global("ArborQuestGiveN","GLOBAL",1)
PartyHasItem("SEEDS")
Global("Arbor_Seeds","GLOBAL",0)
~ THEN REPLY #8589 /* ~I found some seeds that you might be able to use.~ */ DO ~TakePartyItem("SEEDS")
SetGlobal("Arbor_Seeds","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 9
  IF ~  Global("ArborQuestGiveN","GLOBAL",1)
PartyHasItem("Water")
Global("Arbor_Water","GLOBAL",0)
~ THEN REPLY #8590 /* ~This water might be pure enough for your needs.~ */ DO ~TakePartyItem("Water")
SetGlobal("Arbor_Water","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 10
  IF ~  Global("ArborQuestGiveN","GLOBAL",1)
PartyHasItem("BIRDS")
Global("Arbor_Birds","GLOBAL",0)
~ THEN REPLY #8591 /* ~Perhaps you can give these birds a new home.~ */ DO ~TakePartyItem("BIRDS")
SetGlobal("Arbor_Birds","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 11
  IF ~  Global("ArborQuestGiveN","GLOBAL",1)
PartyHasItem("Squirel")
Global("Arbor_Squirrels","GLOBAL",0)
~ THEN REPLY #8592 /* ~These squirrels look like they need a bigger place to live in.~ */ DO ~TakePartyItem("Squirel")
SetGlobal("Arbor_Squirrels","GLOBAL",1)
IncrementGlobal("Arbor_Total","GLOBAL",1)
~ GOTO 12
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0 8.2
  SAY #8595 /* ~You have found some seeds! With these, I can return some beauty to this place. I had almost given up on ever seeing life here. I thank you.~ */
  IF ~  OR(3)
Global("Arbor_Birds","GLOBAL",0)
Global("Arbor_Squirrels","GLOBAL",0)
Global("Arbor_Water","GLOBAL",0)
~ THEN REPLY #26510 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_11_Average")
DisplayStringNoNameDlg(LastTalkedToBy,8131)
~ GOTO 13
  IF ~  Global("Arbor_Birds","GLOBAL",1)
Global("Arbor_Squirrels","GLOBAL",1)
Global("Arbor_Water","GLOBAL",1)
~ THEN REPLY #26511 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_11_Average")
DisplayStringNoNameDlg(LastTalkedToBy,8131)
~ GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 7.1 8.3
  SAY #8598 /* ~This water will do nicely! With this, water will once again flow in the arboretum. Your actions have brought beauty here once again. Peace be with you.~ */
  IF ~  OR(3)
Global("Arbor_Birds","GLOBAL",0)
Global("Arbor_Squirrels","GLOBAL",0)
Global("Arbor_Seeds","GLOBAL",0)
~ THEN REPLY #26512 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_10_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8133)
~ GOTO 13
  IF ~  Global("Arbor_Birds","GLOBAL",1)
Global("Arbor_Squirrels","GLOBAL",1)
Global("Arbor_Seeds","GLOBAL",1)
~ THEN REPLY #26513 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_10_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8133)
~ GOTO 14
END

IF ~~ THEN BEGIN 11 // from: 7.2 8.4
  SAY #8601 /* ~They will like their new home nicely. Their songs shall serve to brighten the arboretum. I thank you.~ */
  IF ~  OR(3)
Global("Arbor_Seeds","GLOBAL",0)
Global("Arbor_Squirrels","GLOBAL",0)
Global("Arbor_Water","GLOBAL",0)
~ THEN REPLY #26515 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8134)
~ GOTO 13
  IF ~  Global("Arbor_Seeds","GLOBAL",1)
Global("Arbor_Squirrels","GLOBAL",1)
Global("Arbor_Water","GLOBAL",1)
~ THEN REPLY #26514 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8134)
~ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 7.3 8.5
  SAY #8607 /* ~The arboretum will serve as a pleasant home for them. Thank you. Go in peace, my friends.~ */
  IF ~  OR(3)
Global("Arbor_Birds","GLOBAL",0)
Global("Arbor_Seeds","GLOBAL",0)
Global("Arbor_Water","GLOBAL",0)
~ THEN REPLY #26516 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8137)
~ GOTO 13
  IF ~  Global("Arbor_Birds","GLOBAL",1)
Global("Arbor_Seeds","GLOBAL",1)
Global("Arbor_Water","GLOBAL",1)
~ THEN REPLY #26517 /* ~Think nothing of it.~ */ DO ~AddXP2DA("Level_9_Hard")
DisplayStringNoNameDlg(LastTalkedToBy,8137)
~ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 9.0 10.0 11.0 12.0
  SAY #26506 /* ~Oh, and if you come across any other items that could help restore the arboretum, I would be most grateful. Farewell, my friends.~ */
  IF ~~ THEN REPLY #26508 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.1 10.1 11.1 12.1
  SAY #26507 /* ~The arboretum has been returned to its former glory, my friends. I feel that my work here is done, that it is time to move on. I thank you. Farewell.~ */
  IF ~~ THEN REPLY #26509 /* ~Farewell, Valestis.~ */ DO ~DestroySelf()
SetQuestDone(34235)
~ EXIT
END
