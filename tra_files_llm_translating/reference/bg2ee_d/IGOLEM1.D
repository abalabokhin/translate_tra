// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IGOLEM1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IGOLEM1~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10641 /* ~Master? Is it you? You have given me no eyes, and I cannot see you...~ [ZOMBI03] */
  IF ~~ THEN REPLY #10642 /* ~Uh... yes, it is I. Have you been performing any services for me?~ */ GOTO 1
  IF ~~ THEN REPLY #10643 /* ~I am not your master, but I would like to know who he is.~ */ GOTO 2
  IF ~~ THEN REPLY #10648 /* ~What are you, and what is your purpose?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10650 /* ~I have cleaned the sewage chambers and fed your guardian. Do you wish me to open the doors to the pit and begin my duties again?~ */
  IF ~~ THEN REPLY #10657 /* ~I do wish it. Open the doors and perform your duties.~ */ GOTO 5
  IF ~~ THEN REPLY #10658 /* ~I am not actually your master, but I would like to know who he is.~ */ GOTO 2
  IF ~~ THEN REPLY #10659 /* ~Not at present. Just stay where you are, and I will tell you when you are to perform your duties.~ */ GOTO 4
  IF ~~ THEN REPLY #10660 /* ~Is that all that you can do?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1 3.1 5.2 6.1
  SAY #10651 /* ~I am not permitted to speak of him. If it is not time to perform my duties, I must return to my rest.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10654 /* ~I am a servant born of the master's magic. He has designed me to clean the sewers and feed the guardian.~ */
  IF ~~ THEN REPLY #10655 /* ~What is the guardian?~ */ GOTO 7
  IF ~~ THEN REPLY #10656 /* ~Who is your master?~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 1.2 6.2
  SAY #10661 /* ~As you will, master. I shall return to my rest.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0 6.0
  SAY #10662 /* ~You have not activated my movement functions. You must use the activation stone. ~ */
  IF ~!PartyHasItem("misc4a")
~ THEN REPLY #10663 /* ~I seem to have misplaced the stone. Do you know where it is, my servant?~ */ GOTO 8
  IF ~!PartyHasItem("misc4a")~ THEN REPLY #10674 /* ~I have commanded you and you must obey!~ */ GOTO 9
  IF ~~ THEN REPLY #10682 /* ~I am not actually your master. Who is he?~ */ GOTO 2
  IF ~PartyHasItem("misc4a")
~ THEN REPLY #18244 /* ~Oh... oh yes, here is the stone.~ */ GOTO 13
END

IF ~~ THEN BEGIN 6 // from: 1.3
  SAY #10664 /* ~It is all that you have ensorceled me to do.~ */
  IF ~~ THEN REPLY #10665 /* ~Very well. Open the doors and begin your work.~ */ GOTO 5
  IF ~~ THEN REPLY #10666 /* ~I am not actually your master, but I would like to know who he is.~ */ GOTO 2
  IF ~~ THEN REPLY #10667 /* ~Well then, just stay where you are, and I will tell you when you are to perform your duties.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #10668 /* ~He feeds on the filth and remains of the prisoners. If it is not time to perform my duties, then I must return to my rest.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #10683 /* ~Rielev has the activation stone, master. It is on the table of his room. The table near his life-support jar.~ */
  IF ~~ THEN REPLY #10728 /* ~Then I shall retrieve it from him and return.~ */ GOTO 10
  IF ~~ THEN REPLY #10741 /* ~Ahh, of course. How could I forget?~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 5.1
  SAY #10743 /* ~Your magic requires that I be activated with the stone, master. It is on the table in the room where you have kept Rielev. ~ */
  IF ~~ THEN REPLY #10744 /* ~Then I shall retrieve it from there and return.~ */ GOTO 10
  IF ~~ THEN REPLY #10745 /* ~I know where I keep such things, fool! I will get it when I wish!~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 8.0 8.1 9.0 9.1
  SAY #10747 /* ~As you will, master. I shall return to my rest.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ UNSOLVED_JOURNAL #34107 /* ~Get the golem to open the dungeon doors

It appears the sewage golem will open the doors in the dungeon if I find an activation stone... it is on a table near someone named Rielev.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #10748 /* ~~ */
  IF ~~ THEN REPLY #10750 /* ~~ */ EXIT
END

IF ~PartyHasItem("misc4a")
~ THEN BEGIN 12 // from:
  SAY #10754 /* ~Master? Is it you? You have given me no eyes, and I cannot see you... I sense that you have my activation stone. Do you wish for me to open the doors and perform my duties?~ */
  IF ~~ THEN REPLY #10755 /* ~Uh... yes. Please open the doors and go about your duties.~ */ GOTO 13
  IF ~~ THEN REPLY #10756 /* ~Not at this time. I will tell you when I wish you to open the doors and begin working.~ */ GOTO 14
  IF ~~ THEN REPLY #10765 /* ~Who is this master that you speak of?~ */ GOTO 18
END

IF ~~ THEN BEGIN 13 // from: 5.3 12.0
  SAY #10757 /* ~I bow before your will, master.~ */
  IF ~~ THEN DO ~EraseJournalEntry(34107)
AddExperienceParty(3000)
TakePartyItem("misc4a")
SetGlobal("WasteGolem","AR0602",1)
~ SOLVED_JOURNAL #47522 /* ~Get the golem to open the dungeon doors

With the activation stone in my possession, the sewage golem has agreed to go about its duties... among which is the opening of the magically sealed doors in this level of the dungeon.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #10758 /* ~As you will, master. If you do not wish me to perform my duties, I shall return to my sleep.~ */
  IF ~~ THEN EXIT
END

IF ~Global("DoorsOpen","AR0602",1)~ THEN BEGIN 15 // from:
  SAY #10760 /* ~All my work is completed, master. The guardian feeds. There is naught else for me to do.~ */
  IF ~~ THEN REPLY #10761 /* ~Very well. Return to your rest.~ */ GOTO 16
  IF ~~ THEN REPLY #10762 /* ~What is the guardian?~ */ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #10763 /* ~Yes, master.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.1
  SAY #10764 /* ~He is the one who feeds on the filth and remains of the prisoners. He is the creature that guards the way to your chambers. I must return to my sleep now. Your magic compels me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 18 // from: 12.2
  SAY #10766 /* ~The master's magic compels me to be silent. I must return to my rest.~ */
  IF ~~ THEN EXIT
END
