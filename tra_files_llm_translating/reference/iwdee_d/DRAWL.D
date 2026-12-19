// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DRAWL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRAWL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21742 /* ~What do you want? If you're looking for a ride, tough luck. We're not going anywhere for a while.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Rawleigh","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #21744 /* ~Fine. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 7.0
  SAY #21743 /* ~*sigh* I'm Rawleigh Gallaway, caravan master for the Gallaway Trading Coster. Me and my men are stuck here because of those idiot savages out on Bremen's Run.~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",3)
~ THEN REPLY #21745 /* ~Are you the brother of Ilmus Gallaway, head of the Gallaway Trading Coster?~ */ GOTO 2
  IF ~~ THEN REPLY #22565 /* ~What, exactly, is a trading coster?~ */ GOTO 11
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #21747 /* ~Isn't there any other way out of Lonelywood?~ */ GOTO 4
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0 8.0 11.0
  SAY #21749 /* ~No, I just *happen* to have the same last name. Quit wasting my time with stupid questions.~ */
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #21747 /* ~Isn't there any other way out of Lonelywood?~ */ GOTO 4
  IF ~  !Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #21752 /* ~You're lucky I'm going to walk away right now instead of breaking your neck.~ */ GOTO 10
  IF ~~ THEN REPLY #21744 /* ~Fine. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2 1.3 2.0 2.1 8.1 8.2 11.1 11.2
  SAY #21754 /* ~I already said everything I know. The barbarians are out on Bremen's Run, and they're not going anywhere. You want to find out more? Go ask the hairy bastards yourself. It's just a few miles to the east of here.~ */
  IF ~~ THEN REPLY #21747 /* ~Isn't there any other way out of Lonelywood?~ */ GOTO 4
  IF ~~ THEN REPLY #21744 /* ~Fine. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.4 2.2 3.0 11.3
  SAY #21757 /* ~This time of year is what we Icewind Dale locals like to call "winter." Look out on the lake. You get past the Burial Isle and the whole damned thing is frozen. Any other route is directly over rough land, no trails.~ */
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 5
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 5
  IF ~~ THEN REPLY #21759 /* ~Surely there must be another way. Where are you headed?~ */ GOTO 6
  IF ~~ THEN REPLY #21760 /* ~What is the Burial Isle?~ */ GOTO 9
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 9.0 9.1
  SAY #21762 /* ~I already said everything I know. The barbarians are out on Bremen's Run, and they're not going anywhere. You want to find out more? Go ask the hairy bastards yourself. It's just a few miles east of here.~ */
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #21764 /* ~Termalaine, not that it matters. Termalaine, Easthaven, Good Mead, Dougan's Hole, Waterdeep, Baldur's Gate, Suzail... we're not getting to *any* of them. Stuck is *stuck*.~ */
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
!Global("Know_Rawleigh","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #21766 /* ~You again? What do you want?~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ DO ~SetGlobal("Know_Rawleigh","GLOBAL",1)
~ GOTO 1
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Know_Rawleigh","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #21766 /* ~You again? What do you want?~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",3)
~ THEN REPLY #21745 /* ~Are you the brother of Ilmus Gallaway, head of the Gallaway Trading Coster?~ */ GOTO 2
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.3
  SAY #21772 /* ~It's the island out in Maer Dualdon where all of the savages bury their dead war heroes. The locals avoid it as though Myrkul himself charged the toll for admission.~ */
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 5
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 5
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.3
  SAY #21775 /* ~Oh, I'll be sure to thank Tymora for that in my nightly prayers. Get out of my way, loudmouth.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.1
  SAY #22567 /* ~It's a collection of businessmen who band together for mutual support. Unlike trading houses, costers generally don't have much to do with family, just making money.~ */
  IF ~  Global("Gaspar_Quest","GLOBAL",3)
~ THEN REPLY #21745 /* ~Are you the brother of Ilmus Gallaway, head of the Gallaway Trading Coster?~ */ GOTO 2
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #21747 /* ~Isn't there any other way out of Lonelywood?~ */ GOTO 4
  IF ~~ THEN REPLY #21748 /* ~Farewell, Rawleigh.~ */ EXIT
END
