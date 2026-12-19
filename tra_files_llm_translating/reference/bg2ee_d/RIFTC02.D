// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTC02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTC02~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #30297 /* ~You wanna see what we made? You go into the temple and see what we made. We can't because it's ours. We forget. You can see it, but cannot fight it.~ */
  IF ~~ THEN REPLY #30298 /* ~What are you talking about, child?~ */ GOTO 1
  IF ~~ THEN REPLY #30299 /* ~You speak beyond your years. How old are you?~ */ GOTO 2
  IF ~~ THEN REPLY #30300 /* ~Why do you speak in riddles, girl? ~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30301 /* ~You will see. I cannot see, but that's because it's mine. You will see. Cannot fight it. ~ */
  IF ~~ THEN REPLY #30306 /* ~What can I not fight? What do you speak of?~ */ GOTO 4
  IF ~~ THEN REPLY #30307 /* ~You cannot see whatever it is because it is yours? What do you mean?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #30302 /* ~I am nine years in this life. They say my soul is the oldest of us. I am tired. Go see what we made. It's pretty. I wish I could see it. Can't fight it.~ */
  IF ~~ THEN REPLY #30308 /* ~It is yours, but you cannot see it? What do you mean?~ */ GOTO 5
  IF ~~ THEN REPLY #30309 /* ~What can't I fight? What do you mean?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #30303 /* ~Riddles twist around what I say. I never move from this place, but my words travel. See what they bring? You should. They will help you. I will grow old again and not care. For now, I will laugh.~ */
  IF ~~ THEN REPLY #30304 /* ~What were you saying about something I cannot fight?~ */ GOTO 4
  IF ~~ THEN REPLY #30305 /* ~Why can't you see something that is yours?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.1 3.0 6.0
  SAY #30310 /* ~Send our thoughts to the temple, we do. Thoughts of wounded faith. Can you fight a wound in faith? Go away. My fun is done years ago.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.0 3.1 6.1
  SAY #30311 /* ~The fanatic is always right. Cannot see his hatred. It is his, but he cannot see.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #30312 /* ~Have you seen? Is it pretty? A nice red?~ */
  IF ~~ THEN REPLY #30313 /* ~Why can I not fight what is in there?~ */ GOTO 4
  IF ~~ THEN REPLY #30314 /* ~Why can't you see what is in there, even if it is yours?~ */ GOTO 5
END
