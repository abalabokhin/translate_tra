// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICONIP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICONIP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from: 2.1 7.1 12.0
  SAY #33986 /* ~So be it. It has been amusing to travel with you. If you have further need of me, you can find me in the Graveyard District of Athkatla... away from murderous rivvil eyes.~ */
  IF ~!AreaCheck("AR0602")
!AreaCheck("AR0603")
!AreaCheck("AR0410")
!AreaCheck("AR0411")
!AreaCheck("AR0412")
!AreaCheck("AR0413")
!AreaCheck("AR0414")
!AreaCheck("AR1512")
!AreaCheck("AR1513")
!AreaCheck("AR1514")
!AreaCheck("AR1515")
!AreaCheck("AR1516")
!AreaCheck("AR1501")
!AreaCheck("AR1502")
!AreaCheck("AR1503")
!AreaCheck("AR1504")
!AreaCheck("AR1505")
!AreaCheck("AR1506")
!AreaCheck("AR1507")
!AreaCheck("AR1508")
!AreaCheck("AR1509")
!AreaCheck("AR1510")
!AreaCheck("AR1511")
!AreaCheck("AR2100")
!AreaCheck("AR2101")
!AreaCheck("AR2102")
!AreaCheck("AR2200")
!AreaCheck("AR2202")
!AreaCheck("AR2203")
!AreaCheck("AR2204")
!AreaCheck("AR2205")
!AreaCheck("AR2206")
!AreaCheck("AR2207")
!AreaCheck("AR2208")
!AreaCheck("AR2209")
!AreaCheck("AR2210")
!AreaCheck("AR2300")
!AreaCheck("AR2400")
!AreaCheck("AR2401")
!AreaCheck("AR2402")
!AreaCheck("AR2900")
!AreaCheck("AR2901")
!AreaCheck("AR2902")
!AreaCheck("AR2903")
!AreaCheck("AR2904")
!AreaCheck("AR2905")
!AreaCheck("AR2906")
~ THEN REPLY #49753 /* ~We'll meet you at the graveyard if we need your services again.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0800",496,1090,14)
~ EXIT
  IF ~!AreaCheck("AR0301")
!AreaCheck("AR0302")
!AreaCheck("AR0303")
!AreaCheck("AR0304")
!AreaCheck("AR0305")
!AreaCheck("AR0306")
!AreaCheck("AR0307")
!AreaCheck("AR0509")
!AreaCheck("AR0510")
!AreaCheck("AR0511")
!AreaCheck("AR1102")
!AreaCheck("AR1107")
!AreaCheck("AR0801")
!AreaCheck("AR0803")
!AreaCheck("AR1300")
!AreaCheck("AR1301")
!AreaCheck("AR1302")
!AreaCheck("AR1303")
!AreaCheck("AR0604")
!AreaCheck("AR0605")
!AreaCheck("AR0606")
!InWatchersKeep()
~ THEN REPLY #49754 /* ~Just wait here, Viconia. If we need you again, we'll come back for you.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 4 6 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
OR(2)
HappinessLT(Myself,-299)
Global("Left","LOCALS",1)
~ THEN BEGIN 1 // from: 4.2
  SAY #33987 /* ~Tch! I am through with your worthless, cowardly presence as it is! Oloth plynn dos, you worthless excuse for an abbil. If we meet again, it will be in battle, I assure you!~ [VICONIC1] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 6 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
~ THEN BEGIN 2 // from:
  SAY #48343 /* ~Do we continue? Or are we through with each other?~ [VICONIC2] */
  IF ~~ THEN REPLY #48344 /* ~We go on as before. Let's go.~ */ GOTO 3
  IF ~~ THEN REPLY #48345 /* ~It is time that we took separate paths.~ */ GOTO 0
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0 7.0
  SAY #48346 /* ~Good. There are few other people that would welcome me as you do.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~Global("KickedOut","LOCALS",1)~ THEN BEGIN 4 // from:
  SAY #48696 /* ~I'm happy that you've returned. Shall I rejoin you now?~ [VICONIB8] */
  IF ~~ THEN REPLY #48697 /* ~I would be happy to have you in my party.~ */ GOTO 3
  IF ~~ THEN REPLY #48698 /* ~Not at this time. You are safe enough here. I will return if I need you.~ */ GOTO 5
  IF ~~ THEN REPLY #48701 /* ~To the Hells with you, drow! I would not sully myself with your presence!~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #48702 /* ~So be it. I expected nothing else.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("ViconiaVampire","GLOBAL",5)
~ THEN BEGIN 6 // from:
  SAY #56601 /* ~You have... you have saved me, freed my spirit from a most foul contamination. I am in your debt.~ [VICONIB9] */
  IF ~~ THEN REPLY #56602 /* ~No, I am in *your* debt. You restored my spirit with your beguiling ways long ago.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
SetGlobal("ViconiaVampire","GLOBAL",6)
~ SOLVED_JOURNAL #7122 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Viconia forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Viconia not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 8
  IF ~~ THEN REPLY #56603 /* ~Your weakness nearly cost us all our lives. I trust this will not happen again.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
SetGlobal("ViconiaVampire","GLOBAL",6)
~ UNSOLVED_JOURNAL #7122 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Viconia forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Viconia not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 7
  IF ~~ THEN REPLY #56604 /* ~As well you should be, but I will not hold that over you. I only wish that you return to me.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
SetGlobal("ViconiaVampire","GLOBAL",6)
~ SOLVED_JOURNAL #7122 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Viconia forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Viconia not only to life, but has removed the vampiric curse from her as well. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #56606 /* ~I see. No, rest assured that it will not. So, do we travel as before, or do we go our separate ways? Your manner does not welcome my return.~ */
  IF ~~ THEN REPLY #56607 /* ~Yes, get back in the group and let's go.~ */ GOTO 3
  IF ~~ THEN REPLY #56608 /* ~No, I do not need you just yet. ~ */ GOTO 0
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #56609 /* ~Your fanciful tongue speaks like an elf's; your words flow like curdling milk. Still, I am... most glad to be returning to your company, <CHARNAME>.~ */
  IF ~~ THEN REPLY #56610 /* ~And I am more than happy to have you return. Come, rejoin with me, and we will see this quest through to its end together.~ */ GOTO 13
  IF ~~ THEN REPLY #56611 /* ~Yes, well... as much as I regret to say it... I do not need you right now.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #56612 /* ~I welcome the invitation. No doubt you have missed my discipline. Thank you, <CHARNAME>. I...~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #56613 /* ~I missed your company.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #56614 /* ~Well, shall we go then?~ */
  IF ~~ THEN REPLY #56615 /* ~Yes, Viconia. Welcome back.~ */ GOTO 13
  IF ~~ THEN REPLY #56616 /* ~No... I do not have need of you in the group right now. I am sorry.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 8.1 11.1
  SAY #56621 /* ~You... do not. I see.~ */
  IF ~~ THEN GOTO 0
END

IF ~~ THEN BEGIN 13 // from: 8.0 11.0
  SAY #56622 /* ~I do not often express such feelings, but I must say that... I would not wish to be parted from you again.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
