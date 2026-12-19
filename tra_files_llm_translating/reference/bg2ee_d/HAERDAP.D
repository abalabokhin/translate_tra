// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAERDAP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAERDAP~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #37533 /* ~If that's what you wish to do, my raven, I'll not be one to cause dissent. This sparrow can find other diversions to please his eye.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #37534 /* ~If you have the need of me again, you'll find me at the Five Flagons inn, where the playhouse once was... or not, as the whim takes me. Farewell, my wandering raven!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
SetGlobal("Happy","LOCALS",1)
EscapeAreaMove("AR0510",1430,311,2)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #37535 /* ~Treat our kinship as if it never was... for we'll not see one another again. This sparrow flies... farewell or not, I do not care.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #37536 /* ~Aye, I expected this... and verily I am half glad that the time has come for our parting, my sour raven. I tire of your antics and would be done with them.~ */
  IF ~~ THEN GOTO 2
END

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
HappinessLT(Myself,-299)
Global("RaelisHasGem","GLOBAL",1)~ THEN BEGIN 4 // from:
  SAY #37537 /* ~I've witnessed enough of your crass behavior, my raven, and my interest has waned. Another day, perhaps!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 13.1
  SAY #37538 /* ~I've things to do on my own, truly enough... if you fancy to speak to me again, I might be in the Five Flagons Inn. Or not, as the muse takes me.~ */
  IF ~!AreaCheck("AR0601")
!AreaCheck("AR0602")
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
!Global("Playhouse","GLOBAL",1)~ THEN REPLY #49761 /* ~Okay... we might meet you there at a later date.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0509",405,330,14)~ EXIT
  IF ~!AreaCheck("AR0601")
!AreaCheck("AR0602")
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
Global("Playhouse","GLOBAL",1)~ THEN REPLY #61298 /* ~Okay... we might meet you there at a later date.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
EscapeAreaMove("AR0522",405,330,14)~ EXIT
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
~ THEN REPLY #49762 /* ~That's impossible. Why don't you just wait here, and we'll come back for you later?~ */ DO ~SetGlobal("KickedOut","LOCALS",1)~ EXIT
END

IF WEIGHT #0 ~Global("KickedOut","LOCALS",1)
~ THEN BEGIN 6 // from:
  SAY #37539 /* ~I see my wandering raven has come to light once again on the sparrow's perch! A greeting to you, <CHARNAME>. Have you business with this Doomguard-born?~ [HAERDA90] */
  IF ~Global("Happy","LOCALS",1)
~ THEN REPLY #37540 /* ~I would like you to join us again, Haer'Dalis.~ */ GOTO 7
  IF ~Global("Happy","LOCALS",0)
~ THEN REPLY #37543 /* ~I need your help, Haer'Dalis.~ */ GOTO 8
  IF ~Global("Happy","LOCALS",0)
~ THEN REPLY #37541 /* ~I'm sorry for what happened before... will you join me again, Haer'Dalis?~ */ GOTO 9
  IF ~~ THEN REPLY #37542 /* ~No, just saying hello.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 6.0 13.0
  SAY #37544 /* ~Aye... the raven and the sparrow together! It will be good to voyage with you, <CHARNAME>!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #37545 /* ~Aye, but 'tis always such. Nay, I have other things more pleasant than traveling with one such as you. Find another, my raven.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #37546 /* ~Mmmm... very well, <CHARNAME>. Let it not be said that this actor has no heart. I can forgive... and besides, it is exciting to voyage with you. Let us go, then, my raven!~ */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.3
  SAY #37547 /* ~Aye, and greetings to you too. I have business to attend to, however... and I suspect so do you. 'Til we meet again, my raven.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 13 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
PartyHasItem("MISC6X")
!GlobalGT("RaelisHasGem","GLOBAL",0)~ THEN BEGIN 11 // from:
  SAY #37860 /* ~Aye, then. 'Tis as if you knew me not. Yon gem still needs delivering, so it looks like I shall deliver it myself.~ [HAERDA93] */
  IF ~~ THEN DO ~TakePartyItem("misc6x")
SetGlobal("HaerDalisGemQuest","GLOBAL",20)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 13 even though they appear after this state */
~Global("KickedOut","LOCALS",0)
!PartyHasItem("MISC6X")
!GlobalGT("RaelisHasGem","GLOBAL",0)~ THEN BEGIN 12 // from:
  SAY #37862 /* ~Aye, then, I shall go. But the gem I mentioned still needs taking from Mekrath's lair. I shall await your arrival at the playhouse beneath the Five Flagons Inn... bring the gem there, I beg of you!~ [HAERDA94] */
  IF ~~ THEN DO ~SetGlobal("HaerDalisGemQuest","GLOBAL",0)
SetGlobal("HaerDalisMove","GLOBAL",1)
SetDialogue("haerda")
EscapeAreaMove("AR0510",1430,311,10)~ EXIT
END

IF WEIGHT #2 ~Global("KickedOut","LOCALS",0)
GlobalGT("RaelisHasGem","GLOBAL",0)
~ THEN BEGIN 13 // from:
  SAY #48008 /* ~*sigh* Well, the question to be asked is whether we allow entropy to rend the group asunder? Is it time to move on?~ [HAERDA92] */
  IF ~~ THEN REPLY #48009 /* ~No, stay with the group, please.~ */ GOTO 7
  IF ~~ THEN REPLY #48010 /* ~Yes, it is time for us to go separate ways.~ */ GOTO 5
END

IF ~~ THEN BEGIN 14 // from:
  SAY #178 /* ~Miss Raelis... I... I cannot come with you. Not this time.~ [HAERDA89] */
  IF ~~ THEN DO ~AddXPObject(Myself,44000)
~ EXTERN ~RAELIS~ 18
END

IF ~~ THEN BEGIN 15 // from:
  SAY #180 /* ~I wish I could, Raelis, but I am just another moth come too close to your flame. To love you is to smother that flame in my own death. I shall not do it.~ */
  IF ~~ THEN EXTERN ~RAELIS~ 19
END

IF ~~ THEN BEGIN 16 // from:
  SAY #191 /* ~I know, Miss Raelis. You'll have my heart forever, but I must do as I must. Perhaps <CHARNAME> will let me travel with <PRO_HIMHER> for a time, but the Prime beckons this sparrow regardless.~ */
  IF ~  Class(Player1,BARD_ALL)
~ THEN EXTERN ~RAELIS~ 59
  IF ~  !Class(Player1,BARD_ALL)
~ THEN EXTERN ~RAELIS~ 21
END
