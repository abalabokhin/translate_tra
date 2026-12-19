// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DNATE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DNATE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15056 /* ~I knew you'd make it through. I just knew it!~ */
  IF ~~ THEN REPLY #15105 /* ~Who are you, and how did you know we were coming?~ */ GOTO 1
  IF ~~ THEN REPLY #15106 /* ~Well, hooray for you. Now get out my way, kid.~ */ EXIT
  IF ~~ THEN REPLY #15111 /* ~Thanks for the vote of confidence. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15057 /* ~I'm Nate. Arundel said that help was on its way. I've been out here every day, keeping a lookout for you. Where is the rest of your army? Are you just the scouts or something?~ */
  IF ~~ THEN REPLY #15107 /* ~Sorry to disappoint you, but we are alone.~ */ GOTO 2
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #15115 /* ~Who is Arundel?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #15142 /* ~I think you have the wrong idea... we're just passing through. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15058 /* ~Alone? I thought for sure that the Ten Towns would send an army to help us. Wait 'til Arundel finds out it's just you.~ */
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #15152 /* ~Who is Arundel?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #15153 /* ~Who says we are here to *help* you? Maybe we are here to murder little boys who talk too much.~ */ GOTO 5
  IF ~~ THEN REPLY #15154 /* ~Thanks for the vote of confidence. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #15059 /* ~Arundel's my friend. He's the oldest and smartest man in the whole world. He can talk to animals, you know. You should probably go see him... he'll be wanting to talk to you too.~ */
  IF ~~ THEN REPLY #15119 /* ~Very well. Where can we find this Arundel?~ */ GOTO 4
  IF ~~ THEN REPLY #15124 /* ~Thanks for the tip. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #15060 /* ~He lives across this bridge, on the other side of the brook. Just look for the house with the three big rocks out front.~ */
  IF ~~ THEN REPLY #15125 /* ~Thanks, Nate. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #15061 /* ~Eeeeek! Momma! Momma! They're gonna kill me!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
GlobalLT("Chapter","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #15062 /* ~If you haven't already, you should go see Arundel. I'm sure he'll want to know that you have arrived. I'm gonna stay here and keep a lookout. Maybe they'll send us an army after all.~ */
  IF ~~ THEN REPLY #15128 /* ~You do that, Nate. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Chapter","GLOBAL",2)
!Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",1)
!Global("SPRITE_IS_DEADYXUNOMEI","GLOBAL",2)
~ THEN BEGIN 7 // from:
  SAY #15063 /* ~Hello again. Arundel says you're gonna help save the town. I hope he's right. I hope you don't get squashed by a giant or something.~ */
  IF ~~ THEN REPLY #15129 /* ~We'll try not to let that happen. Farewell, Nate.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
Global("Chapter","GLOBAL",2)
GlobalGT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",0)
GlobalLT("SPRITE_IS_DEADYXUNOMEI","GLOBAL",3)
~ THEN BEGIN 8 // from:
  SAY #15096 /* ~Oh, it's you. Where have you been? Did you see the monsters? They came out of the mountains and started attacking the town. I saw them from my lookout post... a bunch of big, scary-looking orcs led by a man in gray.~ */
  IF ~~ THEN REPLY #15130 /* ~Tell me about the man in gray. Who was he?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #15097 /* ~I don't know... I've never seen him around here before. I watched him go into Arundel's house while the monsters attacked the town. I hope Arundel's all right.~ */
  IF ~~ THEN REPLY #15132 /* ~Well done, Nate. Keep up the good work. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
GlobalGT("Chapter","GLOBAL",2)
~ THEN BEGIN 10 // from:
  SAY #15099 /* ~You're back. I'm glad you're still alive. Now that Arundel is gone, you're our only hope. Please don't die until you've saved the town, okay?~ */
  IF ~~ THEN REPLY #15133 /* ~We'll do our best. Farewell, Nate.~ */ EXIT
END
