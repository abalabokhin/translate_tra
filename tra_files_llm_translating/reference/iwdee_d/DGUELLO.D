// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGUELLO.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGUELLO~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 10 4 9 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10636 /* ~Watch out, the salamanders are about. If they see you, they'll kill you.~ */
  IF ~~ THEN REPLY #10638 /* ~Thanks for the advice. Who are you?~ */ DO ~AddJournalEntry(34269,INFO)
~ GOTO 1
  IF ~~ THEN REPLY #10641 /* ~I can take care of myself, thanks. Who are you?~ */ DO ~AddJournalEntry(34269,INFO)
~ GOTO 1
  IF ~  Global("SPRITE_IS_DEADShikata","GLOBAL",1)
Global("SPRITE_IS_DEAD8008_Salamanders","GLOBAL",12)
~ THEN REPLY #19619 /* ~I already killed Shikata and all of his salamanders.~ */ GOTO 11
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #10642 /* ~I am Guello, a priest. I was captured by Malavon's umber hulks and brought here to work in the mines. I need to return to my people or many will die... many.~ */
  IF ~  Global("Beorn_Quest","GLOBAL",2)
~ THEN REPLY #10643 /* ~Yes. Beorn sent me to rescue you. How can I get you out of here?~ */ GOTO 2
  IF ~  GlobalLT("Beorn_Quest","GLOBAL",2)
~ THEN REPLY #10648 /* ~I can help you get out of here. What do I need to do?~ */ GOTO 2
  IF ~~ THEN REPLY #10650 /* ~Too bad. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #10651 /* ~Shikata, the salamander king, and his cruel kin, they watch over us constantly. Defeat them and we can escape.~ */
  IF ~~ THEN REPLY #8045 /* ~I'll see what I can do.~ */ EXIT
  IF ~~ THEN REPLY #10654 /* ~Forget it. Farewell.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 11 10 4 9 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #10655 /* ~Please help us! Send Shikata and his thugs back to the plane they came from. If you do not, Marketh and his salamanders will work my people into the grave!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  Global("Beorn_Quest","GLOBAL",3)
~ THEN BEGIN 4 // from:
  SAY #82 /* ~Thank you for rescuing me from the mines. Now that Shikata is dead, we are one step closer to saving our people. You have our gratitude.~ */
  IF ~~ THEN REPLY #10707 /* ~Can you give me some healing?~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",4)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10635)
SetQuestDone(34386)
StartStore("LDD_Guel",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #18624 /* ~Don't mention it, Guello. I'm just glad that you're safe. Farewell.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",4)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10635)
SetQuestDone(34386)
~ EXIT
  IF ~~ THEN REPLY #18625 /* ~Yeah, sure. Farewell.~ */ DO ~SetGlobal("Beorn_Quest","GLOBAL",4)
AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10635)
SetQuestDone(34386)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #10661 /* ~I hope that your courage is as remarkable as your charity. By communing with the stones, we have learned that a pack of umber hulks is headed this way. They are likely to find our camp within two surface days. We need you to help defend us.~ */
  IF ~~ THEN REPLY #10662 /* ~Of course. I will remain here and protect you.~ */ GOTO 7
  IF ~~ THEN REPLY #10663 /* ~On second thought, that sounds dangerous. I don't think I can help you.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #10664 /* ~Please! We need your help. We have learned that a pack of umber hulks is headed this way. They are likely to find our camp within two surface days. If you do not help us, we are surely doomed.~ */
  IF ~~ THEN REPLY #10665 /* ~Oh, fine. I guess I can help you.~ */ GOTO 7
  IF ~~ THEN REPLY #10666 /* ~Sorry. I'm not helping you. Farewell.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #10667 /* ~Thank you. You'll need to rest out here, in the open, to see them coming. Beorn and I will watch over our people in the inn. May Callarduran be with you.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("Gnome_Retreat","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1 6.1
  SAY #10668 /* ~Very well. If you will not help us, we will not help you. From now on, you are the enemy of my people. Cursed be your name.~ */
  IF ~~ THEN DO ~SetGlobal("Gnome_Hate","GLOBAL",1)
~ EXIT
END

IF WEIGHT #0 ~  NumTimesTalkedToGT(0)
Global("Beorn_Quest","GLOBAL",5)
~ THEN BEGIN 9 // from:
  SAY #10674 /* ~You have saved us, and for this, we are eternally grateful. Please accept this small gift as a token of our appreciation.~ */
  IF ~~ THEN REPLY #10682 /* ~No, I cannot accept such a gift. Knowing that you and your people are safe is the only reward I need.~ */ DO ~AddXP2DA("Level_10_Hard")
DisplayStringNoNameDlg(Myself,10635)
SetQuestDone(34386)
SetGlobal("Beorn_Quest","GLOBAL",6)
~ EXIT
  IF ~~ THEN REPLY #10683 /* ~Thanks, Guello. Glad we could be of service.~ */ DO ~AddXP2DA("Level_10_Average")
DisplayStringNoNameDlg(Myself,10635)
SetQuestDone(34386)
SetGlobal("Beorn_Quest","GLOBAL",6)
GiveItemCreate("bootfor",LastTalkedToBy,1,1,1)
~ EXIT
END

IF WEIGHT #2 ~  GlobalGT("Beorn_Quest","GLOBAL",3)
~ THEN BEGIN 10 // from:
  SAY #10704 /* ~How can I help you, friends?~ */
  IF ~~ THEN REPLY #10707 /* ~Can you give me some healing?~ */ DO ~StartStore("LDD_Guel",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #10713 /* ~Oh, nothing. I just thought I'd say hello. Farewell, Guello.~ */ EXIT
END

IF WEIGHT #4 ~  NumTimesTalkedToGT(0)
Global("SPRITE_IS_DEADShikata","GLOBAL",1)
Global("SPRITE_IS_DEAD8008_Salamanders","GLOBAL",12)
~ THEN BEGIN 11 // from: 0.2
  SAY #19616 /* ~Thank you for slaying Shikata and his evil kin. You must leave this area quickly, though, before anyone else comes to find you. I and my people will attempt to return to our camp through lower passages when the opportunity is right. Again, I thank you, my friends.~ */
  IF ~~ THEN EXIT
END
