// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTHEYE.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTHEYE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #84889 /* ~Hey—you there.~ */
  IF ~~ THEN REPLY #84890 /* ~Are you talking to me?~ */ GOTO 1
  IF ~~ THEN REPLY #84891 /* ~Sorry, can't talk now, busy.~ */ GOTO 9
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,14,STR)
~ THEN REPLY #84892 /* ~This better be important, mercenary.~ */ GOTO 4
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,15,STR)
~ THEN REPLY #84892 /* ~This better be important, mercenary.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #84893 /* ~Yeah, I'm talkin' to you.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0 9.0
  SAY #84894 /* ~I don't recognize you.~ */
  IF ~~ THEN REPLY #84895 /* ~I am <CHARNAME>.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #84896 /* ~That falls firmly in the realm of Not My Problem, wouldn't you say?~ */ GOTO 5
  IF ~  OR(2)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #84896 /* ~That falls firmly in the realm of Not My Problem, wouldn't you say?~ */ GOTO 8
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,16,STR)
~ THEN REPLY #84897 /* ~AND...?~ */ GOTO 5
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,17,STR)
~ THEN REPLY #84897 /* ~AND...?~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0
  SAY #84898 /* ~<CHARNAME>, here?~ */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 188
END

IF ~~ THEN BEGIN 4 // from: 0.2
  SAY #84899 /* ~My apologies, <PRO_SIRMAAM>, but I don't recognize your face.~ */
  IF ~~ THEN REPLY #84895 /* ~I am <CHARNAME>.~ */ GOTO 3
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #84896 /* ~That falls firmly in the realm of Not My Problem, wouldn't you say?~ */ GOTO 5
  IF ~  OR(2)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #84896 /* ~That falls firmly in the realm of Not My Problem, wouldn't you say?~ */ GOTO 8
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,16,STR)
~ THEN REPLY #84897 /* ~AND...?~ */ GOTO 5
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,17,STR)
~ THEN REPLY #84897 /* ~AND...?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.1 2.3 4.1 4.3
  SAY #84900 /* ~Forgive me, <PRO_LADYLORD>. I just wanted to make sure you were— I just wanted to make sure everything was as it should be. Please, proceed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.4 4.4
  SAY #84901 /* ~I'm sorry, <PRO_SIRMAAM>. I'm just tryin' to do my job. What's your name?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84902 /* ~I am Tottle Randomkettle, a humble servant of Shar.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84902 /* ~I am Tottle Randomkettle, a humble servant of Shar.~ */ GOTO 13
  IF ~~ THEN REPLY #84903 /* ~You don't recognize Alorgoth's personal bodyguard?~ */ GOTO 10
  IF ~~ THEN REPLY #84904 /* ~I am <CHARNAME>. Are you happy now?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.3
  SAY #84905 /* ~I recognize your name. And no, I'm not happy now.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84906 /* ~Nor should you be.~ */ EXTERN ~RASAA25J~ 188
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84906 /* ~Nor should you be.~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 2.2 4.2
  SAY #84907 /* ~I wouldn't say that, <PRO_SIRMAAM>. Not until I'm sure you are who you say you are.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84908 /* ~I am Tottle Randomkettle. A humble servant of Shar, like you.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84908 /* ~I am Tottle Randomkettle. A humble servant of Shar, like you.~ */ GOTO 13
  IF ~~ THEN REPLY #84909 /* ~You don't recognize Alorgoth's personal bodyguard?~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84910 /* ~I am <CHARNAME>. Does it please you to know this?~ */ EXTERN ~RASAA25J~ 188
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84910 /* ~I am <CHARNAME>. Does it please you to know this?~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from: 0.1
  SAY #84911 /* ~Make time.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 10 // from: 6.2 8.2 15.2
  SAY #84912 /* ~Oh, I recognize Yxtrazzal, all right—she's a hard one to forget. But I don't know you. An' seein' as you just tried to trick me into thinkin' you're someone you aren't, I'm thinkin' your purpose here isn't in line with my employer's.~ */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 188
END

IF ~~ THEN BEGIN 11 // from: 3.0 7.1 8.4 10.0 13.0
  SAY #84914 /* ~Die!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 6.0 8.0
  SAY #84915 /* ~Oh, yes? What is love?~ */
  IF ~~ THEN REPLY #84916 /* ~Love is Shar's gift to the worthy.~ */ GOTO 17
  IF ~~ THEN REPLY #84917 /* ~That is the question, isn't it? The only one worth asking. Better minds than mine have tried to tackle the question. I believe one of them said—I'm paraphrasing here—"Love is when you care more about someone else's happiness than your own." I believe that accurately sums up my feelings on the matter. What do you think?~ */ GOTO 17
  IF ~~ THEN REPLY #84918 /* ~Love is the conqueror of all.~ */ GOTO 19
  IF ~  CheckStatGT(Player1,15,INT)
~ THEN REPLY #84919 /* ~Love is a lie. Only hate endures.~ */ GOTO 14
  IF ~~ THEN REPLY #84920 /* ~It's a waste of my time, much like this discussion. Farewell.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 6.1 8.1
  SAY #84921 /* ~That's interesting. Because in my experience—which I feel is considerable at this point—there ain't nothin' humble about a follower of the Dark Moon.~ */
  IF ~~ THEN GOTO 11
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 188
END

IF ~~ THEN BEGIN 14 // from: 12.3
  SAY #84922 /* ~Good. Be about your business, Randomkettle.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.4
  SAY #84923 /* ~Hold up there. We're aren't finished yet.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84924 /* ~I'm afraid we must be.~ */ EXTERN ~RASAA25J~ 188
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84924 /* ~I'm afraid we must be.~ */ GOTO 16
  IF ~~ THEN REPLY #84925 /* ~Oh, come on! Give a <PRO_BROTHERSISTER> of Shar a break, why don't you?~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84926 /* ~You're wrong about that.~ */ EXTERN ~RASAA25J~ 188
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #84926 /* ~You're wrong about that.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.1 15.4
  SAY #84927 /* ~Intruders! The clanhold is under attack!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.0 12.1
  SAY #84928 /* ~Wow. Do you know ANYTHING about Shar? Anything at all?~ */
  IF ~~ THEN GOTO 18
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 189
END

IF ~~ THEN BEGIN 18 // from: 17.0 20.0
  SAY #84930 /* ~Die, intruder!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 12.2
  SAY #84931 /* ~Is it now? Let's see how your love stacks up against my sword, then.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 20 // from:
  SAY #84932 /* ~Can't do it.~ */
  IF ~~ THEN GOTO 18
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 188
END
