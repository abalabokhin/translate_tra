// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DBEORNEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DBEORNEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 8 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23579 /* ~Hail, saviors! Truly, you are heroes, for you have stopped us from making a grave mistake. I am Beornen Walson, of the Great Whale Tribe. We are in your debt.~ */
  IF ~~ THEN REPLY #23581 /* ~What do you know about Wylfdene?~ */ GOTO 1
  IF ~~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 2
  IF ~~ THEN REPLY #23585 /* ~Thank you. Farewell, Beornen.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 7.1
  SAY #23587 /* ~About Wylfdene the man, I know nothing. The Bears and the Great Whale do not see eye-to-eye on many things. About the thief that stole Wylfdene's body, I may know something.~ */
  IF ~~ THEN REPLY #23590 /* ~Please, go on.~ */ GOTO 3
  IF ~~ THEN REPLY #23593 /* ~I may ask you about that later. Farewell, Beornen.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 7.2
  SAY #23594 /* ~I regret to say I did not. However, I believe I know where it has gone.~ */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 3
  IF ~~ THEN REPLY #23593 /* ~I may ask you about that later. Farewell, Beornen.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #23603 /* ~When the spirit in Wylfdene's body spoke, it claimed it was a goddess. There is a degenerate tribe that lives on the Sea of Moving Ice. They are the Tribe of the Great Wyrm. They worship a white wyrm who lives in the sea.~ */
  IF ~~ THEN REPLY #23613 /* ~What was this wyrm?~ */ DO ~SetGlobal("Know_Lair","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #23614 /* ~This creature is spoken of in legends as Icasaracht, the matriarch of all wyrms in the north. We believe she died many generations ago, slain by an outlander over Lac Dinneshere. Recently, the tribe has begun their sacrifices again.~ */
  IF ~~ THEN REPLY #23630 /* ~What does that mean?~ */ DO ~AddXP2DA("Level_10_Hard")
DisplayStringNoNameDlg(Myself,26705)
AddJournalEntry(23553,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #23631 /* ~Can you take us to them?~ */ GOTO 6
  IF ~~ THEN REPLY #23632 /* ~Interesting. Thank you, Beornen.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23637 /* ~It means their tribe believes Icasaracht has returned to them. They take their sacrifices to a huge iceberg in the Sea of Moving Ice. That is where they leave people to die.~ */
  IF ~~ THEN REPLY #23640 /* ~Can you take us to that spot?~ */ GOTO 6
  IF ~~ THEN REPLY #23632 /* ~Interesting. Thank you, Beornen.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.0 7.0
  SAY #23642 /* ~My people would be proud to accompany you to the Sea of Moving Ice. It is time the north was rid of this beast once and for all.~ */
  IF ~~ THEN REPLY #23643 /* ~Let us leave now.~ */ DO ~SetGlobal("AR9600_Visited","GLOBAL",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("LUA9600")
~ EXIT
  IF ~~ THEN REPLY #23644 /* ~I will let you know when we are ready. Farewell.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 8 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 7 // from:
  SAY #23645 /* ~Yes, my friend. What can I do for you?~ */
  IF ~  Global("Know_Lair","GLOBAL",1)
~ THEN REPLY #23646 /* ~Can you take us to the Sea of Moving Ice?~ */ GOTO 6
  IF ~  !Global("Know_Lair","GLOBAL",1)
~ THEN REPLY #23581 /* ~What do you know about Wylfdene?~ */ GOTO 1
  IF ~  !Global("Know_Lair","GLOBAL",1)
~ THEN REPLY #24069 /* ~Did you see where the dragon spirit fled?~ */ GOTO 2
  IF ~~ THEN REPLY #23649 /* ~Nothing now. Farewell, Beornen.~ */ EXIT
END

IF WEIGHT #0 ~  Global("AR9600_Visited","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #25782 /* ~Hail, friends. How may I help you?~ */
  IF ~~ THEN REPLY #25783 /* ~Can we return to the mainland?~ */ GOTO 9
  IF ~~ THEN REPLY #25784 /* ~I need healing. Can you help me?~ */ GOTO 10
  IF ~~ THEN REPLY #25785 /* ~What can you tell me of Icasaracht?~ */ GOTO 11
  IF ~~ THEN REPLY #25786 /* ~Never mind, Beornen. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0 11.0
  SAY #25787 /* ~No. Until the threat of Icasaracht is dealt with, our place is here.~ */
  IF ~~ THEN REPLY #25784 /* ~I need healing. Can you help me?~ */ GOTO 10
  IF ~~ THEN REPLY #25785 /* ~What can you tell me of Icasaracht?~ */ GOTO 11
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1 9.0 11.1
  SAY #25791 /* ~I am not a shaman, friend. Seek out Jorn in the camp. He will gladly aid you.~ */
  IF ~~ THEN REPLY #25783 /* ~Can we return to the mainland?~ */ GOTO 9
  IF ~~ THEN REPLY #25785 /* ~What can you tell me of Icasaracht?~ */ GOTO 11
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 8.2 9.1 10.1
  SAY #25795 /* ~She is spoken of in legends as the matriarch of all wyrms in the north. It is believed that she died many generations ago, slain by an outlander over Lac Dinneshere. I know nothing more.~ */
  IF ~~ THEN REPLY #25783 /* ~Can we return to the mainland?~ */ GOTO 9
  IF ~~ THEN REPLY #25784 /* ~I need healing. Can you help me?~ */ GOTO 10
  IF ~~ THEN REPLY #25434 /* ~I see. Farewell, then.~ */ EXIT
END
