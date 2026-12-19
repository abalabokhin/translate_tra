// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGORG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGORG~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #17021 /* ~What in the Nine Hells do you want?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~  Global("Kill_Gorg","GLOBAL",3)
~ THEN REPLY #17022 /* ~I am here to slay you so that I may free the slaves.~ */ GOTO 11
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #17021 /* ~What in the Nine Hells do you want?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~  Global("Kill_Gorg","GLOBAL",3)
~ THEN REPLY #17022 /* ~I am here to slay you so that I may free the slaves.~ */ GOTO 11
  IF ~~ THEN REPLY #16926 /* ~Nothing, farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 3.0 4.1 5.2 6.1 7.0 8.1 9.0 10.0 12.2 13.0
  SAY #17027 /* ~So get on with it.~ */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #10755 /* ~What are you doing down here?~ */ GOTO 4
  IF ~~ THEN REPLY #17029 /* ~Can you tell me anything about these caverns?~ */ GOTO 9
  IF ~  Global("Explore_Cave","GLOBAL",3)
~ THEN REPLY #17030 /* ~I am curious about the cave to the north. Do you know anything about it?~ */ GOTO 10
  IF ~~ THEN REPLY #7892 /* ~I will be going now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #17032 /* ~Gorg. That's my name.~ */
  IF ~~ THEN REPLY #148 /* ~I have some questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #17034 /* ~See the pen over there? I'm watching those good for nothing slaves... Well, they were good for nothing. We found a use for them, though!~ */
  IF ~~ THEN REPLY #17035 /* ~What use is that?~ */ GOTO 5
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #17038 /* ~We feed them to Frostbite and his ilk. Keeps them in line.~ */
  IF ~  Global("SPRITE_IS_DEADFrostbite","GLOBAL",1)
~ THEN REPLY #17039 /* ~Those days are now over and done. Frostbite is dead.~ */ GOTO 12
  IF ~~ THEN REPLY #17040 /* ~You *feed* them to Frostbite? What do you mean?~ */ GOTO 8
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 8.0
  SAY #17043 /* ~Humph. Go find out for yourself, small one. Go back to the throne room, and on the way out turn left and then turn right at the shrine... You'll find out who Frostbite is then.~ */
  IF ~~ THEN REPLY #17044 /* ~I do not know where the throne room is. Can you direct me?~ */ GOTO 7
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #17047 /* ~Go past the slave pens and follow the passage to the left. It will lead you to the throne room.~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #17049 /* ~Just what I said. You got a hearing problem or something? We feed the slaves to Frostbite and that keeps him and his kind in line.~ */
  IF ~~ THEN REPLY #17050 /* ~Who or what is Frostbite?~ */ GOTO 6
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 2.2
  SAY #17057 /* ~Bah! Look around, small one. You'll learn more than you want to know about these caverns. I've nothing to tell you.~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 2.3
  SAY #17060 /* ~I don't know much. That cave is too small for us to get into... It stinks though... and I hear something moving in there at times... That's all I know.~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.1 1.1
  SAY #17062 /* ~Ha! So you think you can defeat Gorg? I will slay you and hang your carcass on the wall behind me for all to see. You shall be my trophy!~ */
  IF ~~ THEN REPLY #17063 /* ~We shall see who is a trophy. Prepare to die!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 5.0
  SAY #17064 /* ~Dead, you say? What did he die from?~ */
  IF ~~ THEN REPLY #17065 /* ~I killed him.~ */ GOTO 13
  IF ~  GlobalGT("Kill_Frost","GLOBAL",2)
~ THEN REPLY #17066 /* ~I slew him to end the sacrifice of the slaves.~ */ GOTO 14
  IF ~~ THEN REPLY #17067 /* ~I cannot say. I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #17071 /* ~Well, good riddance to him.~ */
  IF ~~ THEN REPLY #8082 /* ~I have some more questions for you.~ */ GOTO 2
  IF ~~ THEN REPLY #17033 /* ~I must be leaving now. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #18369 /* ~Oh really? Well, I guess I'm going to have to slay you for that. Die scum!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
~ EXIT
END
