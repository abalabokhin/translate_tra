// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RIFTC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RIFTC01~

IF ~Global("Avatar","GLOBAL",0)

~ THEN BEGIN 0 // from:
  SAY #30315 /* ~Leave me alone. You just leave and go.~ */
  IF ~~ THEN REPLY #30316 /* ~How old are you, child?~ */ GOTO 1
  IF ~~ THEN REPLY #30317 /* ~I will soon. I just want to look around.~ */ GOTO 2
  IF ~~ THEN REPLY #30318 /* ~What is there to see around here, little one?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #30319 /* ~Doesn't matter. I'll be old and then young a dozen more times. Go away.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #30320 /* ~Nothing to see, nothing to do. Just go.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #30321 /* ~You, and you're nothing new. Gonna leave and we're not. Go away.~ */
  IF ~~ THEN EXIT
END

IF ~!Dead("riftcr04")
Global("Avatar","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #34688 /* ~Haven't you bothered us enough? Leave us be. ~ */
  IF ~~ THEN REPLY #34703 /* ~Aren't you afraid of the creature in the temple? Is that what keeps you here?~ */ GOTO 5
  IF ~~ THEN REPLY #34704 /* ~I can't leave until I get past the beast in the temple. What do you know of it?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #34705 /* ~There's nothing in there. Hasn't been for years. Don't tease me with your stories... We all got over the hurt long, long ago, like when a cut scabs over but doesn't heal.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #34706 /* ~That's all that's in there now, just the pain from an old cut. A little itch when you hit it now and then. Don't know what you saw, but that place is just a cut that won't heal.~ */
  IF ~~ THEN EXIT
END
