// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRAMPHI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRAMPHI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #77828 /* ~Who goes there?~ */
  IF ~~ THEN REPLY #77829 /* ~Those who seek truth in both light and shadow.~ */ GOTO 12
  IF ~~ THEN REPLY #77830 /* ~I am <CHARNAME>. I understand the Borrokin Quilting League is meeting here tonight?~ */ GOTO 3
  IF ~~ THEN REPLY #77831 /* ~We come with a message from Selûne.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #77832 /* ~Oh? What message is that, then?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77833 /* ~I'm actually Shar, but do me a favor and keep it to yourself, all right?~ */ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77833 /* ~I'm actually Shar, but do me a favor and keep it to yourself, all right?~ */ GOTO 5
  IF ~~ THEN REPLY #77834 /* ~The more one knows, the less one believes.~ */ GOTO 9
  IF ~~ THEN REPLY #77835 /* ~Death to the heretics.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.3 8.0
  SAY #77836 /* ~Death to all who oppose the Two-Faced Goddess!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #77837 /* ~You've been misinformed.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77838 /* ~Did I say the Borrokin Quilting League? Sorry, that's tomorrow. I meant the meeting of those who seek truth in both light and shadow.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77838 /* ~Did I say the Borrokin Quilting League? Sorry, that's tomorrow. I meant the meeting of those who seek truth in both light and shadow.~ */ GOTO 5
  IF ~~ THEN REPLY #77839 /* ~And you've had your sense of humor surgically removed. We came for the Dark Moon, but we'll stay for the heresy.~ */ GOTO 4
  IF ~~ THEN REPLY #77840 /* ~Walk with care here, my friend. None shall keep us from our quilting.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #77841 /* ~This is no place for jesters, <PRO_GIRLBOY>.~ */
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #77842 /* ~I'll be the judge of that. Are you going to let us pass or not?~ */ GOTO 12
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #77842 /* ~I'll be the judge of that. Are you going to let us pass or not?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.1 3.1 4.1 9.2
  SAY #77843 /* ~The meeting is for serious minds to discuss serious matters. Be off with you.~ */
  IF ~~ THEN REPLY #77844 /* ~Aw, come on, don't be that way. I'll be good. Promise.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 3.3
  SAY #77845 /* ~Enough of your nonsense. Begone!~ */
  IF ~~ THEN REPLY #77846 /* ~Aw, come on, don't be that way. I'll be good. Promise.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #77847 /* ~I said begone.~ */
  IF ~~ THEN REPLY #77848 /* ~Stand aside, guard. My patience for you is at an end.~ */ GOTO 8
  IF ~~ THEN REPLY #77849 /* ~All right, I'm going. But know this: You've made a powerful enemy this night. Verrrry powerful.~ */ DO ~AddJournalEntry(85017,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #77850 /* ~As is mine.~ */
  IF ~~ THEN REPLY #77851 /* ~Draw your sword then. Let's get this over with.~ */ GOTO 2
  IF ~~ THEN REPLY #77852 /* ~All right, you win. But you haven't heard the last of this. I have friends, you know. You just made yourself a powerful enemy.~ */ DO ~AddJournalEntry(85017,INFO)
~ EXIT
  IF ~~ THEN REPLY #77853 /* ~Very well. I bid you good evening.~ */ DO ~AddJournalEntry(85017,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.2
  SAY #77854 /* ~Talk in sentences, not in riddles.~ */
  IF ~~ THEN REPLY #77855 /* ~We're here for the meeting, all right?~ */ GOTO 10
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #77856 /* ~Less a riddle than a proverb, but as you wish. We were invited to a meeting of those who seek truth in shadows and light. Are we at the right place?~ */ GOTO 12
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #77856 /* ~Less a riddle than a proverb, but as you wish. We were invited to a meeting of those who seek truth in shadows and light. Are we at the right place?~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #77857 /* ~All right. We're here for the Dark Moon heretic meeting. Stand aside or pay the price.~ */ GOTO 12
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #77857 /* ~All right. We're here for the Dark Moon heretic meeting. Stand aside or pay the price.~ */ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #77858 /* ~What meeting is that?~ */
  IF ~~ THEN REPLY #77859 /* ~The meeting of those who seek truth in darkness and in light.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 9.4
  SAY #77860 /* ~You are a fool. And now you'll pay for your foolishness.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 0.0 1.0 3.0 4.0 9.1 9.3 10.0
  SAY #77861 /* ~You may enter.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_amphi_pass","locals",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("ohr_amphi_pass","locals",1)
~ EXTERN ~VICONIJ~ 209
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 13 // from:
  SAY #99895 /* ~I've no time for chitchat, <RACE>. The meeting is behind me, in the amphitheater.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("ohr_amphi_pass","locals",0)
~ THEN BEGIN 14 // from:
  SAY #77847 /* ~I said begone.~ */
  IF ~~ THEN REPLY #77831 /* ~We come with a message from Selûne.~ */ GOTO 17
  IF ~~ THEN REPLY #99067 /* ~We seek truth in both light and shadow.~ */ GOTO 18
  IF ~~ THEN REPLY #77848 /* ~Stand aside, guard. My patience for you is at an end.~ */ GOTO 16
  IF ~~ THEN REPLY #77853 /* ~Very well. I bid you good evening.~ */ EXIT
END

IF ~~ THEN BEGIN 15 // from: 16.0
  SAY #77836 /* ~Death to all who oppose the Two-Faced Goddess!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.2
  SAY #77850 /* ~As is mine.~ */
  IF ~~ THEN REPLY #77851 /* ~Draw your sword then. Let's get this over with.~ */ GOTO 15
  IF ~~ THEN REPLY #77852 /* ~All right, you win. But you haven't heard the last of this. I have friends, you know. You just made yourself a powerful enemy.~ */ EXIT
  IF ~~ THEN REPLY #77853 /* ~Very well. I bid you good evening.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 14.0
  SAY #99068 /* ~Then you've come to the wrong place. Off with you.~ */
  IF ~~ THEN REPLY #99069 /* ~Very well. Have a good evening.~ */ EXIT
  IF ~~ THEN REPLY #99070 /* ~You haven't heard the last of this. You just made yourself a powerful enemy.~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 14.1
  SAY #77861 /* ~You may enter.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_amphi_pass","locals",1)
~ EXIT
END

IF ~  Global("ohr_amphi_pass","locals",1)
~ THEN BEGIN 19 // from:
  SAY #77861 /* ~You may enter.~ */
  IF ~~ THEN EXIT
END
