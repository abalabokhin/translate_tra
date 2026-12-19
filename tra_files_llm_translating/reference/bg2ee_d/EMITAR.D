// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : EMITAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~EMITAR~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20279 /* ~Oh, yes indeed! It reminds me of my cousin, Tyllie Fleetknees, and the garden she had at the foot of a dryad tree in the Forest of Wyrms. I tell you, she went up expecting well-aerated soil, and did she get a surprise! Oh, yes indeed! Why, I remember it like it was burned into my memory with a flaming stick, which was very close to the truth, actually...~ [JANJAN61] */
  IF ~~ THEN REPLY #20280 /* ~Jan.~ */ GOTO 1
  IF ~~ THEN REPLY #20282 /* ~Er... yes?~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20287 /* ~Not now.~ */
  IF ~~ THEN REPLY #20293 /* ~Ahh... of course.~ */ GOTO 2
  IF ~~ THEN REPLY #20296 /* ~Ah, my beast, you have led them here nicely...~ [KALAH02] */ GOTO 3
  IF ~~ THEN REPLY #20301 /* ~Well done, my friend! Truly, I doubted that you would survive to meet me. Welcome to my domain. I regret that my hospitality will result in your deaths. ~ [KALAH03] */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 5.0
  SAY #20298 /* ~Hahaha, you're not what? You're not my BEAST? Oh, but you are, all of you are, don't you see?~ [KALAH08] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20311 /* ~Anomen refuses to take revenge for his sister's murder

After being told of the death of Anomen's sister, we went to his father's estate. Lord Cor proved a bitter man, demanding that Anomen kill the supposed murderer, a merchant named Saerk who is also a rival of Cor's. Anomen refused, and his father threw him out for disobeying. We went to the magistrate Bylanna, but there is insufficient evidence to implicate Saerk or anyone else. I urged Anomen to forget the incident. Anomen is bitter and sad, but agreed to put this matter, and his father, behind him for now.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 5.1
  SAY #20300 /* ~Yes, it's a regular three-ring circus, isn't it, my beasts? Now go ahead and tear each other apart!~ [KALAH09] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2 5.2
  SAY #20302 /* ~At them, my shadows! If they be fools, my other beasts shall strike them down! If not, the task shall fall to you, my shades. The circus now truly begins!~ [KALAH10] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1
  SAY #20306 /* ~If you attack the illusions, you'll have acknowledged them, and then their damage will become real to you.~ */
  IF ~~ THEN REPLY #20308 /* ~Uncle Quayle, you're okay!~ [AERIEB6] */ GOTO 2
  IF ~~ THEN REPLY #20309 /* ~Ha! I knew Kalah would trip over himself eventually. I'm just pleased he despised me enough to play with me rather than dispose of me like some of the others!~ */ GOTO 3
  IF ~~ THEN REPLY #20310 /* ~I... I think you need to find out, my dear. I've taught you everything I can. It's time, Aerie... time for you to learn the rest on your own.~ */ GOTO 4
END
