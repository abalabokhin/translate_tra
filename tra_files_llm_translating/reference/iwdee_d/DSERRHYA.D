// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSERRHYA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSERRHYA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15949 /* ~Hi! Have you come to play with me? I haven't had anyone to play with for so long. My name is Sehriya. It's nice to meet you. Have you seen my mother?~ */
  IF ~~ THEN REPLY #15950 /* ~I'm afraid not, little one. Who is your mother?~ */ GOTO 1
  IF ~~ THEN REPLY #15951 /* ~What are you doing here, Sehriya?~ */ GOTO 4
  IF ~~ THEN REPLY #15952 /* ~Your mother is probably dead and has been for some time now.~ */ GOTO 5
  IF ~~ THEN REPLY #15953 /* ~I don't have time to play right now. Perhaps later.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 4.0 8.0
  SAY #15958 /* ~Mother is... Mother! She owns this place. When strangers come to the Hand, Mother lets them rest here. Did you want to play now?~ */
  IF ~~ THEN REPLY #15959 /* ~Where did your mother go?~ */ GOTO 2
  IF ~~ THEN REPLY #15960 /* ~Not right now, Sehriya. I'm too tired to play.~ */ GOTO 5
  IF ~~ THEN REPLY #15961 /* ~Sehriya, I need to go, but I'll try to come back later. Maybe we can play then.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15962 /* ~Mother said there was a lot of fighting downstairs and that we should stay here. There was so much noise! When the noise got really loud, mother began to cry.~ */
  IF ~~ THEN DO ~SetGlobal("SehriyasStory","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15963 /* ~She told me to hide under the bed and not to let anyone in. Mother said she was going to help and that she'd come back to play with me soon. She locked the door, and I haven't seen her since. That's okay. Mother is probably busy helping. She'll come back soon.~ */
  IF ~~ THEN REPLY #15983 /* ~Little one, do you think your mother will mind if I rest here for a while?~ */ GOTO 7
  IF ~~ THEN REPLY #15984 /* ~You must know the truth. You will never see your mother again.~ */ GOTO 5
  IF ~~ THEN REPLY #15985 /* ~Sehriya, I have to go now. If I see your mom, I'll tell her that you're waiting to play with her. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 8.1
  SAY #15987 /* ~Playing! Mother said to wait here until she comes back.~ */
  IF ~~ THEN REPLY #15989 /* ~Who is your mother?~ */ GOTO 1
  IF ~~ THEN REPLY #15992 /* ~It was nice meeting you, Sehriya. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2 1.1 3.1
  SAY #15993 /* ~...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #16003 /* ~Stop kidding around! Hee-hee. Mother said that strangers always joked around. I'm going to go play now. Goodbye!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0 8.2
  SAY #16004 /* ~Nope! After you rest, then we can play!~ */
  IF ~~ THEN DO ~RestPartyEx(0,0,FALSE)
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 8 // from:
  SAY #16005 /* ~Yay! Have you come back to play? Mother should be back soon.~ */
  IF ~  Global("SehriyasStory","GLOBAL",0)
~ THEN REPLY #16006 /* ~Sehriya, can you tell me who your mom is?~ */ GOTO 1
  IF ~  Global("SehriyasStory","GLOBAL",0)
~ THEN REPLY #16008 /* ~I just came to visit. What are you doing?~ */ GOTO 4
  IF ~  Global("SehriyasStory","GLOBAL",1)
~ THEN REPLY #16009 /* ~Sehriya, do you mind if we rest here?~ */ GOTO 7
  IF ~~ THEN REPLY #16010 /* ~I can't play just yet. Maybe later. Farewell.~ */ EXIT
END
