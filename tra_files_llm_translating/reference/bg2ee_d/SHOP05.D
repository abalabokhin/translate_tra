// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHOP05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHOP05~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #16014 /* ~Greetings to thee, fair customer. Perter bids thee welcome to his shop and good fortune upon thy negotiations.~ */
  IF ~~ THEN REPLY #16015 /* ~What do you sell here?~ */ GOTO 2
  IF ~~ THEN REPLY #16016 /* ~Let me see what you have in stock.~ */ GOTO 3
  IF ~~ THEN REPLY #16017 /* ~I'm actually not interested in anything. Good day.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.1 4.1
  SAY #16018 /* ~Ah, 'tis a most dismal misfortune. Until next time, Perter bids thee farewell.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #16020 /* ~I am renowned for my quality fletching, and as a fair bowyer as well. Dost thou care to peruse my inventory of fine missile weapons?~ */
  IF ~~ THEN REPLY #16022 /* ~Certainly. Let me see what you have.~ */ GOTO 3
  IF ~~ THEN REPLY #16027 /* ~No, I'm not interested.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0 4.0
  SAY #16021 /* ~Excellent! Perter bids thee to take careful notice of his selection of finely fletched arrows on the far wall. Come, I will take thee through them.~ */
  IF ~~ THEN DO ~StartStore("shop05",LastTalkedToBy())
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16029 /* ~The sun shines upon me most readily to see thee once again, fair customer. Dost thou wish to see my selection once again?~ */
  IF ~~ THEN REPLY #16030 /* ~Yes, show me what you have in stock.~ */ GOTO 3
  IF ~~ THEN REPLY #16031 /* ~No, I'm not interested.~ */ GOTO 1
END
