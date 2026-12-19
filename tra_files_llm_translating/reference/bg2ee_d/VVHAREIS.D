// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVHAREIS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVHAREIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~Global("WorkingForBodhi","GLOBAL",1)
Dead("VVSHAD1")
Dead("VVSHAD2")
Dead("VVSHAD3")~ THEN BEGIN 0 // from:
  SAY #41065 /* ~Do you see? Do you see how our enemies fall? Obey your new guild, <CHARNAME>, and it will not be necessary for you to join the thieves in death. Obey, and you shall benefit Mistress Bodhi and yourself.~ */
  IF ~~ THEN REPLY #42998 /* ~The slaughtering of thieves serves her purpose? What is the point of it?~ */ GOTO 4
  IF ~~ THEN REPLY #42999 /* ~Yes, yes, I know. No need to overdo it.~ */ GOTO 3
  IF ~~ THEN REPLY #43000 /* ~I follow because it suits me. You may stumble blindly, but I will question if I want.~ */ GOTO 3
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~Dead("VVSHAD1")
Dead("VVSHAD2")
Dead("VVSHAD3")~ THEN BEGIN 1 // from:
  SAY #41068 /* ~No, you are not to see this yet. You have not chosen your side. When the time comes, obey. Obey, or you will join the thieves in death. Such is the will of the mistress.~ */
  IF ~~ THEN REPLY #43003 /* ~What are you talking about? Why were you fighting these people?~ */ GOTO 5
  IF ~~ THEN REPLY #43004 /* ~Are you threatening me? I will not fall as easily as those you have already killed.~ */ GOTO 6
END

IF WEIGHT #1 ~Global("WorkingForAran","GLOBAL",1)
Dead("VVSHAD1")
Dead("VVSHAD2")
Dead("VVSHAD3")~ THEN BEGIN 2 // from:
  SAY #41070 /* ~Their end shall be yours, for you have joined with the cattle. This failure will be your undoing.~ */
  IF ~~ THEN REPLY #43007 /* ~Can we not discuss this? I do not need to be your enemy.~ */ GOTO 7
  IF ~~ THEN REPLY #43008 /* ~I know you not, but you are the enemy of those that would help me! ~ */ GOTO 8
  IF ~~ THEN REPLY #43009 /* ~Come and get it, night-sucker! You'll see the sunrise today, I think!~ */ GOTO 8
END

IF ~~ THEN BEGIN 3 // from: 0.1 0.2
  SAY #43001 /* ~The mistress will not appreciate such an attitude, though she has given you more slack than I would have already. Watch your step, <CHARNAME>.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDISPMA",Myself)
Polymorph(BAT_INSIDE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0
  SAY #43002 /* ~That is not for you to ask. Your questions are impudent, and the mistress will not appreciate them. Already she has given you more slack than I would have. Step carefully, <CHARNAME>.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDISPMA",Myself)
Polymorph(BAT_INSIDE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #43005 /* ~Such things are not for you to know... yet. When the time comes, you will know much, and if the mistress bids it, you may also live.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDISPMA",Myself)
Polymorph(BAT_INSIDE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #43006 /* ~I know that well enough. The mistress is counting on it. Go, and forget what you have seen. This was not for you yet.~ */
  IF ~~ THEN DO ~CreateVisualEffectObject("SPDISPMA",Myself)
Polymorph(BAT_INSIDE)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #43010 /* ~That is no longer true. Choices have been made. You are one side, we are another!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 2.1 2.2
  SAY #43011 /* ~You have chosen the weaker allies. You will all fall in the end!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
