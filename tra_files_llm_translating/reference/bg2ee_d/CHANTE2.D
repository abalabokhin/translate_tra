// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHANTE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHANTE2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20404 /* ~I do not wish to alarm, but always remember what you are, and that you may be tested from time to time. I feel it is my job to warn against such things.~ */
  IF ~~ THEN REPLY #20406 /* ~How the hell should I know? ~ */ GOTO 1
  IF ~~ THEN REPLY #20407 /* ~Hmm, I don't rightly know. I'm taking suggestions.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20411 /* ~Don't snap at me, mister. I thought simply you might have a plan of sorts. Obviously, I was mistaken.~ */
  IF ~~ THEN REPLY #20422 /* ~Stow it, Jaheira. ~ */ DO ~EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #20424 /* ~Agreed, though we have all suffered much and the mood may change. I will try to be civil by your side. ~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #20429 /* ~Jaheira, you scared the hell out of me. I thought we were under attack. ~ */
  IF ~~ THEN REPLY #20431 /* ~No, there is something very wrong. I... I have been having nightmares, and when I wake, it is still there. Khalid... I thought I was stronger than this.~ */ GOTO 3
  IF ~~ THEN REPLY #20437 /* ~And you can still do nothing. Move on; he is not coming back.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #20439 /* ~None of us can affect the past, Jaheira. ~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20453 /* ~The hunt for Valygar Corthala

The clerk, Llarsh, mentioned that the Corthala family owns land in the Umar Hills.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #20447 /* ~Yes, well, we should be going. I am fine now. Thank you. ~ */
  IF ~~ THEN REPLY #20448 /* ~*sigh* It has been some time since I have been this far south. I recall seeing Gorion here some years ago. He was a bit out of place away from his books, but...~ [JAHEIR74] */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #20449 /* ~Not at all. Memories serve us well.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20452 /* ~Helping Tiris in Trademeet

I told Tiris the bad news, that I could not help Raissa in her current situation. For all that she was saved from Rejiek Hidesman and the other skin dancer, Darsidian, she had been turned into one herself. Tiris left to try and do something on his own, for all that was worth.~ */ EXIT
END
