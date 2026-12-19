// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORGIT.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORGIT~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #62950 /* ~Githyanki, arm! Invaders to lair! Not illithids, but agents? Or seek you gold beyond the double doors, the hoard of the Ancient?~ */
  IF ~~ THEN REPLY #62951 /* ~Illithids? What are you talking about?~ */ GOTO 1
  IF ~~ THEN REPLY #62952 /* ~Yes—I am a representative from the illithids, come to negotiate a peace.~ */ GOTO 1
  IF ~~ THEN REPLY #62953 /* ~I am no one's agent, and I seek no hoard. I wish to speak with you about the madman in the other room.~ */ GOTO 1
  IF ~~ THEN REPLY #62954 /* ~The illithids are dead. I have killed them all.~ */ GOTO 2
  IF ~~ THEN REPLY #62955 /* ~The Ancient? Who's that?~ */ GOTO 1
  IF ~~ THEN REPLY #62957 /* ~Gold? Hoard? Time to loot, kill, and plunder!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.4 0.5 2.0
  SAY #62958 /* ~No parlay—blades for tongues. All answers found in death! Githyanki, attack!~ */
  IF ~~ THEN DO ~Shout(151)
Enemy()~ EXIT
  IF ~IsValidForPartyDialog("Jan")
GlobalGT("Chapter","GLOBAL",7)
~ THEN EXTERN ~JAN25J~ 12
  IF ~  IfValidForPartyDialogue("Jan")
GlobalLT("Chapter","GLOBAL",8)
~ THEN EXTERN ~JANJ~ 186
END

IF ~~ THEN BEGIN 2 // from: 0.3
  SAY #62961 /* ~A debt to you. We repay with your lives. Surrender and live to serve githyanki.~ */
  IF ~~ THEN REPLY #62963 /* ~Are you saying my reward for killing the illithids is to surrender myself into a life of slavery?~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #70429 /* ~Babbling ceases—blades bring silence! Attack!~ */
  IF ~~ THEN DO ~Shout(151)
Enemy()~ EXIT
END
