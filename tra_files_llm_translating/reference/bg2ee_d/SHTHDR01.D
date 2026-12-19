// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHTHDR01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHTHDR01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 0 // from:
  SAY #31970 /* ~ 'Ere then, move along now. This place ain't open to simple gawking. Don't make me says it more than once. ~ */
  IF ~~ THEN REPLY #32010 /* ~I am with <CHARNAME>, and your new guild<PRO_MASTERMISTRESS> will not like this greeting!~ */ GOTO 1
  IF ~~ THEN REPLY #32011 /* ~I am sorry. We were told by Renal to come here. Is there a problem?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #32012 /* ~You're with <CHARNAME>? Well, send the danged fool over then. I needs to see <PRO_HIMHER> before I lets you in.~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(0)
~ EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 2 // from:
  SAY #32013 /* ~Get going. I ain't letting any common gutterskunks in here. This place ain't for you.~ */
  IF ~~ THEN REPLY #32014 /* ~I think you should stand aside! I am your new guild<PRO_MASTERMISTRESS>!~ */ GOTO 3
  IF ~~ THEN REPLY #32015 /* ~Renal told me to come here as the new guild<PRO_MASTERMISTRESS>. Is there a problem?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #32016 /* ~Begging your pardon, <PRO_SIRMAAM>. I meant nothing. I am simply told to guard the doors. Please, pay me no mind and enter as you wish.~ */
  IF ~~ THEN REPLY #32017 /* ~Do not let it happen again!~ */ GOTO 4
  IF ~~ THEN REPLY #32018 /* ~You are just doing your job. Keep up the good work.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #32020 /* ~Yes, <PRO_SIRMAAM>, I will be more careful in future.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #32021 /* ~Aw, I tries me best, <PRO_SIRMAAM>. I tries me best.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 11 9 8 even though they appear after this state */
~InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 6 // from:
  SAY #32026 /* ~Good to be seeing you again, <CHARNAME>. Go as you please, of course.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 11 9 8 even though they appear after this state */
~!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 7 // from:
  SAY #32030 /* ~I's been keeping up of <CHARNAME>'s friends, so's I knows you are okay. In you go, if you like.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("PGFailed","GLOBAL",1)
~ THEN BEGIN 8 // from:
  SAY #32033 /* ~Shame about the guild, it is. Never got a chance to grow none. Shame it is.~ */
  IF ~~ THEN DO ~EraseJournalEntry(55542)
~ EXIT
END

IF WEIGHT #3 ~Global("LathanPlot","GLOBAL",1)
Global("TalkedToBrannel1","LOCALS",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 9 // from:
  SAY #33028 /* ~Sorry about letting in that Ama lady, boss. She just barged right past, and I didn't want to bounce her because of that signet she was carrying.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToBrannel1","LOCALS",1)
~ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #33029 /* ~Funny thing is, I got a brother out in Esmeltaran that smuggles the odd turnip, and he never mentioned any Shadowmaster named Ama. Ain't the thing you talk about in public, I guess.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~Global("LathanPlot","GLOBAL",2)
Global("TalkedToBrannel2","LOCALS",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 11 // from:
  SAY #33040 /* ~Hey there, <CHARNAME>, I heard about your dust-up in the promenade. Nice work. I knew something was up.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToBrannel2","LOCALS",1)
~ EXIT
END
