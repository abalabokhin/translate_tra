// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVMADMAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVMADMAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #43126 /* ~Pretty pretty walks the night, pretty pretty fears the light. Pretty pretty has no soul. Pretty pretty black as coal.~ */
  IF ~~ THEN REPLY #43127 /* ~Get away from me, jester. I've no time for merriment.~ */ GOTO 1
  IF ~~ THEN REPLY #43128 /* ~A fine verse, foole. Is it part of a larger work?~ */ GOTO 1
  IF ~~ THEN REPLY #43129 /* ~I'm sorry, but I've little appreciation for street theater.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #43130 /* ~Step in shadow, left a husk, killed in moments after dusk. Step in shadow, you are prey, pray you live to see the day.~ */
  IF ~~ THEN REPLY #43132 /* ~Very good, now leave me be. I'm in no mood for such nonsense!~ */ GOTO 2
  IF ~~ THEN REPLY #43133 /* ~Um, did you want something? Are you telling me this for a reason?~ */ GOTO 2
  IF ~~ THEN REPLY #43134 /* ~You should take this to the theater district. They would be a better audience. ~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #43131 /* ~Sleep the street and see the dark, death becomes a lyric lark. Walk in Shadow as the guild, see the war that leaves them killed.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43135 /* ~See the flow from wound and neck! Was that your friend? Well, best you check! Members gone and guild will fail! Best you fight the tooth and nail!~ */
  IF ~~ THEN REPLY #43136 /* ~That's enough! Get away from me, you freak!~ */ GOTO 4
  IF ~~ THEN REPLY #43137 /* ~What? What are you saying? Is this a riddle or something?~ */ GOTO 4
  IF ~~ THEN REPLY #43138 /* ~Uh, are you quite all right? You seem... unstable.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #43139 /* ~Run you can't, the war will find! To haunt your dreams and haunt your mind! Watch your friends and watch the death! Watch their eyes and hold your breath!~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #43141 /* ~Join or die! You cannot flee! Watch the death... in front of me... in front of... me...~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #43142 /* ~Run you can't! The war will find! Run you can't! The war will find! AHHHHHhahahahah!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
