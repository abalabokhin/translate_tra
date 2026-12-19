// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMIREK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMIREK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 14 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #6260 /* ~Run! The Vale's... filled with yetis! Tried to outrun them, but... two of them... still chasing me! Run! Get help!~ */
  IF ~~ THEN DO ~SetGlobal("SPRITE_IS_DEADMIREK_YETI","GLOBAL",1)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 11 14 even though they appear after this state */
~  Global("SPRITE_IS_DEADMIREK_YETI","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #6262 /* ~Thanks—I thought the time to join my ancestors had finally come. Last time I ever step foot anywhere near the Vale, that's for certain; there's all sorts of strange creatures roaming around there now.~ */
  IF ~~ THEN REPLY #6265 /* ~Vale?~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 14.0
  SAY #6281 /* ~The Vale of Shadows. My brother Silas and I made a pilgrimage there to pay our respects to our family crypt, like we do every year, but this time... I don't know; the Vale seems... different... *cursed* somehow. The shadows have come alive, and there's yetis roaming the paths, attacking travelers.~ */
  IF ~~ THEN REPLY #6292 /* ~Your brother? Where is he?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #6293 /* ~Silas didn't make it. The largest yeti I've ever seen tore out of the snow and took a piece out of him with its claws. He fell, dead as a stone, blood everywhere. There... there was nothing I could do. He was carrying our family heirloom... but it's lost to us now.~ */
  IF ~  !PartyHasItem("MirekQI")
~ THEN REPLY #6295 /* ~Not if I butcher that large yeti that killed your brother. But that wouldn't be an easy... or cheap... task.~ */ GOTO 4
  IF ~  !PartyHasItem("MirekQI")
~ THEN REPLY #6296 /* ~Hmm. I can try and recover that heirloom for you. Can you tell me how to get to the Vale?~ */ GOTO 5
  IF ~  PartyHasItem("MirekQI")
~ THEN REPLY #14256 /* ~I already came across the heirloom—it was in the belly of one of the largest of the yetis. I don't think Silas made it.~ */ DO ~TakePartyItem("MirekQI")
~ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #6297 /* ~If you would be willing to go into the Vale and find the heirloom, I'd pay you for your trouble.~ */
  IF ~~ THEN REPLY #6298 /* ~I'll do it, then. Tell me how to get to the Vale of Shadows.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.1 4.0
  SAY #6299 /* ~We were taking the main path, but considering how many beasts were in the Vale, Arundel may know a safer path you can take. He wanders the mountains quite a bit and knows of more hidden trails than there are branches on the Great Oak. His home is southwest of the great tree; it's the two-story house made out of stone.~ */
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
~ THEN REPLY #6300 /* ~I already spoke to Arundel. I'll be on my way to the Vale soon.~ */ GOTO 6
  IF ~  Global("Vale_Quest","GLOBAL",0)
~ THEN REPLY #6302 /* ~Arundel? I'll see him before I go, then.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #6303 /* ~Thank you. Now that Silas is gone, that heirloom is all I have left to remember my family by. I would appreciate its safe return. Also, if you come across any more yetis, you might want to collect their pelts once you've done away with the beasts. Conlan, the blacksmith here in town, buys the pelts for a fair price.~ */
  IF ~  !Global("CDPelts","GLOBAL",0)
~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADMIREK_YETI","GLOBAL",4)
SetGlobal("Know_Conlan","GLOBAL",1)
SaveLocation("LOCALS","#saved_loc",[2084.1714])
MoveToSavedLocation("#savedloc","LOCALS")
AddJournalEntry(2060,QUEST)
~ EXIT
  IF ~  Global("CDPelts","GLOBAL",0)
~ THEN DO ~SetGlobal("CDPelts","GLOBAL",1)
~ GOTO 15
END

IF WEIGHT #5 /* Triggers after states #: 13 11 14 even though they appear after this state */
~  Global("SPRITE_IS_DEADMIREK_YETI","GLOBAL",4)
~ THEN BEGIN 7 // from:
  SAY #11629 /* ~Have you found the heirloom yet?~ */
  IF ~  !PartyHasItem("MirekQI")
~ THEN REPLY #11630 /* ~No, we're still looking.~ */ GOTO 8
  IF ~  PartyHasItem("MirekQI")
~ THEN REPLY #11631 /* ~Here it is—it was in the belly of one of the largest of the yetis. I don't think Silas made it.~ */ DO ~TakePartyItem("MirekQI")
~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #11632 /* ~Well, if you find it, I'll be here.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~MoveToSavedLocation("#savedloc","LOCALS")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.2 7.1
  SAY #11633 /* ~Poor Silas—at least I'll be able to pass this down to my sons now. But... please take this. It's the least I can give you for your trouble.~ */
  IF ~~ THEN REPLY #11665 /* ~You're welcome. Farewell.~ */ DO ~AddXP2DA("Level_2_Average")
DisplayStringNoNameDlg(Myself,11628)
SetGlobal("SPRITE_IS_DEADMIREK_YETI","GLOBAL",5)
GiveItemCreate("slng02",LastTalkedToBy,0,0,0)
AddJournalEntry(6301,QUEST_DONE)
EraseJournalEntry(2060)
EraseJournalEntry(5069)
~ EXIT
END

IF WEIGHT #7 /* Triggers after states #: 12 13 11 14 even though they appear after this state */
~  Global("SPRITE_IS_DEADMIREK_YETI","GLOBAL",5)
~ THEN BEGIN 10 // from:
  SAY #11666 /* ~Good to see you again. I hope your travels have been successful?~ */
  IF ~~ THEN REPLY #11701 /* ~Well... let's just say that I've been doing more hiking than I've ever done in my life. Farewell, Mirek.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 14 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADMIREK_YETI","GLOBAL",0)
GlobalLT("SPRITE_IS_DEADMIREK_YETI","GLOBAL",3)
~ THEN BEGIN 11 // from:
  SAY #11705 /* ~Both of them aren't dead yet! Kill them!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 13 14 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
GlobalLT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",3)
~ THEN BEGIN 12 // from:
  SAY #11706 /* ~Where did all those monsters come from that attacked the town? It's like they came out of nowhere!~ */
  IF ~~ THEN REPLY #11727 /* ~I'm looking into it, Mirek. I think they're part of another problem.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 14 even though they appear after this state */
~  Global("Kuldahar_Murder","GLOBAL",1)
~ THEN BEGIN 13 // from:
  SAY #11729 /* ~You keep your distance, "friend." I'll have nothing to do with murderers.~ */
  IF ~~ THEN REPLY #11730 /* ~Very well, then, Mirek—I hope you remember that next time the yetis come for your worthless hide.~ */ EXIT
END

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
Global("AR3000_Visited","GLOBAL",1)
~ THEN BEGIN 14 // from:
  SAY #19546 /* ~Ah, well met. It's been a long time since I've seen any adventurers pass through town. I suppose you're here to explore the Vale.~ */
  IF ~~ THEN REPLY #6265 /* ~Vale?~ */ GOTO 2
END

IF ~~ THEN BEGIN 15 // from: 6.1
  SAY #40586 /* ~Orrick may be able to make something out of those pelts, too.~ */
  IF ~~ THEN REPLY #288 /* ~Farewell.~ */ DO ~SetGlobal("SPRITE_IS_DEADMIREK_YETI","GLOBAL",4)
SetGlobal("Know_Conlan","GLOBAL",1)
SaveLocation("LOCALS","#saved_loc",[2084.1714])
MoveToSavedLocation("#savedloc","LOCALS")
AddJournalEntry(5069,QUEST)
~ EXIT
END
