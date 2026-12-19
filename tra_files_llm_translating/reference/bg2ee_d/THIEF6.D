// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEF6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEF6~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
Global("TalkedToMaeVar","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21717 /* ~I don't recognize you. What do you want?~ */
  IF ~~ THEN REPLY #21718 /* ~I'm looking for Mae'Var, actually.~ */ GOTO 1
  IF ~~ THEN REPLY #21719 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21720 /* ~Nothing. I'll be on my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #21721 /* ~He's downstairs, doing what he loves best, of course. Heh... it's what he always does to unnerve newcomers. You'll be expected to go down there and speak to him while he does it, naturally.~ */
  IF ~~ THEN REPLY #21722 /* ~I see. And who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #21723 /* ~Thanks, I'll be on my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #21724 /* ~I'm Zyntris. And let's just get this straight now, so there's no mistaking it later, all right? I'm the senior cutpurse. Me... not nobody else. Try to slide in on me, and I'll stick ya. Got it?~ */
  IF ~~ THEN REPLY #21725 /* ~Er... sure. Can you tell me where I might find Mae'Var?~ */ GOTO 1
  IF ~CheckStatGT(LastTalkedToBy,15,36)
~ THEN REPLY #21726 /* ~Are you trying to threaten me?~ */ GOTO 4
  IF ~CheckStatLT(LastTalkedToBy,16,36)
~ THEN REPLY #21730 /* ~Are you trying to threaten me?~ */ GOTO 5
  IF ~~ THEN REPLY #21727 /* ~Fine, fine. I'll leave you alone.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1 2.3
  SAY #21728 /* ~Run down the road on fire for all I care.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #21729 /* ~Er... no, no. Of course not. Just tryin' to inform ya of the ranks, is all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #21731 /* ~I'll do more than that if ya gets a big head on me, got it? I ain't foolin' here.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(0)
Global("TalkedToMaeVar","GLOBAL",1)
~ THEN BEGIN 6 // from:
  SAY #21732 /* ~I'm Zyntris. Just so you're aware, I'm the senior cutpurse around here, right? Get too big for yer britches, and I stick ya... got it?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 7 // from:
  SAY #21733 /* ~Yeah, I just unloaded a major deal from some noble the other day. Easiest job I ever did, I tell ya.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 8 // from:
  SAY #21734 /* ~I hear Renal's been breathin' down Mae'Var's back. Don't know what the big deal is. I could take that Renal any day.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 9 // from:
  SAY #21735 /* ~That Edwin's so full of himself. I should show him who's boss, ya know?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(4,1)
Global("ChurchJob","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #21736 /* ~You did that church job, right? Aaah, easy one, that. I coulda done it in a snap.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~RandomNum(4,1)
Global("WizardJob","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #21737 /* ~I hear ya killed a Cowled Wizard. Yeah, I killed a few of 'em in my time, too. *sniff*~ */
  IF ~~ THEN EXIT
END
