// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DLWRUM.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DLWRUM~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #26632 /* ~Someone said the Dunn child, Hailee, saw a barbarian skulking around the edges of town. I swear that child's tall tales are going to catch up with her one day.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #26633 /* ~There's a wizard out on the Burial Isle. Some say he's going to raise all of the dead barbarians from their graves and send them to march on Lonelywood.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #26634 /* ~There's been talk of dark elves coming out near Bremen's Run. Someone better make sure those devils aren't headed this way.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #26635 /* ~Some wizard came through Bryn Shander last month and said that the reason why Maer Dualdon's so warm up here is because there's a pit to the Hells underneath it. Said it would turn into a lake of fire, he did.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #26636 /* ~I heard that the barbarians bury their dead with heaps of treasure. Some say that they believe they need it in the afterlife.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #26637 /* ~The daughter of the cooper, Hailee Dunn, has been no end of trouble lately—she's always running around town, spying on others.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #26638 /* ~The cooper, Tybald Dunn, is a good enough sort, but he works too hard. Still, getting caravan contracts around these parts is tough... unless you're the cartwright, Baldemar Thurlow.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #26639 /* ~Don't know if you've been to the temple of Waukeen in town—I always stop by to drop a few coins in to give my business a little boost.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #26640 /* ~Don't stray too far into the woods; there are things worse than bears and wolves in the shadows of the Lonely Wood.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #26641 /* ~I hear an expedition to scout out the barbarian camp by the dwarves ended in disaster. The only survivor, Roald Tunnelfist, is still in town, but I don't know for how much longer.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #26642 /* ~That merchant, Gallaway, is none too pleased about being trapped in Lonelywood, with the snow on one side and the barbarians on the other. No amount of drink seems able to loosen his temper.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #26643 /* ~I heard that evil gnomes in the Zhentarim have turned a giant squid into an airship—AND IT'S HEADED OUR WAY! Ha! I never get tired of that one.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #26644 /* ~I heard that the barbarian tribes have been spotted moving south towards Kelvin's Cairn. At first, I thought they were just rumors, but then I heard the battle drums rolling across the tundra like thunder.~ */
  IF ~~ THEN EXIT
END
