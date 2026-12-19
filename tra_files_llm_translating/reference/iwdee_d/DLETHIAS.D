// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLETHIAS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLETHIAS~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8511 /* ~I have defended the Hand of the Seldarine at all costs... and will continue to do so. Cursed with unlife, my duty remains clear. I stand guard against those who would defile what remains of the Seldarine's Hand.~ */
  IF ~~ THEN REPLY #8512 /* ~Then you have no quarrel with us. Our intentions are not to cause more damage to the Hand.~ */ GOTO 1
  IF ~~ THEN REPLY #8513 /* ~We have no time to deal with the ramblings of another spirit. Remove yourself from our path or face the consequences.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8514 /* ~I will be the judge of that. Speak your intentions clearly.~ */
  IF ~~ THEN REPLY #8515 /* ~Evil plagues the land. We seek the aid of Larrel to help us find the source.~ */ GOTO 3
  IF ~~ THEN REPLY #8516 /* ~We seek the great treasures of the Severed Hand.~ */ GOTO 17
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8517 /* ~Make no mistake. My combat skills are just as deadly as the day when the Hand fell. For the glory of the Hand!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #8518 /* ~Perhaps you are not the miscreants I had thought you were. If what you say is true, it is my duty to aid you if it will further the ways of the Seldarine. I am Lethias Enaril, Bladesinger of the Seldarine.~ */
  IF ~~ THEN REPLY #8520 /* ~Lethias, you speak of your duty to the Hand. I'd like to know what that means.~ */ GOTO 4
  IF ~~ THEN REPLY #8521 /* ~We need to find Larrel. Can you help us?~ */ GOTO 16
  IF ~~ THEN REPLY #8522 /* ~I thank you, Lethias. We will return when we need that aid. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0 16.0 16.2 18.0
  SAY #8519 /* ~Some say bladesingers are the elite of elven warriors. Trained from an early age in the ways of weapons, magic, and diplomacy, bladesingers carry out the elven way in words and action.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #8523 /* ~When life prospered in the Seldarine's Hand, it was my duty to defend the cause of the Seldarine. When the time of our darkest hour approached, I swore to protect Larrel and the Hand until I had no more blood to be spilt. To do any less would disgrace my kind.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8524 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #8526 /* ~For many days, I fought alongside my brothers and sisters. Score after score of orcs and goblins fell as my blade sang through the air. Although I saw nothing but the color of my enemy's blood, we were losing ground. When we realized the fall of the Hand was inevitable, we were forced to take desperate action.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from:
  SAY #8527 /* ~[NULL NODE]~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #8528 /* ~Sehanine Tower was our most prized tower. Inside were the chambers where we crafted our finest weapons and artifacts. We could not let our magics fall into the hands of the horde or the surrounding lands would suffer for centuries after the Hand fell.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #8529 /* ~A desperate plan was created that would ensure this would never happen. All the artifacts within Sehanine tower were set to release their magic so that the tower would destroy itself. Before these energies were released, however, we planned to lead as many of the orcs and goblins as we could into Sehanine.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #8530 /* ~The plan required one who was willing to lead the orcs and goblins into the tower. One who would know the sacrifice had to be made. One willing to die.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #8531 /* ~I decided that it would be me. I would make the sacrifice. My duty was clear.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #8532 /* ~When the time came, the horde pursued me as I climbed to the top. As my enemies stormed the room at the pinnacle of the tower, I fought with blade and faith for the last time. With the wall at my back and the room filled with orcs and goblins, I heard the first explosions from the base of the tower... and smiled.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #8533 /* ~I died—and I knew I had died, but... I awoke. That was when I saw myself. Not as an elven bladesinger, but as a twisted undead monster. Something brought my body back into this form but had left my mind intact.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #8534 /* ~So here I am, standing before what was once known as Sehanine Tower. A monster perhaps, but one thing still remains the same. My duty to myself and the Hand of the Seldarine.~ */
  IF ~  Global("bd_14418_info","LOCALS",0)
~ THEN REPLY #8535 /* ~Lethias, I'd hear of what you know about how to find Larrel.~ */ DO ~SetGlobal("bd_14418_info","LOCALS",1)
AddJournalEntry(14418,INFO)
~ GOTO 16
  IF ~  Global("bd_14418_info","LOCALS",0)
~ THEN REPLY #8539 /* ~May you someday know peace. Farewell.~ */ DO ~SetGlobal("bd_14418_info","LOCALS",1)
AddJournalEntry(14418,INFO)
~ EXIT
  IF ~  Global("bd_14418_info","LOCALS",1)
~ THEN REPLY #8535 /* ~Lethias, I'd hear of what you know about how to find Larrel.~ */ GOTO 16
  IF ~  Global("bd_14418_info","LOCALS",1)
~ THEN REPLY #8539 /* ~May you someday know peace. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 3.1 15.0 15.2 18.1
  SAY #8540 /* ~Unfortunately, I have not seen Larrel in some time. I know that during the fall of the Hand, he and his wizards locked themselves atop Labelas Tower. They sought a way to save our people through magic—but from looking around, something must have gone terribly wrong. Seek a way into Labelas Tower. Perhaps you will find an answer there.~ */
  IF ~  Global("bd_14419_info","LOCALS",0)
~ THEN REPLY #8541 /* ~I would hear of yourself and your duties.~ */ DO ~SetGlobal("bd_14419_info","LOCALS",1)
AddJournalEntry(14419,INFO)
~ GOTO 4
  IF ~  Global("bd_14419_info","LOCALS",0)
~ THEN REPLY #8542 /* ~Many thanks, Lethias. I shall return.~ */ DO ~SetGlobal("bd_14419_info","LOCALS",1)
AddJournalEntry(14419,INFO)
~ EXIT
  IF ~  Global("bd_14419_info","LOCALS",1)
~ THEN REPLY #8541 /* ~I would hear of yourself and your duties.~ */ GOTO 4
  IF ~  Global("bd_14419_info","LOCALS",1)
~ THEN REPLY #8542 /* ~Many thanks, Lethias. I shall return.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 1.1
  SAY #8543 /* ~My duty is clear. I cannot allow you to steal what was once sacred to my people. For the glory of the Hand!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 18 // from:
  SAY #8544 /* ~You have returned. What do you seek?~ */
  IF ~~ THEN REPLY #8545 /* ~I wish to know of your duties as a bladesinger.~ */ GOTO 4
  IF ~~ THEN REPLY #8546 /* ~We still seek to find Larrel. Can you help us?~ */ GOTO 16
  IF ~~ THEN REPLY #8547 /* ~Nothing but answers. Farewell.~ */ EXIT
END
