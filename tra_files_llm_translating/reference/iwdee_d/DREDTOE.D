// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DREDTOE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREDTOE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #6129 /* ~Move out of way!~ */
  IF ~~ THEN REPLY #6153 /* ~Whoa... hold on a second. I have a few questions for you.~ */ GOTO 1
  IF ~~ THEN REPLY #6154 /* ~How rude. I think it's time someone taught you some manners.~ */ GOTO 2
  IF ~~ THEN REPLY #6155 /* ~Whatever you say, big fella. The road is yours. Farewell.~ */ DO ~SetGlobal("Red_Escape","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6130 /* ~Red Toe has no time to speak with puny peoples. Must run away.~ */
  IF ~  CheckStatLT(LastTalkedToBy,10,INT)
~ THEN REPLY #6156 /* ~Red Toe? Who is Red Toe?~ */ GOTO 3
  IF ~  CheckStatGT(LastTalkedToBy,9,INT)
~ THEN REPLY #6157 /* ~What kind of name is Red Toe?~ */ GOTO 4
  IF ~~ THEN REPLY #6158 /* ~Run away from what?~ */ GOTO 5
  IF ~~ THEN REPLY #6159 /* ~As you wish. Farewell.~ */ DO ~SetGlobal("Red_Escape","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #6133 /* ~Red Toe no need *man-nurz*. Only needs to run away. Now move out of way or Red Toe squish you all.~ */
  IF ~~ THEN REPLY #6158 /* ~Run away from what?~ */ GOTO 5
  IF ~  CheckStatLT(LastTalkedToBy,10,INT)
~ THEN REPLY #6156 /* ~Red Toe? Who is Red Toe?~ */ GOTO 3
  IF ~  CheckStatGT(LastTalkedToBy,9,INT)
~ THEN REPLY #6157 /* ~What kind of name is Red Toe?~ */ GOTO 4
  IF ~~ THEN REPLY #6163 /* ~You're not too bright, are you?~ */ GOTO 8
  IF ~~ THEN REPLY #6164 /* ~Sorry, but the world will be a much better place without you in it. Hold still... this will only hurt for a moment.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.1
  SAY #6135 /* ~Me Red Toe. Great verbeeg warrior.~ */
  IF ~~ THEN REPLY #6157 /* ~What kind of name is Red Toe?~ */ GOTO 4
  IF ~~ THEN REPLY #6166 /* ~If you're such a great warrior, why are you fleeing this place in such a hurry?~ */ GOTO 5
  IF ~~ THEN REPLY #6167 /* ~It's a pleasure to meet you, Red Toe. Now, it's going to be an even greater pleasure to kill you.~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.2 3.0
  SAY #6147 /* ~When Red Toe was child, he drops big rock on foot. Rock smashes foot and makes him yell. Other verbeeg laugh and call him Red Toe.~ */
  IF ~~ THEN REPLY #6168 /* ~I see. Why are you in such a hurry? What are you running from?~ */ GOTO 5
  IF ~~ THEN REPLY #6163 /* ~You're not too bright, are you?~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 1.2 2.0 3.1 4.0
  SAY #6148 /* ~Red Toe running from holy place. He runs so he no die like others.~ */
  IF ~~ THEN REPLY #6170 /* ~Holy Place? You mean the temple over yonder?~ */ GOTO 6
  IF ~~ THEN REPLY #6171 /* ~What others? What are you talking about?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0 8.1
  SAY #6149 /* ~Yes. Red Toe was guard for friend priests in holy place. But then bad priests come. Begin killing friend priests and other verbeeg guards with hurtful magic. But Red Toe smart. He falls on ground and makes bad priests think he's dead. When they gone, Red Toe gets up and runs from holy place.~ */
  IF ~~ THEN REPLY #6172 /* ~Tell me about these "bad priests." Why did they attack the temple?~ */ GOTO 9
  IF ~~ THEN REPLY #6173 /* ~You're nothing but a cowardly deserter... you don't deserve to live. Die!~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #6174 /* ~Pretty smart... for a verbeeg. Off you go then, but don't let me catch you anywhere near Kuldahar.~ */ DO ~SetGlobal("Red_Escape","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1 8.0
  SAY #6150 /* ~Others. Inside holy place. Red Toe not go back there. Not safe for verbeeg anymore.~ */
  IF ~~ THEN REPLY #6170 /* ~Holy Place? You mean the temple over yonder?~ */ GOTO 6
  IF ~~ THEN REPLY #6176 /* ~No place is safe for verbeeg while we're around. Time for you to die, brute!~ */ DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #6177 /* ~Very well. Off you go then, but don't let me catch you anywhere near Kuldahar.~ */ DO ~SetGlobal("Red_Escape","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.3 4.1
  SAY #6151 /* ~Red Toe very smart! That why he not dead like others inside holy place. That why he runs now.~ */
  IF ~~ THEN REPLY #6171 /* ~What others? What are you talking about?~ */ GOTO 7
  IF ~~ THEN REPLY #6170 /* ~Holy Place? You mean the temple over yonder?~ */ GOTO 6
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 9 // from: 6.0
  SAY #6152 /* ~No! Red Toe done talking! Now he runs. Runs away before bad priests come back and kill him too!~ */
  IF ~~ THEN DO ~SetGlobal("Red_Escape","GLOBAL",1)
~ EXIT
END
