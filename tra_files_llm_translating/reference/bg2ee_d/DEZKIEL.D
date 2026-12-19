// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DEZKIEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DEZKIEL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23760 /* ~I have no need of another companion at this point.~ */
  IF ~~ THEN REPLY #23761 /* ~I am in need of another warrior. Join with us.~ */ GOTO 1
  IF ~~ THEN REPLY #23762 /* ~I don't believe you. Forget it.~ */ GOTO 2
  IF ~~ THEN REPLY #23763 /* ~I... well, you're the one that knows them! They're not going to kill you just because you're looking for the whereabouts of a spy... er... thief. Bah! ~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23764 /* ~Fine. I will see what I can do.~ */
  IF ~~ THEN REPLY #23767 /* ~You may dislike me... whoever you are... but would you not even take a small risk for Montaron? A faultless soul, and likely being tortured even as we speak!~ */ GOTO 3
  IF ~~ THEN REPLY #23768 /* ~Renfeld~ */ GOTO 4
  IF ~~ THEN REPLY #23769 /* ~Renfeld~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #23765 /* ~And what would be my reward for this job?~ */
  IF ~~ THEN REPLY #23772 /* ~Fine, fine. I'll do what I can to find him.~ */ GOTO 5
  IF ~~ THEN REPLY #23773 /* ~Nope. I never liked Montaron either, come to think of it.~ */ GOTO 3
  IF ~~ THEN REPLY #23774 /* ~They killed both of my apprentices too, it seems. Bah! It will put my work behind interminably! How excruciatingly annoying!~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 2.1
  SAY #23766 /* ~Forget it. Not interested.~ */
  IF ~~ THEN REPLY #23775 /* ~Renfeld's Body~ */ GOTO 4
  IF ~~ THEN REPLY #23776 /* ~Renfeld's Body~ */ GOTO 2
  IF ~~ THEN REPLY #23777 /* ~H-help! Help me, please!~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.2 3.0
  SAY #23770 /* ~Well, what is to stop me from ending up the same as him, then? I'm not invading a house full of Harpers!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.2 2.0
  SAY #23771 /* ~What kind of reward are you offering, then?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.2
  SAY #23778 /* ~Forget it... I'm not falling for that trick.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
