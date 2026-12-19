// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDOLAN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDOLAN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #23162 /* ~Digby says if we catch... one, two, three, four, five, six, seven... EIGHT more rabbits, we can have a party! Party, party! HA HA!~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #23164 /* ~Where do you catch rabbits?~ */ GOTO 2
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #23178 /* ~Dolan! I'm Dolan. My brother's name is Digby and I have another brother. His name's not Digby, though. It's DOOGAL!~ */
  IF ~~ THEN REPLY #23180 /* ~Interesting. What do you do here, Dolan?~ */ GOTO 2
  IF ~~ THEN REPLY #23183 /* ~Do you know anything about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #23186 /* ~What do your brothers do?~ */ GOTO 4
  IF ~~ THEN REPLY #23187 /* ~Farewell, Dolan.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0 5.1
  SAY #23189 /* ~I catch rabbits in the forest. Sometimes we catch elk too, and some bears. Sometimes. One time, I caught Doogal. HA HA! So funny! He didn't laugh, though.~ */
  IF ~~ THEN REPLY #23183 /* ~Do you know anything about Lonelywood and the barbarian threat?~ */ GOTO 3
  IF ~~ THEN REPLY #23186 /* ~What do your brothers do?~ */ GOTO 4
  IF ~~ THEN REPLY #23187 /* ~Farewell, Dolan.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #23193 /* ~Barb—barb? Huh? Is that a type of bear?~ */
  IF ~~ THEN REPLY #23186 /* ~What do your brothers do?~ */ GOTO 4
  IF ~~ THEN REPLY #23187 /* ~Farewell, Dolan.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 2.1 3.0
  SAY #23196 /* ~They help with the rabbits. They drink the fire water, too. They don't let me have it, though. If I do, they say I become a "crazy bas-tard."~ */
  IF ~~ THEN REPLY #23187 /* ~Farewell, Dolan.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  NumTimesTalkedToGT(0)
~ THEN BEGIN 5 // from:
  SAY #23198 /* ~Hello!~ */
  IF ~~ THEN REPLY #23199 /* ~Who are you again?~ */ GOTO 1
  IF ~~ THEN REPLY #21777 /* ~What do you do here?~ */ GOTO 2
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ EXIT
END

IF WEIGHT #0 ~  Global("Body_Count","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #23202 /* ~The animals killed Digby! Doogal says if Emmerich didn't stop us from trapping it wouldn't have happened! I want to kill Emmerich! I'll put him in a bear trap!~ */
  IF ~~ THEN REPLY #540 /* ~What happened?~ */ DO ~AddJournalEntry(23559,INFO)
~ GOTO 7
  IF ~~ THEN REPLY #23204 /* ~I think I'll leave you alone right now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #23205 /* ~Digby went out to check on the traps and an animal killed him dead! Doogal says it was a wolf or a bear. He's real smart.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADKnow_Digby","GLOBAL",1)
~ EXIT
END
