// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHFARM03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHFARM03~

IF ~~ THEN BEGIN 0 // from:
  SAY #31981 /* ~We must flee before more people go missing!~ */
  IF ~~ THEN EXTERN ~UHMAY01~ 2
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #32807 /* ~Um... hello, my <LADYLORD>. 'Tis a bad time you picked to visit our fair village.~ */
  IF ~~ THEN REPLY #32808 /* ~Who are you?~ */ GOTO 2
  IF ~~ THEN REPLY #32809 /* ~Why? What do you know about these killings?~ */ GOTO 3
  IF ~~ THEN REPLY #32810 /* ~I'll be going, then.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #32811 /* ~My... my name is Margie. Short for Margaret. My husband is Dale... one of the herders. We fled from the outskirts of the village lands because of the wolves.~ */
  IF ~~ THEN REPLY #32812 /* ~Wolves?~ */ GOTO 3
  IF ~~ THEN REPLY #32813 /* ~Well, I should be going, then.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.0
  SAY #32814 /* ~The wolves have picked this year to start in on us people... mauling and stealing corpses. It has... it has been just ghastly. They've been around for several years, but they've never been this bad.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #32815 /* ~Everyone gets so upset and frightened... and they start thinking things are happening that aren't. Some people are blaming the ogre and his band... but they haven't done anything to harm us.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #32816 /* ~After all, how could an ogre steal into the village and steal a body? No, no. And tales of Umar are just fanciful. Even my daughter, Kaatje, hears these things and comes up with wild stories.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #32817 /* ~The wolves around here have always been a danger... they're large and they're smart. And they're just a danger once again... that's all there is to it. People should know better.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2 2.1
  SAY #32818 /* ~Good luck to you, then, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END
