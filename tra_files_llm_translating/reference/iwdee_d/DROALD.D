// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DROALD.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DROALD~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22907 /* ~What ye be wanting, stranger? Can't ye see I be into me cups?~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
AddJournalEntry(23560,QUEST)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #22912 /* ~Then I'll leave you to it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 17.0
  SAY #22913 /* ~I be Roald Tunnelfist of Clan Battlehammer. An' who do I have the pleasure of bein' pestered by?~ */
  IF ~~ THEN REPLY #22918 /* ~I'm <GABBER>, Roald. It's a pleasure to meet you.~ */ GOTO 2
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
AddJournalEntry(23560,QUEST)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #22922 /* ~Aye... a pleasure it is to meet new friends. Now speak yer mind. What ye be wanting?~ */
  IF ~  OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ GOTO 3
  IF ~  !Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
AddJournalEntry(23560,QUEST)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 0.2 1.1 1.2 2.0 2.1 17.1 17.2
  SAY #22927 /* ~Aye, was 'bout a week hence... Know ye of the barbarian camp east o' here?~ */
  IF ~~ THEN REPLY #22929 /* ~Yes, I've heard that the barbarians have gathered nearby.~ */ DO ~SetGlobal("Roald_Story","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #22932 /* ~No, this is the first I've heard of it.~ */ GOTO 13
  IF ~  Global("Know_Wylfdene","GLOBAL",1)
~ THEN REPLY #22933 /* ~Yes. I've been to the camp and spoken with their leader.~ */ GOTO 14
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 13.0 15.0 16.0 17.3
  SAY #22936 /* ~Well, me an' me fellows were sent by the clan to scout the camp. Damn savages spotted us an' set on us like a pack o' dogs.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #22937 /* ~We were backed against a bluff with nowhere to run. We knew we were trapped, so we had at 'em. If we were to die, we were not to die alone.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #22938 /* ~All me fellows... fell to those savages' blades. I knew me time had come, an' I steadied meself for their blows. Sudden like, this deep voice booms out, an' they steps back.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #22939 /* ~A giant of a man comes forward an' glares at me. Must o' been seven feet tall, an' he was wearin' the markin' of a king. Carried a double-bladed axe bigger than meself.~ */
  IF ~  Global("Know_Wylfdene","GLOBAL",1)
~ THEN REPLY #22944 /* ~I've met him. He calls himself Wylfdene.~ */ GOTO 8
  IF ~~ THEN REPLY #22953 /* ~What happened next?~ */ GOTO 9
  IF ~~ THEN REPLY #22954 /* ~I've heard enough for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #22955 /* ~Hmph. Call 'im what you will, I know I was lookin' into the eyes of a demon.~ */
  IF ~~ THEN REPLY #8578 /* ~What happened next?~ */ GOTO 9
  IF ~~ THEN REPLY #22954 /* ~I've heard enough for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0
  SAY #22958 /* ~He raises his axe an' swings at me. Almost had me, too. He was so fast with the blade... I barely raised me shield in time to block the blow. Last thing I remember was me shield shatterin' an' me fallin' from the bluff.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #22959 /* ~I woke up in a pile of broken branches in the trees below. They must o' broken me fall. I bandaged meself up an' limped into town. Been here ever since.~ */
  IF ~~ THEN REPLY #22960 /* ~Is there anything else you can tell me about the barbarians?~ */ GOTO 11
  IF ~~ THEN REPLY #22954 /* ~I've heard enough for now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #22962 /* ~Not a thing. Me an' me fellows never made it to the camp proper. Plenty o' guards an' alert as well.~ */
  IF ~~ THEN REPLY #22963 /* ~What do you intend to do next?~ */ GOTO 12
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #22965 /* ~As soon as I be fit to travel, I'll report back to the clan. It be up to the clan elders what course to take next. Until then, I be mournin' the loss of me fellows...~ */
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 3.1
  SAY #22969 /* ~Well... best ye avoid the southeast. Not safe to travel that way with the barbarians there. Be warned!~ */
  IF ~~ THEN REPLY #22970 /* ~Tell me what happened.~ */ DO ~SetGlobal("Roald_Story","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 3.2
  SAY #22972 /* ~Have ye now? An' what did he have to say?~ */
  IF ~~ THEN REPLY #22973 /* ~He has no love for the Ten Towns. He plans for war.~ */ GOTO 15
  IF ~~ THEN REPLY #22974 /* ~I'm not at liberty to talk about it.~ */ GOTO 16
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #22976 /* ~Aye... I figured as much. No good ever comes o' those savages.~ */
  IF ~~ THEN REPLY #22977 /* ~You were telling me about your battle. Please continue.~ */ DO ~SetGlobal("Roald_Story","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #22981 /* ~Keep it to yerself then. It don't take a sage to know he means ill for the Ten Towns...~ */
  IF ~~ THEN REPLY #22977 /* ~You were telling me about your battle. Please continue.~ */ DO ~SetGlobal("Roald_Story","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 17 // from:
  SAY #23011 /* ~Back again, are ye? What ye be wantin' this time?~ */
  IF ~~ THEN REPLY #2556 /* ~Who are you again?~ */ DO ~SetGlobal("Roald_Story","GLOBAL",1)
~ GOTO 1
  IF ~  !Global("Roald_Story","GLOBAL",1)
OR(2)
Global("ar9200_revealed","GLOBAL",1)
Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ GOTO 3
  IF ~  !Global("Roald_Story","GLOBAL",1)
!Global("ar9200_revealed","GLOBAL",1)
!Global("ar9200_visited","GLOBAL",1)
~ THEN REPLY #22909 /* ~You look like you've seen battle recently.~ */ DO ~RevealAreaOnMap("ar9200")
SetGlobal("ar9200_revealed","GLOBAL",1)
AddJournalEntry(23560,QUEST)
EraseJournalEntry(26298)
~ GOTO 3
  IF ~  Global("Roald_Story","GLOBAL",1)
~ THEN REPLY #23012 /* ~Can you tell the story of your battle again?~ */ GOTO 4
  IF ~~ THEN REPLY #9817 /* ~Nothing. Farewell.~ */ EXIT
END
