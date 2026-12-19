// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LOWLGU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LOWLGU~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 6 5 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #1573 /* ~Interesting. Actively turning on an employer is bad for the reputation, though justifiable to those who know Ployer. Hmmm... 2,000 gold, nonnegotiable.~ */
  IF ~~ THEN REPLY #1578 /* ~It has been a pleasure helping you. We will, of course, ask that you do not speak of this. It would be... unfortunate.~ */ GOTO 1
  IF ~~ THEN REPLY #1579 /* ~What can I be getting for you? A little treat for the road perhaps? A room for the night?~ */ GOTO 2
  IF ~~ THEN REPLY #1580 /* ~What kind of information might that be? I keep out o' politics, I don't get in people's affairs, and I don't cause trouble, so ask questions with that in mind.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #1574 /* ~You may ask what guarantees you have that we will not turn on you in a likewise fashion... there is no guarantee but our dislike for Ployer.~ */
  IF ~~ THEN DO ~TakePartyGold(6)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1575 /* ~A bit too rich for my blood, I'm afraid. What was that original offer again?~ */
  IF ~~ THEN REPLY #1581 /* ~It will serve adequately. I look forward to... not... working with you or Mister Ployer again. Good day.~ */ GOTO 1
  IF ~~ THEN REPLY #1582 /* ~I do not have enough gold for this. Would you consider doing it for free? ~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #1576 /* ~You have yourself a deal! It will be worthwhile to see the look on his face!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #1577 /* ~No, I think I am through with this. I do not trust you to honor our deal.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6291 /* ~Two can keep a secret if one is dead! Prepare for the final judgment!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 6 // from:
  SAY #9188 /* ~I have seen your fingers, and they are as fast as your tongue! What you don't want to buy, you can always steal!~ */
  IF ~~ THEN EXIT
END
