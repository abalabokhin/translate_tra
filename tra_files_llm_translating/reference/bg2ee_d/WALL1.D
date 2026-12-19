// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WALL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WALL1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #24338 /* ~Mazzy Fentan, is it? Aye, it's been a long time, it has.~ */
  IF ~~ THEN DO ~AddexperienceParty(6750)
SetGlobal("FindTemSup","GLOBAL",1)
SetGlobalTimer("MazzyComplainTemSupTimer","GLOBAL",ONE_DAY)~ EXTERN ~MAZZYJ~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24339 /* ~Why no, I've seen them just this week. I expect wedding bells'll be comin' for the two of them.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 25
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24340 /* ~Murdered?! What do you speak of?~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 26
END

IF ~~ THEN BEGIN 3 // from:
  SAY #24341 /* ~Mazzy, I've known your family for a score of years. I'd never do such a thing.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 27
END

IF ~~ THEN BEGIN 4 // from:
  SAY #24342 /* ~Why, I've a new supplier for potions. A young cleric here in town.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 28
END

IF ~~ THEN BEGIN 5 // from:
  SAY #24343 /* ~Barl is his name. He lives in the temple of Waukeen. I am very sorry, Mazzy. I had no idea.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 29
END

IF ~~ THEN BEGIN 6 // from:
  SAY #24344 /* ~You're right, Mazzy. I'm very sorry.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 30
END

IF WEIGHT #1 /* Triggers after states #: 10 even though they appear after this state */
~Global("geniesgone","GLOBAL",1)~ THEN BEGIN 7 // from:
  SAY #46941 /* ~Hello, friend. Would you care to see my wares?~ */
  IF ~~ THEN REPLY #46942 /* ~I would like to see what you have for sale.~ */ DO ~StartStore("wallace",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #46943 /* ~No, thanks.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #46944 /* ~As you will. Farewell.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 10 even though they appear after this state */
~Global("geniesgone","GLOBAL",0)~ THEN BEGIN 9 // from:
  SAY #46945 /* ~Alas, my friend. I'm afraid I have no wares to show you; the cursed genies have taken over all of Trademeet's mercantile enterprises. Perhaps another time.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("Pala","Global",3)
Global("PalaCured","Global",0)~ THEN BEGIN 10 // from:
  SAY #61156 /* ~I am sorry for the pain that I've caused to Mazzy's family, though I meant no harm.~ */
  IF ~~ THEN EXIT
END
