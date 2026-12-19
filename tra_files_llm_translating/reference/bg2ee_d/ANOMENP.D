// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ANOMENP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ANOMENP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #11 /* Triggers after states #: 6 2 5 23 22 21 19 18 16 15 9 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #23432 /* ~Our time together has been vile! When next we meet, it will not be under the guise of friendship!~ [ANOMENC6] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 7.1 12.0 13.1
  SAY #23434 /* ~I will go as you bid, but we have done well together and I should like to rejoin when you have changed your mind. I will await you at the Copper Coronet.~ */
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
~ THEN REPLY #49742 /* ~We'll meet you back at the Copper Coronet if we need your services again.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0406",1522,1662,0)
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
~ THEN REPLY #49743 /* ~You can't go there; just wait for us right here. We'll return when we require your services.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
~ EXIT
END

IF WEIGHT #9 /* Triggers after states #: 5 23 22 21 19 18 16 15 9 even though they appear after this state */
~Global("KickedOut","LOCALS",1)
OR(2)
!Global("AnomenHatesKeldorn","GLOBAL",1)
!InParty("Keldorn")~ THEN BEGIN 2 // from:
  SAY #23437 /* ~Shall we reform as a group? I would enjoy your company on the road once more.~ [ANOMENC4] */
  IF ~~ THEN REPLY #23439 /* ~Yes, Anomen, you complement the group nicely.~ */ GOTO 3
  IF ~~ THEN REPLY #23450 /* ~No, not at this time.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #23451 /* ~Good, I could not bear this place much longer.~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #23453 /* ~Then I shall wait here for now, but not indefinitely. This place grates on my nerves quite fiercely.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 23 22 21 19 18 16 15 9 even though they appear after this state */
~Global("SaerkPlot","GLOBAL",1)
Global("TalkedCor","GLOBAL",0)
GlobalLT("AnomenComplain","LOCALS",3)
!AreaCheck("AR1001")
~ THEN BEGIN 5 // from:
  SAY #31889 /* ~False friend! I am loath to think that I have lent my hand to your cause. I shall go to my father without you! Pray that our paths do not cross again!~ [ANOMENC5] */
  IF ~~ THEN DO ~SetGlobal("AnomenLeaveAngry","GLOBAL",1)
EscapeArea()~ EXIT
END

IF WEIGHT #10 /* Triggers after states #: 23 22 21 19 18 16 15 9 even though they appear after this state */
~Global("Pissed","LOCALS",1)
~ THEN BEGIN 6 // from:
  SAY #37526 /* ~Our time together has been vile! When next we meet, it will not be under the guise of friendship!~ [ANOMENC6] */
  IF ~~ THEN DO ~SetGlobal("AnomenLeaveAngry","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF WEIGHT #12 /* Triggers after states #: 23 22 21 19 18 16 15 9 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
~ THEN BEGIN 7 // from:
  SAY #48323 /* ~We must continue our travels.~ [ANOMENC8] */
  IF ~~ THEN REPLY #48324 /* ~Yes, let's get going, Anomen.~ */ GOTO 8
  IF ~~ THEN REPLY #48325 /* ~No, it would be better to split up for now.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #48327 /* ~Good. There is much left to do.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #0 ~Global("AnomenVampire","GLOBAL",5)
~ THEN BEGIN 9 // from:
  SAY #56600 /* ~You came to rescue me. I had not thought of myself worthy after suffering the taint of that vampire.~ [ANOMENC7] */
  IF ~~ THEN REPLY #56633 /* ~Do not think like that. You are worthy of the group... and you are worthy of me.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("AnomenVampire","GLOBAL",6)
~ SOLVED_JOURNAL #6542 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Anomen forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Anomen not only to life, but has removed the vampiric curse from him as well. ~ */ GOTO 10
  IF ~~ THEN REPLY #56634 /* ~And you would be right, but I felt obligated to save you anyway.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("AnomenVampire","GLOBAL",6)
~ SOLVED_JOURNAL #6542 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Anomen forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Anomen not only to life, but has removed the vampiric curse from him as well. ~ */ GOTO 12
  IF ~~ THEN REPLY #56635 /* ~I could not let you suffer such a fate. Not with that creature. I... prefer you here.~ */ DO ~EraseJournalEntry(32084)
EraseJournalEntry(32085)
EraseJournalEntry(16351)
EraseJournalEntry(7002)
EraseJournalEntry(3716)
EraseJournalEntry(5814)
EraseJournalEntry(16331)
EraseJournalEntry(11864)
EraseJournalEntry(3374)
EraseJournalEntry(3377)
EraseJournalEntry(3927)
EraseJournalEntry(15710)
EraseJournalEntry(6589)
SetGlobal("AnomenVampire","GLOBAL",6)
~ SOLVED_JOURNAL #6542 /* ~The final battle with Bodhi

While I had feared for some time that Bodhi's final revenge on me would be to take away Anomen forever, it seems that the information in the lorebook was right... Amaunator's idol has restored Anomen not only to life, but has removed the vampiric curse from him as well. ~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.2
  SAY #56637 /* ~It warms my heart to hear you say so. Know that I will never leave you again. This I swear, no matter what comes.~ */
  IF ~~ THEN REPLY #56641 /* ~I would have it no other way. Let's get out of here.~ */ GOTO 11
  IF ~~ THEN REPLY #56642 /* ~Eh, well, hold that thought. I do not have room for you currently.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #56644 /* ~My lady, I will follow wherever you lead.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.1 10.1
  SAY #56645 /* ~I see. Then I was mistaken in my judgment. I fear it is becoming a common condition for me. Very well then.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56646 /* ~I see. Very well, I resolve to no longer be a burden for your empty obligations. I have seen enough of that in my time already. Do you wish me to return to the group?~ */
  IF ~~ THEN REPLY #56647 /* ~Yes, and quit wasting time.~ */ GOTO 14
  IF ~~ THEN REPLY #56648 /* ~No, I will come for you later.~ */ GOTO 1
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #56649 /* ~Very well. I shall waste no more time on matters of little concern.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF WEIGHT #1 ~Global("KickedOut","LOCALS",1)
Global("AnomenHatesKeldorn","GLOBAL",1)
InParty("Keldorn")~ THEN BEGIN 15 // from:
  SAY #58596 /* ~I will not rejoin you, <CHARNAME>, until that infernally smug bastard Keldorn is no longer a part of your group!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("SaerkPlot","GLOBAL",1)
Global("TalkedCor","GLOBAL",0)
GlobalLT("AnomenComplain","LOCALS",3)
AreaCheck("AR1001")~ THEN BEGIN 16 // from:
  SAY #62107 /* ~We are here in my father's house already... surely you will not abandon me now!~ */
  IF ~~ THEN REPLY #62108 /* ~I'm afraid so. I've no time for this.~ */ GOTO 17
  IF ~~ THEN REPLY #62109 /* ~I suppose not.~ */ DO ~SetGlobal("AnomenLeaveAngry","GLOBAL",0)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #62110 /* ~Then leave. And do not return.~ */
  IF ~~ THEN DO ~SetGlobal("AnomenLeaveAngry","GLOBAL",1)~ EXIT
END

IF WEIGHT #3 ~Global("AnomenTrialOnOwn","GLOBAL",2)
Global("AnomenIsNotKnight","GLOBAL",1)
AreaCheck("AR0903")
OR(2)
Global("AnomenRomanceActive","GLOBAL",3)
Global("AnomenRomanceActive","GLOBAL",0)~ THEN BEGIN 18 // from:
  SAY #62112 /* ~Begone from my sight, cur. Your vile leadership brought me to this... I have failed my trial, thanks to you. I will have nothing further to do with you.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("AnomenTrialOnOwn","GLOBAL",2)
Global("AnomenIsKnight","GLOBAL",1)
AreaCheck("AR0903")
Global("KickedOut","LOCALS",0)
OR(2)
Global("AnomenRomanceActive","GLOBAL",3)
Global("AnomenRomanceActive","GLOBAL",0)~ THEN BEGIN 19 // from:
  SAY #62113 /* ~I have passed my test, <GABBER>. I can't imagine being happier! I am, ah, willing to rejoin you despite your abandonment of me... if you wish my company.~ */
  IF ~~ THEN REPLY #62114 /* ~Perhaps another time, Anomen.~ */ DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",3)
SetGlobal("KickedOut","LOCALS",1)~ GOTO 20
  IF ~~ THEN REPLY #62115 /* ~Certainly... I would be pleased to have you by my side.~ */ DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",3)
JoinParty()~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0 22.0
  SAY #62116 /* ~As you wish. I shall be here should you wish to return.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~Global("AnomenGoesTrial","GLOBAL",1)
Global("AnomenIsKnight","GLOBAL",0)
Global("AnomenIsNotKnight","GLOBAL",0)
Global("AnomenTrialOnOwn","GLOBAL",0)~ THEN BEGIN 21 // from:
  SAY #62117 /* ~So be it! If I must go to the High Hall, I will do so on my own! Thank you for nothing, <CHARNAME>. I could have used your support, but it seems I will have to do without!~ */
  IF ~~ THEN DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",1)
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR0903",1516,1235,9)~ EXIT
END

IF WEIGHT #6 ~Global("AnomenTrialOnOwn","GLOBAL",2)
Global("AnomenIsKnight","GLOBAL",1)
AreaCheck("AR0903")
Global("KickedOut","LOCALS",0)
OR(2)
Global("AnomenRomanceActive","GLOBAL",1)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 22 // from:
  SAY #62132 /* ~It is... it is good to see you again, <CHARNAME>. I have passed my test and am now a full knight of the Order, despite all my worries. I would be honored to travel with you again, my lady... if you would have me.~ */
  IF ~~ THEN REPLY #62133 /* ~Perhaps another time, Anomen.~ */ DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",3)
SetGlobal("KickedOut","LOCALS",1)~ GOTO 20
  IF ~~ THEN REPLY #62134 /* ~Certainly... I would be pleased to have you by my side.~ */ DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",3)
JoinParty()~ EXIT
END

IF WEIGHT #7 ~Global("AnomenTrialOnOwn","GLOBAL",2)
Global("AnomenIsNotKnight","GLOBAL",1)
AreaCheck("AR0903")
OR(2)
Global("AnomenRomanceActive","GLOBAL",1)
Global("AnomenRomanceActive","GLOBAL",2)~ THEN BEGIN 23 // from:
  SAY #62135 /* ~<CHARNAME>... my lady... the Order has refused me! Cast me out! CAST ME OUT! And all for killing the murderer Saerk! I cannot... please, my lady! Take me away from here!~ */
  IF ~~ THEN REPLY #62136 /* ~As you wish... join with me again, Anomen.~ */ DO ~SetGlobal("AnomenTrialOnOwn","GLOBAL",3)
JoinParty()~ EXIT
  IF ~~ THEN REPLY #62137 /* ~Forget it. I've no room for you.~ */ DO ~SetGlobal("AnomenRomanceActive","GLOBAL",3)~ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #62138 /* ~You've no...? I see. Then I am to be rejected both by my lady as well as the Order that I have slaved far too many years for. So be it. To the Nine Hells with you all!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
