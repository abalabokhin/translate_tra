// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BARSAIL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BARSAIL1~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #28453 /* ~"Ohhhh, I wish I was a madcap boy again!
 I'd sail the Inner Sea;
 I'd go to Starmantle and Mordulkin—
 on the water I'd be freeee!"~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #28458 /* ~"I'll find my destiny in Waterdeep... 
 You know there's magic in the air... 
 And people everywhere... 
 The city women are so fair...~ */
  IF ~~ THEN GOTO 5
END

IF ~RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #28460 /* ~"You can sail out to the Moonshaes, my love;
 You can search in the forests there.
 You can climb the mountains of Moonshae, my love;
 You can look most everywhere.~ */
  IF ~~ THEN GOTO 6
END

IF ~RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #28464 /* ~"You can sail the Sea of Swords, my Johnny,
 you can sail it quick and bare!
 You can sail the Sea of Swords, my Johnny,
 until the pirates see you there!"~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #28469 /* ~"Oh, Ilmater, you'll come and save me, right?
 You'll come and save me soon?
 Because Umberlee has come now for me
 In the form of a monsoon!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #28473 /* ~ I'll find my destiny in Waterdeep... 
 The city walls are so high... 
 The smoke clouds o'er the sky... 
 It'd be a shame to say goodbye..."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #28474 /* ~ When you sail out to the Moonshaes, my love,
 You can search Caer Corwell, too.
 You can walk the beaches of Moonshae, my love,
 Search forever under skies so blue."~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.0
  SAY #28475 /* ~ I've prayed hard to you, oh, Ilmater—
 take pity on my soul!
 I may be nothing but a drunken sailor,
 But I'd sure like to go home whole!"~ */
  IF ~~ THEN EXIT
END
