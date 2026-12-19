// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRPLE02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRPLE02~

IF ~Global("geniesgone","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #47348 /* ~Greetings to you, patron. I am Mistress Jeanne, proprietor of this pleasure tent. If you are intent on hiring a companion and taking advantage of our services... you have come at a poor time.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47349 /* ~The genies that have come to our poor town have deprived almost everyone of coin. I have had to send most of my girls away for lack of customers.~ */
  IF ~Global("wilfredgone","GLOBAL",1)~ THEN GOTO 2
  IF ~Global("wilfredgone","GLOBAL",0)~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #47350 /* ~*sigh* Perhaps something will be done about those creatures soon. You would expect that the mayor, Lord Logan, would do something.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #47351 /* ~All we have left is this... this Wilfred fellow. He claims to have killed a dragon, which is far from likely. My girl tells me the man is built like a pair of twigs and couldn't lift a sword, never mind wield one.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #47352 /* ~But he has coin, at least, unlike every other soul in this town. And he has hired my last girl, Annalynn, for his exclusive use. Sorry to disappoint.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #47353 /* ~My last girl, Annalynn, has requested a break now that that Wilfred fellow is finally gone... I can't thank you enough, by the way... so I shall have to see if I can find a replacement or two.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #47354 /* ~Until those genies are gone, however, I'm not sure any of the girls will even want to come back. Ah well. The life of a madam, hm?~ */
  IF ~~ THEN EXIT
END

IF ~Global("geniesgone","GLOBAL",1)~ THEN BEGIN 7 // from:
  SAY #47355 /* ~I understand that I have you to thank for the lack of the genie yoke upon this town. That is good. Already, I have had inquiries from customers who wish to return.~ */
  IF ~Global("wilfredgone","GLOBAL",0)~ THEN GOTO 8
  IF ~Global("wilfredgone","GLOBAL",1)~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #47356 /* ~I shall have to contact my girls and see how many of them are willing to return. That Wilfred fellow... I don't know how poor Annalynn suffers the dolt... has hired my last girl exclusively.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.0
  SAY #47357 /* ~But at least there is a chance now for my tent to return to its proper state of business. Thank you, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1
  SAY #47358 /* ~I shall have to contact my former girls and see if any will return. In Trademeet, you have to be fair, you know... poor Annalynn asked for time off after that Wilfred fellow finally left, and I granted it to her.~ */
  IF ~~ THEN GOTO 9
END
