// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DDGRESC.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DDGRESC~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #19407 /* ~Don't trust Nym. That creature has a heart to match the shade of his skin. Some say that he used to be a member of a noble house.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #19408 /* ~It's a good thing most of our women got to safety long ago. Dirty Llew would... ugh.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #19409 /* ~I hear that Malavon hired some drow mercenaries to help the orogs fortify Upper Dorn's.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #19410 /* ~I long for the day when my brothers and sisters will be back with us again.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #19411 /* ~I hate umber hulks. Hate 'em. Put them under the control of a drow like Malavon and they're three times as bad.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #19412 /* ~There's a fallen temple to Berronar towards the east in Lower Dorn's. No slaves are allowed in. Some say that the corrupted priests there have turned their followers into giant skeletons... and worse.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #19413 /* ~People keep on talking about how the fire giants and Maiden Ilmadia are taking apart the Great Forge—but the Great Forge is across the sea of fire. They already took that apart. What they're trying to do now is take apart the refinery portals. They purify the ore and allow elementals to cross into this world.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #19414 /* ~The only reason the umber hulks serve Malavon is because he feeds them ore and gems that *we* mine. He blinded a tribe of minotaurs to help the hulks guard his domes. The minotaur's sense of smell guides them towards intruders.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #19415 /* ~Some say that a failed paladin wanders the halls of Lower Dorn's, eternally searching for those responsible for the war between the elves and the dwarves.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #19416 /* ~Nym gets to our village by levitating up through that black hole. It's rumored that somewhere around here, there's a stash of potions and boots that can allow others to levitate...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #19417 /* ~Marketh is guarded by two men—brothers named Fleezum and Flozem. Fleezum does just about anything Marketh asks him to do. Flozem doesn't seem to care much about Marketh *or* his brother.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #19418 /* ~Malavon wasn't always a lieutenant of the mad priest. His predecessor was a human wizard in red robes. He's the one who created the orogs. Malavon tricked him, though, and transformed him into an umber hulk.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #19419 /* ~The priest in the bloody robes doesn't like it when his servants fail in their duties or behave erratically. That's why Ilmadia was sent to watch over the fire giants.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #19420 /* ~Stay away from Shikata, the salamander king. He might look like all the others, but he's far more powerful. I know a svirfneblin who tried to hit him with a rock. He was burned to ash before Shikata even reached him.~ */
  IF ~~ THEN EXIT
END
