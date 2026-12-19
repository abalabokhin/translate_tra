// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON9~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #4308 /* ~I do not believe you.~ */
  IF ~~ THEN REPLY #4322 /* ~I would be happy to have you join me.~ */ GOTO 2
  IF ~~ THEN REPLY #4324 /* ~How were you wounded?~ */ GOTO 1
  IF ~~ THEN REPLY #4328 /* ~I do not believe you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.0
  SAY #4310 /* ~She, uh, released me from bondage. I am a free man again and ready to rejoin your party.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #4343 /* ~Please, <CHARNAME>, do not be angry with me. The nymph enchanted me, but she has since freed me. I am a free man again and ready to rejoin your party.~ */
  IF ~~ THEN REPLY #4345 /* ~I would be happy to have you join me.~ */ GOTO 1
  IF ~~ THEN REPLY #4346 /* ~Unholy Blight~ */ DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #6269 /* ~Consider it done.~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9211 /* ~Of course. These "Bruiser Mates" that you construct... might I learn how to use them?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.2
  SAY #14384 /* ~You look like a good enough sort, but I'm expecting my husband home anon. If you will excuse me.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
