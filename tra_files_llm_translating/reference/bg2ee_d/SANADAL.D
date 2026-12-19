// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SANADAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SANADAL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #11605 /* ~Freshwater Troll~ */
  IF ~~ THEN REPLY #11606 /* ~Desert Troll~ */ GOTO 2
  IF ~~ THEN REPLY #11607 /* ~Who are you?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.2 3.4 5.1 6.1
  SAY #11608 /* ~Spectral Troll~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #11609 /* ~Who is the master?~ */
  IF ~~ THEN REPLY #11610 /* ~As a servant of this bastard you call master? I think not. I will kill him if I can.~ */ GOTO 3
  IF ~~ THEN REPLY #11611 /* ~Who are you?~ */ GOTO 5
  IF ~~ THEN REPLY #11612 /* ~I have no time to speak with dead men in jars. Leave me to my searching.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.0 5.0
  SAY #11613 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */
  IF ~Dead("Carbos")
!Dead("Shank")
~ THEN REPLY #11614 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 4
  IF ~!Dead("Carbos")
Dead("Shank")
~ THEN REPLY #11615 /* ~Tell me, friend, do you know how to leave this place? How to escape?~ */ GOTO 4
  IF ~Dead("Carbos")
Dead("Shank")
~ THEN REPLY #11616 /* ~Who is this master that you speak of?~ */ GOTO 4
  IF ~!Dead("Carbos")
!Dead("Shank")
~ THEN REPLY #11617 /* ~I'm not sure that I understand what is going on here. Are you living or dead?~ */ GOTO 6
  IF ~~ THEN REPLY #11619 /* ~I have no time to speak with dead men in jars. Leave me to my searching.~ */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #11621 /* ~Spirit Troll~ */
  IF ~~ THEN REPLY #11629 /* ~Is it true death that you wish? You wish me to release you from this state of non-death?~ */ GOTO 9
  IF ~~ THEN REPLY #11630 /* ~This doesn't seem to be going anywhere. I shall find my own way out.~ */ GOTO 10
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #11622 /* ~Prisoners be ye? Truly I have been... dead, but not dead too long. I seek... release... I have been alone for... too long. The master can take nothing more... I am forgotten.~ */
  IF ~~ THEN REPLY #11623 /* ~What do you mean by "forgotten"? Why are you in this... jar?~ */ GOTO 3
  IF ~~ THEN REPLY #11624 /* ~What release do you seek? Can I be of assistance?~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 3.3
  SAY #11625 /* ~This doesn't seem to be going anywhere. I shall find my own way out.~ */
  IF ~~ THEN REPLY #11626 /* ~Neither, neither. I am... between... the master has forgotten me... not killed me.~ */ GOTO 7
  IF ~~ THEN REPLY #11627 /* ~Are you dead or living? I don't understand what is happening here.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #11628 /* ~What do you mean by "forgotten"? Why are you in this... jar?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 8 // from:
  SAY #11631 /* ~Please! I am alone here. For too long, alone. If you must... escape... release me...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.0
  SAY #11632 /* ~Eternal... life... was to be my reward for faithful service. The master has suspended me until he can cure me... return my youth to me...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 4.1
  SAY #11633 /* ~Eeeeyaaah! The light! Ages of weariness, ages of burning! My master, I beg of you!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
