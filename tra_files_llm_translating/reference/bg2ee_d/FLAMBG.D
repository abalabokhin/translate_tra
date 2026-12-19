// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FLAMBG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FLAMBG~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 5 7 6 even though they appear after this state */
~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #1519 /* ~Enough of that, we've things to do and I've no more time to waste on this. Let's go.~ */
  IF ~~ THEN REPLY #1524 /* ~Good riddance. It was years overdue. Most of his ilk in my past suffered a more final version of Harper justice. Let us go; I have sat about too long.~ */ GOTO 1
  IF ~~ THEN REPLY #1525 /* ~The mages with him wore odd colors that might be traceable. Ask at the government building, as all magic is regulated in Athkatla. If they will talk...~ */ GOTO 2
  IF ~~ THEN REPLY #1526 /* ~Excuse... you may call me Terrece. I know of whom you seek, the mages in black and green? What is your business with my fellows? We are... available for hire.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #1520 /* ~Dead and gone. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #1521 /* ~Indeed. I am glad to be rid of his foul curse. Odd bit of magic that. Onward then. I am fit for travel.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #1522 /* ~I am, I am. With luck, we shall not meet the like of him again. With luck.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1523 /* ~There is no need to get excited. I am sorry to have caused such trouble. I shall just die outright in the future. Do not say a word. Let us go.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 6 even though they appear after this state */
~Global("Chapter","GLOBAL",7)
~ THEN BEGIN 5 // from:
  SAY #6926 /* ~As Garren had said, he was once lord of these lands. Perhaps he has contacts of use. He must know something of this Lord Jierdan who seems to have set up the demise of our honor.~ */
  IF ~~ THEN DO ~Enemy()
~ JOURNAL #6933 /* ~Inside the drow city

I have acquired the svirfneblin patrol leader's helmet peacefully... and the drow need never know the difference. All I need to do now is return to Phaere in the Ust Natha tavern before she grows impatient.~ */ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #6928 /* ~Slay Living~ */
  IF ~~ THEN JOURNAL #6934 /* ~Getting inside the asylum

I got inside the guild house through the hiring of one of the courtesans... and at their hue and cry, the entire guild has been roused. Time to fight.~ */ EXIT
END

IF WEIGHT #1 ~~ THEN BEGIN 7 // from:
  SAY #9005 /* ~As you will. I am WORTHY!~ */
  IF ~~ THEN EXIT
END
