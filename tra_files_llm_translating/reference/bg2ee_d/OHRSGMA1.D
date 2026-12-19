// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSGMA1.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSGMA1~

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82907 /* ~Praise be to Shar.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #82907 /* ~Praise be to Shar.~ */
  IF ~~ THEN REPLY #82908 /* ~And to her loyal servants. I've come to take the prisoners.~ */ GOTO 4
  IF ~~ THEN REPLY #82909 /* ~Er, hello. My name is <CHARNAME>. I'm traveling to Ompis Beach, but I seem to have made a wrong turn somewhere. Could you tell me where I am? ~ */ EXTERN ~OHRSGMA2~ 0
  IF ~~ THEN REPLY #82910 /* ~Praise <CHARNAME>.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2 4.3
  SAY #82911 /* ~Who?~ */
  IF ~~ THEN REPLY #82912 /* ~Me. Now run along while you're still able.~ */ GOTO 13
  IF ~~ THEN REPLY #82913 /* ~You haven't heard of the <PRO_MANWOMAN> who drove the Dark Moon from Deepstone? What do they teach you in your cult?~ */ GOTO 13
  IF ~~ THEN REPLY #82914 /* ~<CHARNAME>, the <PRO_MANWOMAN> who killed you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #82916 /* ~You're an idiot, Dellan. And you, stranger—you've taken a wrong turn all right. The last you'll ever make.~ */
  IF ~~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXTERN ~RASAA25J~ 195
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #82917 /* ~On whose authority? I've heard nothing about a transfer.~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #82918 /* ~Alorgoth wants all their little hands put to work.~ */ GOTO 6
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #82918 /* ~Alorgoth wants all their little hands put to work.~ */ GOTO 7
  IF ~~ THEN REPLY #82919 /* ~You haven't? I swear, I love Shar and all, but sometimes I think the Dark Moon order should be called the Dark Moon Utter Bloody Chaos. Am I right?~ */ EXTERN ~OHRSGMA2~ 1
  IF ~~ THEN REPLY #82920 /* ~<CHARNAME>'s.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82922 /* ~Dellan, you fool! You wouldn't recognize an enemy if one stabbed you in the back.~ */
  IF ~~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXTERN ~RASAA25J~ 195
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #82923 /* ~I don't know how much this lot'll be worth, but if that's what Alorgoth desires, it shall be done.~ */
  IF ~~ THEN DO ~Unlock("cage")
OpenDoor("cage")
~ GOTO 11
END

IF ~~ THEN BEGIN 7 // from: 4.1
  SAY #82924 /* ~Something smells here. Who ordered the transfer?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82925 /* ~Alorgoth ordered it. Do you really want me to tell him you refused?~ */ GOTO 11
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82925 /* ~Alorgoth ordered it. Do you really want me to tell him you refused?~ */ GOTO 10
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #82926 /* ~That's the dwarf's cooking. I think they're trying to poison us.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #82926 /* ~That's the dwarf's cooking. I think they're trying to poison us.~ */ GOTO 9
  IF ~~ THEN REPLY #82927 /* ~I order it. And you'll regret interfering with it, though not, I think, for long.~ */ GOTO 13
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #82928 /* ~Hah! You're right about that. All right, Alorgoth wants the dwarves.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 7.3
  SAY #82929 /* ~That's doubtless the case. But I can't help noticing you didn't answer my question.~ */
  IF ~~ THEN REPLY #82930 /* ~I was afraid you might notice that.~ */ GOTO 10
  IF ~~ THEN REPLY #82931 /* ~Er, what was the question again?~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82932 /* ~While I can't help notice you're still breathing. Let me fix that.~ */ EXTERN ~RASAA25J~ 195
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82932 /* ~While I can't help notice you're still breathing. Let me fix that.~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 7.1 9.0 9.1 14.1
  SAY #82933 /* ~Nice try, <PRO_RACE>.~ */
  IF ~~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXTERN ~RASAA25J~ 195
END

IF ~~ THEN BEGIN 11 // from: 6.0 7.0
  SAY #82934 /* ~What would he have them do?~ */
  IF ~~ THEN REPLY #82935 /* ~I'll handle it. Take a break—you look like you could use it.~ */ GOTO 12
  IF ~~ THEN REPLY #82936 /* ~We're in a mine. What do you think he'd have them do?~ */ GOTO 14
  IF ~~ THEN REPLY #82937 /* ~I've no idea. I, however, would have them grind your bones into a fine dust.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 11.0 14.0
  SAY #82938 /* ~You're right about that. Come on, Dellan, let's see if the overseers have left us anything to eat.~ */
  IF ~~ THEN DO ~SetGlobal("ohr_fooled_dellan","oh4220",1)
ActionOverride("OHRSGMA2",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 2.0 2.1 2.2 7.4 8.0 9.3 11.2 14.3
  SAY #82939 /* ~What're you—oh, Shar's teeth!~ */
  IF ~~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXTERN ~RASAA25J~ 195
END

IF ~~ THEN BEGIN 14 // from: 11.1
  SAY #82954 /* ~There's no need to take that tone. I was merely asking. All right. Let's move the shrimps out.~ */
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #82955 /* ~I can take care of that. Why don't you take a few minutes for yourselves? You look like a man who could use a break.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #82955 /* ~I can take care of that. Why don't you take a few minutes for yourselves? You look like a man who could use a break.~ */ GOTO 10
  IF ~~ THEN REPLY #82956 /* ~Alorgoth said you were to remain here.~ */ GOTO 15
  IF ~~ THEN REPLY #82957 /* ~I'll move them out. Your days of moving are at an end.~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #82958 /* ~Remain here and what? Stand guard over empty cages? It was a nice try, <PRO_RACE>, but I'm not buying it.~ */
  IF ~~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~ActionOverride("OHRSGMA2",Enemy())
Enemy()
~ EXTERN ~RASAA25J~ 195
END
