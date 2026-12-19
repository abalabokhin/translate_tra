// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DOCSOL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DOCSOL01~

IF ~ReputationGT(LastTalkedToBy,8)
RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #58454 /* ~You don't know drudgery until you've been stuck in the docks barracks for a while, friend. I swear I got put here as a punishment.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,8)
RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #58455 /* ~This isn't a good part of the city for a guard to be in, you know. The thieves run the docks... everyone knows *that*.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,8)
RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #58456 /* ~We guards can't even walk around much. Last time, I lost my belt, sword, cloak, and half my armor. In the docks, we pretty much hole up behind these walls.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,8)
RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #58457 /* ~The captain's on the take from the Shadow Thieves, I swear. The Bloodscalp won't have us interfering in his part of town.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationGT(LastTalkedToBy,8)
RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #58458 /* ~If you're looking for help, you won't find it here. We don't do much in this here barracks except clean... and practice our swords a little.~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,9)
RandomNum(3,1)~ THEN BEGIN 5 // from:
  SAY #58459 /* ~Who let you in here? These barracks aren't for people like you to just wander in and around, you know!~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,9)
RandomNum(3,2)~ THEN BEGIN 6 // from:
  SAY #58460 /* ~Get out of here! I've heard enough of you, and you're lucky I don't place you under arrest! Out!~ */
  IF ~~ THEN EXIT
END

IF ~ReputationLT(LastTalkedToBy,9)
RandomNum(3,3)~ THEN BEGIN 7 // from:
  SAY #58461 /* ~The barracks is no place for someone like you. Out you go!~ */
  IF ~~ THEN EXIT
END
