// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DSHIKATA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DSHIKATA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7958 /* ~How dare you trespass in the domain of Marketh? I am Shikata, most powerful king of the salamanders. You will suffer for your transgression.~ */
  IF ~~ THEN REPLY #11478 /* ~You think I'm scared just because you're some sort of tribal leader? Get out of my way before I have to throw you and your brothers all over this cave.~ */ DO ~Enemy()
~ GOTO 1
  IF ~~ THEN REPLY #11479 /* ~Stand aside, fiend. You'll not prevent me from dispensing justice on those who have perpetrated malfeasance under the guise of righteousness.~ */ DO ~Enemy()
~ GOTO 2
  IF ~~ THEN REPLY #11480 /* ~Whoops. I'm sorry, you're right. I'll just leave, okay?~ */ DO ~Enemy()
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11481 /* ~I will enjoy hearing the bravado burn out of your blackening lungs, small one. YAH!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #11482 /* ~Oh, but I shall. When I am done killing you, your body shall be cast into the flames for our spirits to feast upon.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #11483 /* ~I think not, small one. You will die like all the others. Come closer. Feel the heat of my spirit on your face before it consumes you.~ */
  IF ~~ THEN EXIT
END
