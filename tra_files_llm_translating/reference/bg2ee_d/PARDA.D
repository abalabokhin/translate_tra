// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PARDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PARDA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20363 /* ~Only in depression. Yes, I remember those parables in Alaundo's prophecies as well. Be sorry for your loss, but be grateful for what you have.~ */
  IF ~~ THEN REPLY #20368 /* ~And what you still have. Wise words. From Alaundo, are they not? Thank you for the reminder.~ */ GOTO 1
  IF ~~ THEN REPLY #20369 /* ~Well, we have the whole of Amn around us. What course shall we take?~ [JAHEIR71] */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20370 /* ~That sounds like a loaded question if I ever heard one.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20371 /* ~Helping Tiris in Trademeet

Even though Rejiek Hidesman and his fellow skin dancer, Darsidian, were dead, I still had to inform Tiris that Raissa was dead as well. He left, dejected, to tell her parents. Not all quests have perfectly happy endings.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20372 /* ~Wherever the trail of gold leads us. I lost much in my capture, and I will not leave poor.~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #20371 /* ~Helping Tiris in Trademeet

Even though Rejiek Hidesman and his fellow skin dancer, Darsidian, were dead, I still had to inform Tiris that Raissa was dead as well. He left, dejected, to tell her parents. Not all quests have perfectly happy endings.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #20375 /* ~Are you asking for a geographical or moral answer?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #20601 /* ~Why would you want to go there?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
