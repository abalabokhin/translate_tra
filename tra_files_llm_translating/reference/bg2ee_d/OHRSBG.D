// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSBG.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSBG~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82674 /* ~Who goes there?~ */
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82675 /* ~I am <CHARNAME>.~ */ EXTERN ~RASAA25J~ 198
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82675 /* ~I am <CHARNAME>.~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82676 /* ~You don't recognize me? I'm hurt.~ */ EXTERN ~RASAA25J~ 200
  IF ~  !IfValidForPartyDialogue("rasaad")
~ THEN REPLY #82676 /* ~You don't recognize me? I'm hurt.~ */ GOTO 2
  IF ~~ THEN REPLY #82677 /* ~I'd tell you my name, but you're about to die and I'd rather not waste my breath.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #82679 /* ~Bashir? Here? Are you mad, man?~ */
  IF ~~ THEN DO ~AddJournalEntry(93957,INFO)
Enemy()
Shout(151)
~ EXTERN ~RASAA25J~ 199
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN DO ~AddJournalEntry(93957,INFO)
Enemy()
Shout(151)
~ EXTERN ~MINSC25J~ 16
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3
  SAY #82683 /* ~It doesn't matter. Whoever you are, you're not welcome here. Begone.~ */
  IF ~~ THEN REPLY #82684 /* ~Is that your last word? Are you sure there's no compromise to be made here?~ */ GOTO 6
  IF ~~ THEN REPLY #82685 /* ~But I've come all this way...~ */ GOTO 3
  IF ~~ THEN REPLY #82686 /* ~I'm not welcome here? I know some dwarves that would likely say the same of you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #82687 /* ~You'll go nowhere else ever again if you don't leave now.~ */
  IF ~~ THEN REPLY #82688 /* ~If there's one thing I cannot tolerate, it's rudeness. On your guard, sir.~ */ GOTO 4
  IF ~~ THEN REPLY #82689 /* ~Just so I'm clear: Do I have to leave the bridge via the same side I started across it?~ */ GOTO 4
  IF ~~ THEN REPLY #82690 /* ~One of us will walk off this bridge, and one will be carried off. Let's find out which is which, shall we?~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 6.0
  SAY #82691 /* ~I warned you.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_bridge","oh4200",1)
AddJournalEntry(93957,INFO)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4 2.2 6.1
  SAY #82692 /* ~You'll pay for your insolence, then.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_bridge","oh4200",1)
AddJournalEntry(93957,INFO)
Enemy()
Shout(151)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #82693 /* ~I said begone. Now be. Gone.~ */
  IF ~~ THEN REPLY #82694 /* ~If there's one thing I cannot tolerate, it's rudeness. On your guard, sir.~ */ GOTO 4
  IF ~~ THEN REPLY #82695 /* ~Gladly. If you'd just stand aside, I'll be on my way.~ */ GOTO 5
  IF ~~ THEN REPLY #82696 /* ~One of us will walk off this bridge, and the other won't live to see them do it. Let's find out which is which.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.2 6.2
  SAY #82697 /* ~I'll see you dead for that!~ */
  IF ~~ THEN DO ~SetGlobal("ohr_attack_bridge","oh4200",1)
AddJournalEntry(93957,INFO)
Enemy()
Shout(151)
~ EXIT
END
