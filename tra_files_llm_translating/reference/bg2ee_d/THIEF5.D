// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEF5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEF5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("TalkedToMaeVar","GLOBAL",0)
NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21693 /* ~Ach, what is it? Is there a fire? What's the trouble?~ */
  IF ~~ THEN REPLY #21694 /* ~Who are you?~ */ GOTO 1
  IF ~~ THEN REPLY #21695 /* ~I'm looking for Mae'Var.~ */ GOTO 2
  IF ~~ THEN REPLY #21696 /* ~No trouble. I'll leave you alone.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #21697 /* ~Me? Name's Gorvin. I don't suppose you have a bottle o' rotgut stored away in there somewhere, do you? Ahhh, I suppose not. Who are you, anyway?~ */
  IF ~~ THEN REPLY #21698 /* ~I'm <CHARNAME>. I was transferred here.~ */ GOTO 4
  IF ~~ THEN REPLY #21699 /* ~Never mind who I am.~ */ GOTO 5
  IF ~~ THEN REPLY #21700 /* ~I have to go. Excuse me.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 4.0 5.0
  SAY #21701 /* ~Well, he's gone down to the cellar, he has. Workin' on poor old Lin, he is. Mighty shame, that. Hmm. Gotta be a bottle 'round here somewheres.~ */
  IF ~~ THEN REPLY #21702 /* ~May I ask who you are?~ */ GOTO 1
  IF ~~ THEN REPLY #21703 /* ~Thanks, I'll be on my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.2 2.1 4.1 5.1
  SAY #21704 /* ~Well, I didn't miss ya before you talked to me, did I? Or did I? Terrible thing, losin' your memory. My medicine's gotta be here... I just had it, I'm sure...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #21705 /* ~Transferred, eh? Well, that was bloody quick, Lin not even bein' cold or nothin'. Ah well, good t' meet ya, <CHARNAME>.~ */
  IF ~~ THEN REPLY #21706 /* ~Could you tell me where Mae'Var is?~ */ GOTO 2
  IF ~~ THEN REPLY #21707 /* ~Yes, well, I'll be on my way.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #21708 /* ~Well, fine, be that way then. I ain't never cried no tears just 'cause someone wouldn't tell me their bloody name. What exactly do ya want, then?~ */
  IF ~~ THEN REPLY #21709 /* ~Where can I find Mae'Var?~ */ GOTO 2
  IF ~~ THEN REPLY #21710 /* ~Nothing. I'll be on my way.~ */ GOTO 3
END

IF WEIGHT #1 ~Global("TalkedToMaeVar","GLOBAL",1)
NumTimesTalkedTo(0)
~ THEN BEGIN 6 // from:
  SAY #21711 /* ~Name's Gorvin. Pleased to meet ya, I suppose. Don't s'pose you'd have a bit o' rotgut on ya, no? Ahhh, that's a bloody shame. Now, where's me coin bag gone...?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 7 // from:
  SAY #21712 /* ~I spent five silver on this here bottle, and the bloody thing's half washed with water? Crime, I tell ya! It's going t' bring this country t' ruin!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 8 // from:
  SAY #21713 /* ~Ach, ya wouldn't know a cure for a spot o' rheumy, now, would ya?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 11 10 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 9 // from:
  SAY #21714 /* ~I swear, one day 'at Mae'Var's going to put me on his bleedin' rack. I just knows it.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~RandomNum(4,1)
Global("ChurchJob","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #21715 /* ~Ya did a fine job on 'at there church job, kiddo. Never did care none for the bleedin' priests, 'cept maybe Father Delorin. Now that fella knew how to drink ya under the table, he did.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~RandomNum(4,1)
Global("EmbarlJob","GLOBAL",1)
~ THEN BEGIN 11 // from:
  SAY #21716 /* ~I can't believe Embarl up and did that. It just ain't good business. What are the bleedin' Shadow Thieves coming to these days?~ */
  IF ~~ THEN EXIT
END
