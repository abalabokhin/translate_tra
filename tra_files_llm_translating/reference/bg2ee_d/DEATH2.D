// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEATH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEATH2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #22905 /* ~Then we shall have to stop you if you do. Either you perform the service for us or you will not gain entrance. It is for you to choose.~ */
  IF ~~ THEN REPLY #22908 /* ~That is a separate matter and is being dealt with by another Harper. This is all we need help with currently. Will you do it?~ */ GOTO 1
  IF ~~ THEN REPLY #22909 /* ~Sorry. Either you let me in now or I tell everyone about your existence here.~ */ GOTO 2
  IF ~~ THEN REPLY #22912 /* ~Very well. I will do as you ask.~ */ GOTO 3
  IF ~~ THEN REPLY #22913 /* ~No... I am not interested in doing this.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #22907 /* ~There is nothing else I can do... sorry. If you change your mind, you know where to find me. And remember... say nothing or you will suffer the consequences.~ */
  IF ~~ THEN REPLY #22925 /* ~Is there something that you need?~ */ GOTO 5
  IF ~~ THEN REPLY #22926 /* ~Yes. Can you tell me what manner of place this is?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #22927 /* ~Could I take a look around inside?~ */
  IF ~~ THEN REPLY #22929 /* ~No, not really.~ */ GOTO 5
  IF ~~ THEN REPLY #22932 /* ~That is no concern of yours. This is a closed and secure compound. Please move along.~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #22933 /* ~You most certainly may not. This is a closed and secure compound. Please move along.~ */
  IF ~~ THEN REPLY #22935 /* ~You're back... but you haven't completed the task yet.~ */ GOTO 5
  IF ~~ THEN REPLY #22936 /* ~I'll get on it right away.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #22937 /* ~Could you remind me where the house is again?~ */
  IF ~~ THEN REPLY #22938 /* ~What is it that you wanted me to do, again?~ */ GOTO 5
  IF ~~ THEN REPLY #22939 /* ~I'm no longer interested in doing this task for you.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0 4.0
  SAY #22944 /* ~Excellent. I will see you once it is complete.~ */
  IF ~~ THEN REPLY #22954 /* ~All right, I'll get on it right away.~ */ GOTO 7
  IF ~~ THEN REPLY #22955 /* ~What is it that you wanted me to do, again?~ */ GOTO 8
  IF ~~ THEN REPLY #22958 /* ~Very well, I'll get on it.~ */ GOTO 9
  IF ~~ THEN REPLY #22961 /* ~As you wish. If you change your mind, you know where to find me. Remember, though... tell no one about us. Or suffer the consequences.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 1.1 2.1 3.1 4.1
  SAY #22950 /* ~Poisoned Throwing Dagger~ */
  IF ~~ THEN REPLY #22956 /* ~I've decided I'm no longer interested in doing this task.~ */ GOTO 7
  IF ~~ THEN REPLY #22957 /* ~You're to go to the house and dispose of all the magical creatures conjured up through this man's experiments. We'll know when you've completed the task.~ */ GOTO 8
  IF ~~ THEN REPLY #22959 /* ~Where is this house again?~ */ GOTO 9
  IF ~~ THEN REPLY #22960 /* ~I've decided that I'm no longer interested in performing this task.~ */ GOTO 10
END

IF ~~ THEN BEGIN 7 // from: 5.0 6.0
  SAY #22953 /* ~It's in one of the buildings located in this district right here. You'll find it near the center of the district.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1 6.1
  SAY #22963 /* ~I would like to know what manner of place this is.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.2 6.2
  SAY #22964 /* ~I would like to take a look around this place.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 5.3 6.3
  SAY #22965 /* ~I've changed my mind about performing your task.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 11 // from:
  SAY #22962 /* ~Ah. It is you, again. What do you want now?~ */
  IF ~~ THEN DO ~SetGlobal("mirrordone","GLOBAL",1)
~ EXIT
END
