// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KHELLOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KHELLOR~

IF ~Gender(Player1,MALE)~ THEN BEGIN 0 // from:
  SAY #1750 /* ~Please, sire, I have words you must hear that are for you alone.~ */
  IF ~~ THEN GOTO 2
END

IF ~Gender(Player1,FEMALE)~ THEN BEGIN 1 // from:
  SAY #1751 /* ~Please, ma'am, I have something I wish to say, and none must overhear.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #1752 /* ~I saw what happened, and I share your helplessness. Any complaints about Officer Roenall must first go THROUGH him, so you can imagine how many get through.~ */
  IF ~~ THEN REPLY #1753 /* ~Yes, yes, you have expressed your sympathy. Now what is it you actually want?~ */ GOTO 3
  IF ~~ THEN REPLY #1754 /* ~Thanks for the happy thought. I feel much better now. Leave me alone, fool.~ */ GOTO 4
  IF ~~ THEN REPLY #1755 /* ~Have you something that can help? I am not in the mood for conversation.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #1756 /* ~This did not come from me, for if my indiscretion against Isaea were to get out, I should be thrown from the military. There is one way you can get to him. ~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #1757 /* ~I hold you no grudge for your manner. Isaea is good at provoking empty rage in those with no path to vent. But I know a way to get back at him.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #1758 /* ~Of course, I shall be brief. You may feel better afterwards though... I know a way to get back at Isaea, one that will hurt him deeply.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 4.0 5.0
  SAY #1759 /* ~Isaea is quite corrupt and more than willing to exercise his power. You are not monitored as we, so you can do something that I or another guard cannot. ~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #1760 /* ~Look to the docks and a man named Barg. Examine him and what he does, and you are sure to see what I mean. ~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 10.0
  SAY #1821 /* ~I must go. Think on what I've said, and bring anything you learn to Corgeig Axehand in the Government District main building. He is Isaea's commander.~ */
  IF ~~ THEN DO ~SetGlobal("SpawnBarg","GLOBAL",1)
EscapeArea()~ UNSOLVED_JOURNAL #23547 /* ~Nalia abducted by Isaea Roenall

A soldier named Khellor told me of how I might be able to expose Isaea's corruption and secure Nalia's release. A contact of Isaea's is named Barg and can be located at the docks in the Docks District. He also said I might look into Isaea's records at his home just northwest of the government building in the Government District. Anything I find I should report to Isaea's commander, Corgeig, who can be found in the government building itself.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.0
  SAY #46208 /* ~You might also wish to pry into his personal records. They may reveal something of his fondness for gems. ~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 12.0
  SAY #46209 /* ~I cannot tell you more. They will question me if we are seen together. Remember—Isaea values his name over all else. Sully that and his life is in your hands.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #46234 /* ~I did not tell you this... and I certainly did not say his records are in his home northwest of the main government building in the Government District. ~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #61439 /* ~Should anyone ask, I also wasn't the one who arranged to have the door to Isaea's estate unbarred.~ */
  IF ~~ THEN GOTO 10
END
